package com.zyberbite.model;

import javax.persistence.*;

/**
 * Persistent (DB) cart line. Mirrors the in-session cart so a logged-in
 * user keeps their cart across devices/sessions (SRS: "Session cart & db cart").
 */
@Entity
@Table(name = "cart_items")
public class CartItem {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "user_id", nullable = false)
    private Long userId;

    @Column(name = "food_item_id", nullable = false)
    private Long foodItemId;

    @Column(nullable = false)
    private int quantity = 1;

    // transient display fields (filled via join when reading)
    @Transient private String itemName;
    @Transient private java.math.BigDecimal unitPrice;
    @Transient private String imagePath;

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }
    public Long getUserId() { return userId; }
    public void setUserId(Long userId) { this.userId = userId; }
    public Long getFoodItemId() { return foodItemId; }
    public void setFoodItemId(Long foodItemId) { this.foodItemId = foodItemId; }
    public int getQuantity() { return quantity; }
    public void setQuantity(int quantity) { this.quantity = quantity; }
    public String getItemName() { return itemName; }
    public void setItemName(String itemName) { this.itemName = itemName; }
    public java.math.BigDecimal getUnitPrice() { return unitPrice; }
    public void setUnitPrice(java.math.BigDecimal unitPrice) { this.unitPrice = unitPrice; }
    public String getImagePath() { return imagePath; }
    public void setImagePath(String imagePath) { this.imagePath = imagePath; }
    public java.math.BigDecimal getLineTotal() {
        return unitPrice == null ? java.math.BigDecimal.ZERO
                : unitPrice.multiply(java.math.BigDecimal.valueOf(quantity));
    }
}
