package com.veghub.dao;

import java.util.List;
import com.veghub.dto.Cart;

public interface CartDAO {
    boolean addToCart(Cart cart);
    boolean updateQuantity(int cartId, int quantity);
    boolean updateQuantityByMenuAndUser(int userId, int menuId, int quantity);
    boolean removeFromCart(int cartId);
    boolean clearCart(int userId);
    List<Cart> getCartByUserId(int userId);
    Cart getCartItem(int userId, int menuId);
}
