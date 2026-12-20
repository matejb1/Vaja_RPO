package com.mycompany.eshop.web.rest;

import com.mycompany.eshop.dto.CategoryDTO;
import com.mycompany.eshop.security.PublicEndpoint;
import com.mycompany.eshop.service.CategoryService;
import io.swagger.v3.oas.annotations.media.ArraySchema;
import io.swagger.v3.oas.annotations.media.Content;
import io.swagger.v3.oas.annotations.media.Schema;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@PublicEndpoint
@RestController
@RequestMapping("/api/categories")
public class CategoryResource {

    private final CategoryService categoryService;

    CategoryResource(CategoryService categoryService) {
        this.categoryService = categoryService;
    }

    @GetMapping(produces = MediaType.APPLICATION_JSON_VALUE)
    @ApiResponse(responseCode = "200", description = "Get all categories (flat list, tree is built on client via parentId)", content = {
        @Content(array = @ArraySchema(schema = @Schema(implementation = CategoryDTO.class, description = "List of all categories")),
        mediaType = MediaType.APPLICATION_JSON_VALUE)
    })
    public ResponseEntity<List<CategoryDTO>> getAllCategories() {
        return ResponseEntity.ok(this.categoryService.getAllCategories());
    }
}
