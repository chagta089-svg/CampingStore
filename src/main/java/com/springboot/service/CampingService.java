package com.springboot.service;

import com.springboot.model.*;
import com.springboot.repository.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;

@Service
public class CampingService {
    @Autowired
    private UserRepository userRepository;
    @Autowired
    private ProductTypeRepository productTypeRepository;
    @Autowired
    private ProductRepository productRepository;
    @Autowired
    private StockRepository stockRepository;
    @Autowired
    private OrderRepository orderRepository;
    @Autowired
    private OrderDetailRepository orderDetailRepository;
    @Autowired
    private ReportRepository reportRepository;
    @Autowired
    private ReviewRepository reviewRepository;
    @Autowired
    private FavoriteRepository favoriteRepository;
    // ========== User Methods ==========
    public List<User> findAllUsers() {
        return userRepository.findAll();
    }
    
    public User findUserById(Integer id) {
        return userRepository.findById(id).orElse(null);
    }
    
    public User saveUser(User user) {
        return userRepository.save(user);
    }
    
    public void deleteUserById(Integer id) {
        userRepository.deleteById(id);
    }
    
    public User findUserByUsername(String username) {
        return userRepository.findByUsername(username);
    }

    // ========== ProductType Methods ==========
    public List<ProductType> findAllProductTypes() {
        return productTypeRepository.findAll();
    }
    
    public ProductType findProductTypeById(Integer id) {
        return productTypeRepository.findById(id).orElse(null);
    }
    
    public ProductType saveProductType(ProductType productType) {
        return productTypeRepository.save(productType);
    }
    
    public void deleteProductTypeById(Integer id) {
        productTypeRepository.deleteById(id);
    }

    // ========== Product Methods ==========
    public List<Product> findAllProducts() {
        return productRepository.findAll();
    }
    
    public Product findProductById(Integer id) {
        return productRepository.findById(id).orElse(null);
    }
    
    public Product saveProduct(Product product) {
        return productRepository.save(product);
    }
    
    public void deleteProductById(Integer id) {
        productRepository.deleteById(id);
    }
    
    public List<Product> findProductsByProductType(ProductType productType) {
        return productRepository.findByProductType(productType);
    }

    // ========== Stock Methods ==========
    public List<Stock> findAllStocks() {
        return stockRepository.findAll();
    }
    
    public Stock findStockById(Integer id) {
        return stockRepository.findById(id).orElse(null);
    }
    
    public Stock saveStock(Stock stock) {
        return stockRepository.save(stock);
    }
    
    public void deleteStockById(Integer id) {
        stockRepository.deleteById(id);
    }
    
    public Stock findStockByProduct(Product product) {
        return stockRepository.findByProduct(product);
    }

    // ========== Order Methods ==========
    public List<Order> findAllOrders() {
        return orderRepository.findAll();
    }
    
    public Order findOrderById(Integer id) {
        return orderRepository.findById(id).orElse(null);
    }
    
    public Order saveOrder(Order order) {
        return orderRepository.save(order);
    }
    
    public void deleteOrderById(Integer id) {
        orderRepository.deleteById(id);
    }
    
    public List<Order> findOrdersByUser(User user) {
        return orderRepository.findByUser(user);
    }

    // ========== OrderDetail Methods ==========
    public List<OrderDetail> findAllOrderDetails() {
        return orderDetailRepository.findAll();
    }
    
    public OrderDetail findOrderDetailById(Integer id) {
        return orderDetailRepository.findById(id).orElse(null);
    }
    
    public OrderDetail saveOrderDetail(OrderDetail orderDetail) {
        return orderDetailRepository.save(orderDetail);
    }
    
    public void deleteOrderDetailById(Integer id) {
        orderDetailRepository.deleteById(id);
    }
    
    public List<OrderDetail> findOrderDetailsByOrder(Order order) {
        return orderDetailRepository.findByOrder(order);
    }

    // ========== Report Methods ==========
    public List<Report> findAllReports() {
        return reportRepository.findAll();
    }
    
    public Report findReportById(Integer id) {
        return reportRepository.findById(id).orElse(null);
    }
    
