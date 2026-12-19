package com.mycompany.eshop.service;

import com.mycompany.eshop.dto.ItemDTO;
import com.mycompany.eshop.dto.ItemDetailDTO;
import java.util.List;

public interface ItemService {
    ItemDetailDTO getItemDetail(long id);

    List<ItemDTO> getFavoriteItems();
}
