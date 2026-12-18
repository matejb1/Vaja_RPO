package com.mycompany.eshop.service.impl;

import com.mycompany.eshop.dto.CategoryDTO;
import com.mycompany.eshop.repository.CategoryRepository;
import com.mycompany.eshop.service.CategoryService;
import com.mycompany.eshop.service.mapper.CategoryMapper;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.stream.Collectors;

@Service
@Transactional(readOnly = true)
public class CategoryServiceImpl implements CategoryService {

    private final CategoryRepository categoryRepository;
    private final CategoryMapper categoryMapper;

    CategoryServiceImpl(CategoryRepository categoryRepository, CategoryMapper categoryMapper) {
        this.categoryRepository = categoryRepository;
        this.categoryMapper = categoryMapper;
    }

    @Override
    public List<CategoryDTO> getAllCategories() {
        return this.categoryRepository.findAll().stream().map(categoryMapper::toDto).collect(Collectors.toList());
    }
}
