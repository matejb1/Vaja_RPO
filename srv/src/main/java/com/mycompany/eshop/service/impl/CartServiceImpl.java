package com.mycompany.eshop.service.impl;

import com.mycompany.eshop.config.Constants;
import com.mycompany.eshop.domain.Cart;
import com.mycompany.eshop.domain.CartItem;
import com.mycompany.eshop.domain.Item;
import com.mycompany.eshop.domain.Order;
import com.mycompany.eshop.domain.OrderItem;
import com.mycompany.eshop.domain.OrderStatus;
import com.mycompany.eshop.domain.User;
import com.mycompany.eshop.dto.CartItemDetailDTO;
import com.mycompany.eshop.dto.ConfirmOrderDTO;
import com.mycompany.eshop.exception.BusinessErrorCode;
import com.mycompany.eshop.exception.RuleViolationException;
import com.mycompany.eshop.repository.CartItemRepository;
import com.mycompany.eshop.repository.CartRepository;
import com.mycompany.eshop.repository.ItemRepository;
import com.mycompany.eshop.repository.OrderItemRepository;
import com.mycompany.eshop.repository.OrderRepository;
import com.mycompany.eshop.repository.OrderStatusRepository;
import com.mycompany.eshop.repository.UserRepository;
import com.mycompany.eshop.security.SecurityUtils;
import com.mycompany.eshop.service.CartService;
import com.mycompany.eshop.service.mapper.CartItemMapper;
import com.mycompany.eshop.web.filter.SessionKeyUtils;
import java.math.BigDecimal;
import java.time.Instant;
import java.util.List;
import java.util.Optional;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@Transactional
public class CartServiceImpl implements CartService {

    private static final Logger LOG = LoggerFactory.getLogger(CartServiceImpl.class);
    private static final long EXPIRATION_DURATION_SECONDS = 1800L;

    private final OrderStatus ORDER_STATUS_PENDING;
    private final BigDecimal DELIVERY_PRICE;

    private final ItemRepository itemRepository;
    private final CartRepository cartRepository;
    private final UserRepository userRepository;
    private final CartItemRepository cartItemRepository;
    private final OrderRepository orderRepository;
    private final CartItemMapper cartItemMapper;
    private final OrderItemRepository orderItemRepository;
    private final OrderStatusRepository orderStatusRepository;

    CartServiceImpl(ItemRepository itemRepository, CartRepository cartRepository, UserRepository userRepository,
                    CartItemRepository cartItemRepository, OrderRepository orderRepository, CartItemMapper cartItemMapper,
                    OrderItemRepository orderItemRepository, OrderStatusRepository orderStatusRepository,
                    @Value("${eshop.delivery-price}") BigDecimal deliveryPrice) {
        this.DELIVERY_PRICE = deliveryPrice;
        this.orderItemRepository = orderItemRepository;
        this.orderStatusRepository = orderStatusRepository;
        this.itemRepository = itemRepository;
        this.cartRepository = cartRepository;
        this.userRepository = userRepository;
        this.cartItemRepository = cartItemRepository;
        this.orderRepository = orderRepository;
        this.cartItemMapper = cartItemMapper;
        this.ORDER_STATUS_PENDING = this.orderStatusRepository.findByCode(Constants.ORDER_STATUS_PENDING).orElseThrow(() -> new RuleViolationException(BusinessErrorCode.ORDER_STATUS_NOT_EXISTS, Constants.ORDER_STATUS_PENDING));
    }

    @Override
    public CartItemDetailDTO addToCart(long idItem) {
        Item item = itemRepository.findById(idItem).orElseThrow(() -> new RuleViolationException(BusinessErrorCode.ITEM_NOT_EXISTS, Long.toString(idItem)));
        Cart cart = getOrCreateCart();

        Optional<CartItem> cartItemOpt = cartItemRepository.findByCart_IdAndItem_Id(cart.getId(), idItem);
        CartItem cartItem;
        if (cartItemOpt.isPresent()) {
            cartItem = cartItemOpt.get();

            if(item.getStock() - (cartItem.getQuantity() + 1) < 0) {
                throw new RuleViolationException(BusinessErrorCode.ITEM_OUT_OF_STOCK, item.getTitle());
            }
            cartItem.setQuantity(cartItem.getQuantity() + 1);
            cartItem = cartItemRepository.save(cartItem);
        } else {
            if(item.getStock() - 1 < 0) {
                throw new RuleViolationException(BusinessErrorCode.ITEM_OUT_OF_STOCK, item.getTitle());
            }
            cartItem = addNewItemToCart(item, cart);
        }
        cart.setExpiresAt(Instant.now().plusSeconds(EXPIRATION_DURATION_SECONDS));
        cartRepository.save(cart);
        return cartItemMapper.toDetailDto(cartItem);
    }

