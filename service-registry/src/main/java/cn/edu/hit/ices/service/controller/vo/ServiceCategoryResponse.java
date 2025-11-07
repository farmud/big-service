package cn.edu.hit.ices.service.controller.vo;

import cn.edu.hit.ices.service.entity.ServiceCategory;

public class ServiceCategoryResponse {
    private Long categoryId;
    private String categoryName;
    private String description;
    public ServiceCategoryResponse (ServiceCategory serviceCategory){
        this.categoryId = serviceCategory.getId();
        this.categoryName = serviceCategory.getCatelogyName();
        this.description = serviceCategory.getDescription();
    }

    public Long getCategoryId() {
        return categoryId;
    }

    public void setCategoryId(Long categoryId) {
        this.categoryId = categoryId;
    }

    public String getCategoryName() {
        return categoryName;
    }

    public void setCategoryName(String categoryName) {
        this.categoryName = categoryName;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }
}