    public Report saveReport(Report report) {
        return reportRepository.save(report);
    }
    
    public void deleteReportById(Integer id) {
        reportRepository.deleteById(id);
    }
    
    public List<Report> findReportsByUser(User user) {
        return reportRepository.findByUser(user);
    }

    // ========== Review Methods ==========
    public List<Review> findAllReviews() {
        return reviewRepository.findAll();
    }
    
    public Review findReviewById(Integer id) {
        return reviewRepository.findById(id).orElse(null);
    }
    
    public Review saveReview(Review review) {
        return reviewRepository.save(review);
    }
    
    public void deleteReviewById(Integer id) {
        reviewRepository.deleteById(id);
    }
    
    public List<Review> findReviewsByUser(User user) {
        return reviewRepository.findByUser(user);
    }
    
    public List<Review> findReviewsByProduct(Product product) {
        return reviewRepository.findByProduct(product);
    }

    // ========== Business Logic Methods ==========
    public void updateStockAfterOrder(Integer productId, Integer quantity) {
        Product product = findProductById(productId);
        if (product != null) {
            Stock stock = findStockByProduct(product);
            if (stock != null) {
                stock.setQty(stock.getQty() - quantity);
                saveStock(stock);
            }
        }
    }
    
    public boolean isUsernameExists(String username) {
        return findUserByUsername(username) != null;
    }
 // ใน CampingService เพิ่ม method นี้
    public Integer getProductStockQuantity(Integer productId) {
        Product product = findProductById(productId);
        if (product != null && product.getStocks() != null && !product.getStocks().isEmpty()) {
            return product.getStocks().get(0).getQty();
        }
        return 0;
    }
 // เพิ่ม method สำหรับตรวจสอบว่าผู้ใช้เคยซื้อสินค้านี้แล้ว
    public boolean hasUserPurchasedProduct(User user, Integer productId) {
        List<Order> userOrders = findOrdersByUser(user);
        for (Order order : userOrders) {
            List<OrderDetail> orderDetails = findOrderDetailsByOrder(order);
            for (OrderDetail detail : orderDetails) {
                if (detail.getProduct().getProductId().equals(productId)) {
                    return true;
                }
            }
        }
        return false;
    }

    // เพิ่ม method สำหรับตรวจสอบว่าผู้ใช้เคยรีวิวสินค้านี้แล้ว
    public boolean hasUserReviewedProduct(User user, Integer productId) {
        List<Review> productReviews = findReviewsByProduct(findProductById(productId));
        for (Review review : productReviews) {
            if (review.getUser().getUserid().equals(user.getUserid())) {
                return true;
            }
        }
        return false;
    }
    
 // ใน CampingService.java เพิ่ม method นี้
    public List<Review> getReviewsByProductId(Integer productId) {
        Product product = findProductById(productId);
        if (product != null) {
            return findReviewsByProduct(product);
        }
        return new ArrayList<>();
    }
    
 // ========== Favorite Methods ==========
    public List<Favorite> findFavoritesByUser(User user) {
        return favoriteRepository.findByUser(user);
    }

    public boolean isProductInFavorites(User user, Product product) {
        return favoriteRepository.existsByUserAndProduct(user, product);
    }

    public void addToFavorites(User user, Product product) {
        if (!isProductInFavorites(user, product)) {
            Favorite favorite = new Favorite(user, product);
            favoriteRepository.save(favorite);
        }
    }

    public void removeFromFavorites(User user, Product product) {
        Optional<Favorite> favorite = favoriteRepository.findByUserAndProduct(user, product);
        if (favorite.isPresent()) {
            favoriteRepository.delete(favorite.get());
        }
    }

    public int countFavoritesByUser(User user) {
        return findFavoritesByUser(user).size();
    }

    public List<Product> findFavoriteProductsByUser(User user) {
        List<Favorite> favorites = findFavoritesByUser(user);
        return favorites.stream()
                .map(Favorite::getProduct)
                .collect(Collectors.toList());
    }
    
    public User findUserByEmail(String email) {
        return userRepository.findByEmail(email);
    }

    public User findUserByPhone(String phone) {
        return userRepository.findByPhone(phone);
    }
    
    
    
    
}