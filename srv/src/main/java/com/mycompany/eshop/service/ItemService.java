package com.mycompany.eshop.service;

import com.mycompany.eshop.dto.ItemDetailDTO;

public interface ItemService {
    ItemDetailDTO getItemDetail(long id);
}