    @Override
    public CartItemDetailDTO increaseQuantity(long idItem) {
        Cart cart = cartRepository.findBySessionKey(SessionKeyUtils.requireCurrentSessionKey()).orElseThrow(() -> new RuleViolationException(BusinessErrorCode.CART_NOT_EXISTS));
        CartItem cartItem = cartItemRepository.findByCart_IdAndItem_Id(cart.getId(), idItem).orElseThrow(() -> new RuleViolationException(BusinessErrorCode.CART_ITEM_NOT_EXISTS, Long.toString(idItem)));

        if(cartItem.getItem().getStock() - (cartItem.getQuantity() + 1) < 0) {
            throw new RuleViolationException(BusinessErrorCode.ITEM_OUT_OF_STOCK, cartItem.getItem().getTitle());
        }
        cartItem.setQuantity(cartItem.getQuantity() + 1);
        cartItem = cartItemRepository.save(cartItem);
        cart.setExpiresAt(Instant.now().plusSeconds(EXPIRATION_DURATION_SECONDS));
        cartRepository.save(cart);

        return cartItemMapper.toDetailDto(cartItem);
    }

    @Override
    public CartItemDetailDTO decreaseQuantity(long idItem) {
        Cart cart = cartRepository.findBySessionKey(SessionKeyUtils.requireCurrentSessionKey()).orElseThrow(() -> new RuleViolationException(BusinessErrorCode.CART_NOT_EXISTS));
        CartItem cartItem = cartItemRepository.findByCart_IdAndItem_Id(cart.getId(), idItem).orElseThrow(() -> new RuleViolationException(BusinessErrorCode.CART_ITEM_NOT_EXISTS, Long.toString(idItem)));

        cart.setExpiresAt(Instant.now().plusSeconds(EXPIRATION_DURATION_SECONDS));
        cartRepository.save(cart);

        if (cartItem.getQuantity() - 1 <= 0) {
            cartItemRepository.delete(cartItem);

            if (cartItemRepository.countByCart_Id(cart.getId()) == 0) {
                cartRepository.delete(cart);
            }

            return null;
        }

        cartItem.setQuantity(cartItem.getQuantity() - 1);
        cartItem = cartItemRepository.save(cartItem);
        return cartItemMapper.toDetailDto(cartItem);
    }

    @Override
    public void removeFromCart(long idItem) {
        Cart cart = cartRepository.findBySessionKey(SessionKeyUtils.requireCurrentSessionKey()).orElseThrow(() -> new RuleViolationException(BusinessErrorCode.CART_NOT_EXISTS));
        CartItem cartItem = cartItemRepository.findByCart_IdAndItem_Id(cart.getId(), idItem).orElseThrow(() -> new RuleViolationException(BusinessErrorCode.CART_ITEM_NOT_EXISTS, Long.toString(idItem)));

        cartItemRepository.delete(cartItem);
        if (cartItemRepository.countByCart_Id(cart.getId()) == 0) {
            // zadnji item v košarici -> pobrišemo celo košarico (isto kot cancelOrder)
            cartRepository.delete(cart);
            return;
        }
        cart.setExpiresAt(Instant.now().plusSeconds(EXPIRATION_DURATION_SECONDS));
        cartRepository.save(cart);
    }

    @Override
    @Transactional(readOnly = true)
    public List<CartItemDetailDTO> getCurrentCartItems() {
        return cartRepository.findBySessionKey(SessionKeyUtils.requireCurrentSessionKey())
            .map(cart -> cartItemRepository.findByCart_Id(cart.getId()).stream().map(cartItemMapper::toDetailDto).toList())
            .orElse(List.of());
    }

