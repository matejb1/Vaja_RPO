package com.mycompany.eshop.service;

import com.mycompany.eshop.dto.ShopCodeDTO;
import com.mycompany.eshop.dto.ShopDTO;

import java.util.List;

public interface ShopService {
    List<ShopDTO> getAllShops();

    List<ShopCodeDTO> getShopCodes();
}
