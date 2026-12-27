package com.mycompany.eshop.service;

import com.mycompany.eshop.dto.ShopCodeDTO;
import com.mycompany.eshop.dto.ShopDetailsDTO;

import java.util.List;

public interface ShopService {
    List<ShopDetailsDTO> getAllShops();

    List<ShopCodeDTO> getShopCodes();
}