    @Override
    public void confirmOrder(ConfirmOrderDTO confirmOrderDTO) {
        Cart cart = cartRepository.findBySessionKey(SessionKeyUtils.requireCurrentSessionKey()).orElseThrow(() -> new RuleViolationException(BusinessErrorCode.CART_NOT_EXISTS));
        List<CartItem> cartItems = cartItemRepository.findByCart_Id(cart.getId());

        if(cartItems.isEmpty()) {
            throw new RuleViolationException(BusinessErrorCode.CART_CANNOT_BE_EMPTY);
        }

        BigDecimal totalPriceVat = BigDecimal.ZERO;
        BigDecimal totalPriceNoVat = BigDecimal.ZERO;
        for (CartItem cartItem : cartItems) {
            BigDecimal quantity = BigDecimal.valueOf(cartItem.getQuantity());
            totalPriceVat = totalPriceVat.add(cartItem.getItemPriceVat().multiply(quantity));
            totalPriceNoVat = totalPriceNoVat.add(cartItem.getItemPriceNoVat().multiply(quantity));
        }

        Order order = new Order();
        order.setFirstName(confirmOrderDTO.getFirstName());
        order.setLastName(confirmOrderDTO.getLastName());
        order.setEmail(confirmOrderDTO.getEmail());
        order.setStreetName(confirmOrderDTO.getStreetName());
        order.setStreetNumber(confirmOrderDTO.getStreetNumber());
        order.setPostalCode(confirmOrderDTO.getPostalCode());
        order.setCity(confirmOrderDTO.getCity());
        order.setCard(confirmOrderDTO.isCard());
        // uporabnik se je lahko prijavil šele po polnjenju košarice (kot gost), zato ima prednost trenutno prijavljeni
        User currentUser = getCurrentUser();
        order.setUser(currentUser != null ? currentUser : cart.getUser());
        order.setStatus(ORDER_STATUS_PENDING);
        // DDV samo od izdelkov, zato ga izračunamo pred prištevanjem dostave
        order.setVat(totalPriceVat.subtract(totalPriceNoVat));
        order.setDelivery(confirmOrderDTO.isDelivery());
        if (confirmOrderDTO.isDelivery()) {
            order.setDeliveryPrice(DELIVERY_PRICE);
            totalPriceVat = totalPriceVat.add(DELIVERY_PRICE);
            totalPriceNoVat = totalPriceNoVat.add(DELIVERY_PRICE);
        } else {
            order.setDeliveryPrice(BigDecimal.ZERO);
        }
        order.setTotalPriceVat(totalPriceVat);
        order.setTotalPriceNoVat(totalPriceNoVat);
        order = orderRepository.save(order);

        for (CartItem cartItem : cartItems) {
            Item item = cartItem.getItem();
            int newStock = item.getStock() - cartItem.getQuantity();
            if (newStock < 0) {
                throw new RuleViolationException(BusinessErrorCode.ITEM_OUT_OF_STOCK, item.getTitle());
            }
            item.setStock(newStock);

            OrderItem orderItem = new OrderItem();
            orderItem.setOrder(order);
            orderItem.setItem(item);
            orderItem.setQuantity(cartItem.getQuantity());
            orderItem.setItemPriceVat(cartItem.getItemPriceVat());
            orderItem.setItemPriceNoVat(cartItem.getItemPriceNoVat());
            orderItem.setVat(cartItem.getVat());
            orderItemRepository.save(orderItem);
        }

        // cart itemi se izbrišejo prek CascadeType.REMOVE na Cart.items
        cartRepository.delete(cart);
    }

    @Override
    public void cancelOrder() {
        Optional<Cart> cartOpt = cartRepository.findBySessionKey(SessionKeyUtils.requireCurrentSessionKey());
        if(cartOpt.isEmpty()) {
            return;
        }
        Cart cart = cartOpt.get();
        cartItemRepository.deleteAllByCartId(cart.getId());
        cartRepository.delete(cart);
    }

    @Override
    public void removePastCarts() {
        Instant now = Instant.now();
        long deletedCarts = cartRepository.deleteByExpiresAtBefore(now);
        if (deletedCarts > 0) {
            LOG.debug("Removed {} expired carts", deletedCarts);
        }
    }

    // trenutno prijavljeni uporabnik ali null za gosta
    private User getCurrentUser() {
        Optional<String> usernameOpt = SecurityUtils.getCurrentUserLogin();
        if (usernameOpt.isEmpty() || usernameOpt.get().isBlank()) {
            return null;
        }
        return userRepository.findByUsername(usernameOpt.get()).orElseThrow(() -> new RuleViolationException(BusinessErrorCode.USER_NOT_EXISTS, usernameOpt.get()));
    }

    private Cart getOrCreateCart() {
        User user = getCurrentUser();

        Optional<Cart> cartOpt =  cartRepository.findBySessionKey(SessionKeyUtils.requireCurrentSessionKey());;
        if (cartOpt.isPresent()) {
            Cart cart = cartOpt.get();

            if (cart.getUser() == null) {
                cart.setUser(user);
            }
            return cart;
        }

        Cart cart = new Cart();
        cart.setSessionKey(SessionKeyUtils.requireCurrentSessionKey());
        cart.setExpiresAt(Instant.now().plusSeconds(EXPIRATION_DURATION_SECONDS));
        cart.setUser(user);
        return cartRepository.save(cart);
    }

    private CartItem addNewItemToCart(Item item, Cart cart) {
        CartItem cartItem = new CartItem();
        cartItem.setCart(cart);
        cartItem.setItem(item);
        cartItem.setItemPriceVat(item.getItemPriceVat());
        cartItem.setItemPriceNoVat(item.getItemPriceNoVat());
        cartItem.setVat(item.getVat());
        cartItem.setQuantity(1);
        return cartItemRepository.save(cartItem);
    }

    @Override
    public BigDecimal getDeliveryPrice() {
        return DELIVERY_PRICE;
    }
}
