package com.springboot.controller;

import com.springboot.model.*;
import com.springboot.service.CampingService;

import jakarta.annotation.PostConstruct;
import jakarta.servlet.http.HttpSession;
import jakarta.transaction.Transactional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.ModelAndView;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.stream.Collectors;

@Controller
@SessionAttributes("cartItems")
public class CampingController {

    @Autowired
    private CampingService campingService;
    @GetMapping("/")
    public ModelAndView index() {
        return new ModelAndView("index", "productTypes", campingService.findAllProductTypes());
    }

    @GetMapping("/login")
    public ModelAndView loginPage() {
        return new ModelAndView("login");
    }

    @PostMapping("/login")
    public ModelAndView login(@RequestParam String username, @RequestParam String password, HttpSession session) {
        User user = campingService.findUserByUsername(username);
        if (user != null && user.getPassword().equals(password)) {
            session.setAttribute("user", user);
            if ("ADMIN".equalsIgnoreCase(user.getRole())) {
                return new ModelAndView("redirect:/admin/dashboard");
            } else {
                return new ModelAndView("redirect:/", "loginSuccess", true);
            }
        } else {
            return new ModelAndView("login", "error", "ชื่อผู้ใช้หรือรหัสผ่านไม่ถูกต้อง");
        }
    }
    
    @GetMapping("/logout")
    public ModelAndView logout(HttpSession session) {
        session.invalidate();
        return new ModelAndView("redirect:/", "logoutSuccess", true);
    }
    
    @GetMapping("/register")
    public ModelAndView registerPage() {
        return new ModelAndView("register");
    }


    @PostMapping("/register")
    public ModelAndView register(@RequestParam String username,
                                 @RequestParam String password,
                                 @RequestParam String confirmPassword,
                                 @RequestParam String fullname,
                                 @RequestParam String email,
                                 @RequestParam String phone,
                                 @RequestParam String address,
                                 HttpSession session) {
        if (!password.equals(confirmPassword)) {
            return new ModelAndView("register", "error", "รหัสผ่านไม่ตรงกัน");
        }
        if (campingService.isUsernameExists(username)) {
            return new ModelAndView("register", "error", "ชื่อผู้ใช้นี้มีอยู่แล้ว");
        }

        User user = new User();
        user.setUsername(username);
        user.setPassword(password);
        user.setFullname(fullname);
        user.setEmail(email);
        user.setPhone(phone);
        user.setAddress(address);
        user.setRole("USER");
        campingService.saveUser(user);
        
        session.setAttribute("user", user);

        return new ModelAndView("redirect:/", "loginSuccess", true);
    }
        
    @GetMapping("/forgot-password")
    public ModelAndView forgotPasswordPage() {
        return new ModelAndView("forgotPass");
    }

    @PostMapping("/forgot-password/verify")
    public ModelAndView verifyIdentity(@RequestParam String username,
                                     @RequestParam String email,
                                     @RequestParam String phone) {
        try {
            if (username == null || username.trim().isEmpty()) {
                return new ModelAndView("redirect:/forgot-password", "error", 
                    "กรุณากรอกชื่อผู้ใช้");
            }
            if (email == null || email.trim().isEmpty()) {
                return new ModelAndView("redirect:/forgot-password", "error", 
                    "กรุณากรอกอีเมล");
            }
            if (phone == null || phone.trim().isEmpty()) {
                return new ModelAndView("redirect:/forgot-password", "error", 
                    "กรุณากรอกเบอร์โทรศัพท์");
            }
            
            User user = campingService.findUserByUsername(username.trim());
            if (user == null) {
                return new ModelAndView("redirect:/forgot-password", "error", 
                    "ไม่พบชื่อผู้ใช้: " + username + " ในระบบ");
            }
            
            if (!email.trim().equalsIgnoreCase(user.getEmail())) {
                return new ModelAndView("redirect:/forgot-password", "error", 
                    "อีเมลไม่ตรงกับข้อมูลในระบบ");
            }
            if (!phone.trim().equals(user.getPhone())) {
                return new ModelAndView("redirect:/forgot-password", "error", 
                    "เบอร์โทรศัพท์ไม่ตรงกับข้อมูลในระบบ");
            }
            
            ModelAndView mv = new ModelAndView("forgotPass");
            mv.addObject("verifiedUser", user);
            return mv;
            
        } catch (Exception e) {
            e.printStackTrace();
            return new ModelAndView("redirect:/forgot-password", "error", 
                "เกิดข้อผิดพลาด: " + e.getMessage());
        }
    }

    @PostMapping("/forgot-password/reset")
    public ModelAndView resetPassword(@RequestParam Integer userId,
                                    @RequestParam String newPassword,
                                    @RequestParam String confirmPassword) {
        try {
            if (!newPassword.equals(confirmPassword)) {
                return new ModelAndView("redirect:/forgot-password", "error", 
                    "รหัสผ่านไม่ตรงกัน");
            }
            
            User user = campingService.findUserById(userId);
            if (user != null) {
                user.setPassword(newPassword);
                campingService.saveUser(user);
                return new ModelAndView("redirect:/login", "success", 
                    "รีเซตรหัสผ่านสำเร็จ! กรุณาเข้าสู่ระบบด้วยรหัสผ่านใหม่");
            } else {
                return new ModelAndView("redirect:/forgot-password", "error", 
                    "ไม่พบข้อมูลผู้ใช้");
            }
        } catch (Exception e) {
            return new ModelAndView("redirect:/forgot-password", "error", 
                "เกิดข้อผิดพลาด: " + e.getMessage());
        }
    }
    
    @GetMapping("/profile")
    public ModelAndView viewProfile(HttpSession session) {
        User user = (User) session.getAttribute("user");
        if (user == null) return new ModelAndView("redirect:/login");
        
        ModelAndView mv = new ModelAndView("profile");
        
        List<Order> userOrders = campingService.findOrdersByUser(user);
        int totalOrders = userOrders.size();
        
        int totalItems = 0;
        double totalSpent = 0.0;
        
        for (Order order : userOrders) {
            totalSpent += order.getTotalAmount();
            if (order.getOrderDetails() != null) {
                totalItems += order.getOrderDetails().size();
            }
        }
        
        double averageOrder = totalOrders > 0 ? totalSpent / totalOrders : 0;
        
        // ดึงออร์เดอร์ล่าสุด (5 อันดับ)  stream() เป็น collection ที่ใช้งานง่าย
        List<Order> recentOrders = userOrders.stream()
            .sorted((o1, o2) -> o2.getOrderdate().compareTo(o1.getOrderdate()))
            .limit(5)
            .collect(Collectors.toList());
        
        List<Favorite> favorites = campingService.findFavoritesByUser(user);
        List<Product> favoriteProducts = favorites.stream()
            .map(Favorite::getProduct)
            .limit(3) // จำกัดแค่ 3 รายการ
            .collect(Collectors.toList());
        
        mv.addObject("totalOrders", totalOrders);
        mv.addObject("totalItems", totalItems);
        mv.addObject("totalSpent", totalSpent);
        mv.addObject("averageOrder", averageOrder);
        mv.addObject("recentOrders", recentOrders);
        mv.addObject("favoriteProducts", favoriteProducts); 
        mv.addObject("totalFavorites", favorites.size()); 
        
        return mv;
    }
    @PostMapping("/profile/update")
    public ModelAndView updateProfile(@RequestParam String fullname,
                                    @RequestParam String email,
                                    @RequestParam String phone,
                                    @RequestParam String address,
                                    HttpSession session) {
        User user = (User) session.getAttribute("user");
        if (user == null) return new ModelAndView("redirect:/login");
        
        // อัพเดทข้อมูล
        user.setFullname(fullname);
        user.setEmail(email);
        user.setPhone(phone);
        user.setAddress(address);
        
        campingService.saveUser(user);
        session.setAttribute("user", user);
        
        return new ModelAndView("redirect:/profile", "success", "อัพเดทข้อมูลสำเร็จ");
    }
    
    @ModelAttribute("cartItems")
    public List<OrderDetail> initializeCart() {
        return new ArrayList<>();
    }    

	    @PostMapping("/cart/add")
	    public ModelAndView addToCart(@RequestParam Integer productId, @RequestParam Integer quantity, HttpSession session, @ModelAttribute("cartItems") List<OrderDetail> cartItems) {
	        User user = (User) session.getAttribute("user");
	        if (user == null) return new ModelAndView("redirect:/login");
	        Product product = campingService.findProductById(productId);
	        if (product == null) return new ModelAndView("redirect:/");
	        Stock stock = campingService.findStockByProduct(product);
	        if (stock == null || stock.getQty() < quantity) {
	            ModelAndView mv = new ModelAndView("redirect:/products/" + (product.getProductType() != null ? product.getProductType().getProductTypeid() : ""));
	            mv.addObject("error", "สินค้ามีไม่พอ");
	            return mv;
	        }
	        boolean found = false;
	        for (OrderDetail item : cartItems) {
	            if (item.getProduct().getProductId().equals(productId)) {
	                item.setQuantity(item.getQuantity() + quantity);
	                item.setSubtotal(item.getPrice() * item.getQuantity());
	                found = true;
	                break;
	            }
	        }
	        if (!found) {
	            OrderDetail cartItem = new OrderDetail();
	            cartItem.setProduct(product);
	            cartItem.setQuantity(quantity);
	            cartItem.setPrice(product.getPrice());
	            cartItem.setSubtotal(product.getPrice() * quantity);

	            cartItems.add(cartItem);
	        }
	        return new ModelAndView("redirect:/cart", "success", "เพิ่มสินค้าในตะกร้าเรียบร้อยแล้ว");
	    }

    @GetMapping("/cart")
    public ModelAndView viewCart(HttpSession session, @ModelAttribute("cartItems") List<OrderDetail> cartItems) {
        if (session.getAttribute("user") == null) return new ModelAndView("redirect:/login");
        ModelAndView mv = new ModelAndView("cart");
        double totalAmount = cartItems.stream()
        	    .mapToDouble(OrderDetail::getSubtotal)
        	    .sum();

        mv.addObject("cartItems", cartItems);
        mv.addObject("totalAmount", totalAmount);
        return mv;
    }

    @PostMapping("/cart/update")
    public ModelAndView updateCart(@RequestParam Integer productId, @RequestParam Integer quantity, HttpSession session, @ModelAttribute("cartItems") List<OrderDetail> cartItems) {
        if (session.getAttribute("user") == null) return new ModelAndView("redirect:/login");
        for (OrderDetail item : cartItems) {
            if (item.getProduct().getProductId().equals(productId)) {
                Stock stock = campingService.findStockByProduct(item.getProduct());
                if (stock != null && quantity > 0 && quantity <= stock.getQty()) {
                    item.setQuantity(quantity);
                    item.setSubtotal(item.getPrice() * quantity);

                }
                break;
            }
        }
        return new ModelAndView("redirect:/cart");
    }

    @PostMapping("/cart/remove")
    public ModelAndView removeFromCart(@RequestParam Integer productId, HttpSession session, @ModelAttribute("cartItems") List<OrderDetail> cartItems) {
        if (session.getAttribute("user") == null) return new ModelAndView("redirect:/login");
        cartItems.removeIf(item -> item.getProduct().getProductId().equals(productId));
        return new ModelAndView("redirect:/cart");
    }

    @PostMapping("/order/create")
    public ModelAndView createOrder(HttpSession session, @ModelAttribute("cartItems") List<OrderDetail> cartItems) {
        User user = (User) session.getAttribute("user");
        if (user == null) return new ModelAndView("redirect:/login");
        if (cartItems.isEmpty()) return new ModelAndView("redirect:/cart", "error", "ตะกร้าสินค้าว่างเปล่า");

        double totalAmount = cartItems.stream().mapToDouble(OrderDetail::getSubtotal).sum();

        Order order = new Order(); // ✅ ต้องสร้างก่อนถึงจะ set ได้
        order.setUser(user);
        order.setOrderdate(LocalDateTime.now());
        order.setTotalAmount(totalAmount);

        Order savedOrder = campingService.saveOrder(order);

        for (OrderDetail cartItem : cartItems) {
            OrderDetail orderDetail = new OrderDetail();
            orderDetail.setOrder(savedOrder);
            orderDetail.setProduct(cartItem.getProduct());
            orderDetail.setQuantity(cartItem.getQuantity());
            orderDetail.setPrice(cartItem.getPrice());
            orderDetail.setSubtotal(cartItem.getSubtotal());

            campingService.saveOrderDetail(orderDetail);
            campingService.updateStockAfterOrder(cartItem.getProduct().getProductId(), cartItem.getQuantity());
        }

        cartItems.clear();
        return new ModelAndView("redirect:/order/" + savedOrder.getOrderid(), "success", "สร้างออร์เดอร์สำเร็จ");
    }


    @GetMapping("/order/{orderId}")
    public ModelAndView viewOrder(@PathVariable Integer orderId, HttpSession session) {
        User user = (User) session.getAttribute("user");
        if (user == null) return new ModelAndView("redirect:/login");
        Order order = campingService.findOrderById(orderId);
        if (order == null || !Objects.equals(order.getUser().getUserid(), user.getUserid())) return new ModelAndView("redirect:/");
        ModelAndView mv = new ModelAndView("order");
        mv.addObject("order", order);
        mv.addObject("orderDetails", campingService.findOrderDetailsByOrder(order));
        return mv;
    }

    @GetMapping("/orders")
    public ModelAndView viewOrderHistory(HttpSession session) {
        User user = (User) session.getAttribute("user");
        if (user == null) return new ModelAndView("redirect:/login");
        ModelAndView mv = new ModelAndView("order");
        mv.addObject("orders", campingService.findOrdersByUser(user));
        return mv;
    }

    @GetMapping("/products/{typeId}")
    public ModelAndView showProductsByType(@PathVariable Integer typeId) {
        ModelAndView mv = new ModelAndView("listProduct");
        ProductType productType = campingService.findProductTypeById(typeId);
        mv.addObject("productType", productType);
        if (productType != null) {
            List<Product> products = campingService.findProductsByProductType(productType);
            
            // ดึง reviews สำหรับแต่ละ product
            for (Product product : products) {
                List<Review> reviews = campingService.findReviewsByProduct(product);
                product.setReviews(reviews);
            }
            
            mv.addObject("products", products);
        }
        return mv;
    }
    
    @GetMapping("/admin/dashboard")
    public ModelAndView adminDashboard(HttpSession session) {
        User user = (User) session.getAttribute("user");
        if (user == null || !"ADMIN".equalsIgnoreCase(user.getRole())) {
            return new ModelAndView("redirect:/login");
        }
        ModelAndView mv = new ModelAndView("admin-dashboard");
        mv.addObject("users", campingService.findAllUsers());
        mv.addObject("products", campingService.findAllProducts());
        mv.addObject("orders", campingService.findAllOrders());
        mv.addObject("productTypes", campingService.findAllProductTypes());
        return mv;
    }
    
    @PostMapping("/admin/user/role")
    public ModelAndView updateUserRole(@RequestParam Integer userId, @RequestParam String role) {
        User user = campingService.findUserById(userId);
        if (user != null) {
            user.setRole(role);
            campingService.saveUser(user);
        }
        return new ModelAndView("redirect:/admin/dashboard");
    }
   
    @PostMapping("/admin/user/delete")
    public ModelAndView deleteUser(@RequestParam Integer userId) {
        campingService.deleteUserById(userId);
        return new ModelAndView("redirect:/admin/dashboard");
    }
   
    @PostMapping("/admin/stock/update")
    public ModelAndView updateStock(@RequestParam Integer productId, @RequestParam Integer quantity) {
        Product product = campingService.findProductById(productId);
        if (product != null) {
            Stock stock = campingService.findStockByProduct(product);
            if (stock == null) {
                stock = new Stock();
                stock.setProduct(product);
            }
            stock.setQty(quantity);
            campingService.saveStock(stock);
        }
        return new ModelAndView("redirect:/admin/dashboard");
    }
   
    @PostMapping("/admin/product/add")
    public ModelAndView addProduct(@RequestParam String productName, 
                                 @RequestParam Double price, 
                                 @RequestParam String description, 
                                 @RequestParam Integer productTypeId, 
                                 @RequestParam Integer stockQuantity) {
        try {
            System.out.println("=== เริ่มเพิ่มสินค้า ===");
            
            ProductType productType = campingService.findProductTypeById(productTypeId);
            Product product = new Product();
            product.setProductName(productName);
            product.setPrice(price);
            product.setDescription(description);
            product.setProductType(productType);
            
            // บันทึกสินค้า
            Product savedProduct = campingService.saveProduct(product);
            System.out.println("บันทึกสินค้าแล้ว ID: " + savedProduct.getProductId());
           
            Stock stock = new Stock();
            stock.setProduct(savedProduct);
            stock.setQty(stockQuantity);
            campingService.saveStock(stock);
            System.out.println("บันทึกสต็อกเรียบร้อย");
            
        } catch (Exception e) {
            e.printStackTrace();
            ModelAndView mv = new ModelAndView("redirect:/admin/dashboard");
            mv.addObject("error", "เกิดข้อผิดพลาดในการเพิ่มสินค้า: " + e.getMessage());
            return mv;
        }
        
        return new ModelAndView("redirect:/admin/dashboard");
    }
   
    @PostMapping("/admin/product/delete")
    public ModelAndView deleteProduct(@RequestParam Integer productId) {
        try {
            campingService.deleteProductById(productId);
            return new ModelAndView("redirect:/admin/dashboard", "success", "ลบสินค้าสำเร็จ");
        } catch (Exception e) {
            return new ModelAndView("redirect:/admin/dashboard", "error", "ลบสินค้าไม่สำเร็จ: " + e.getMessage());
        }
    }
    
    @GetMapping("/reviews/{productId}")
    public ModelAndView viewReviews(@PathVariable Integer productId, HttpSession session) {
        try {
            User user = (User) session.getAttribute("user");
            Product product = campingService.findProductById(productId);
            
            if (product == null) {
                return new ModelAndView("redirect:/");
            }
            
            ModelAndView mv = new ModelAndView("reviews");
            List<Review> reviews = campingService.findReviewsByProduct(product);
            
            // คำนวณคะแนนเฉลี่ย
            double averageRating = 0.0;
            if (reviews != null && !reviews.isEmpty()) {
                int totalRating = 0;
                for (Review review : reviews) {
                    if (review != null && review.getRating() != null) {
                        totalRating += review.getRating();
                    }
                }
                averageRating = (double) totalRating / reviews.size();
            }
            
            Map<Integer, Long> ratingDistribution = new HashMap<>();
            for (int i = 1; i <= 5; i++) {
                ratingDistribution.put(i, 0L);
            }
            if (reviews != null) {
                for (Review review : reviews) {
                    if (review != null && review.getRating() != null) {
                        int rating = review.getRating();
                        ratingDistribution.put(rating, ratingDistribution.get(rating) + 1);
                    }
                }
            }  
            // อนุญาตให้รีวิวได้ชั่วคราวเพื่อทดสอบ
            boolean canReview = true;
            
            mv.addObject("product", product);
            mv.addObject("reviews", reviews != null ? reviews : new ArrayList<>());
            mv.addObject("averageRating", averageRating);
            mv.addObject("totalReviews", reviews != null ? reviews.size() : 0);
            mv.addObject("ratingDistribution", ratingDistribution);
            mv.addObject("canReview", canReview);
            
            return mv; 
        } catch (Exception e) {
            e.printStackTrace();
            return new ModelAndView("redirect:/");
        }
    }

    @PostMapping("/review/add")
    public ModelAndView addReview(@RequestParam Integer productId,
                                @RequestParam Integer rating,
                                @RequestParam String reviewText,
                                HttpSession session) {
        try {
            User user = (User) session.getAttribute("user");
            if (user == null) {
                return new ModelAndView("redirect:/login");
            }
            
            Product product = campingService.findProductById(productId);
            if (product == null) {
                return new ModelAndView("redirect:/");
            }
            boolean hasPurchased = true;
            
            // ตรวจสอบว่าผู้ใช้เคยรีวิวไปแล้วหรือไม่
            List<Review> existingReviews = campingService.findReviewsByProduct(product);
            boolean hasReviewed = false;
            for (Review review : existingReviews) {
                if (review.getUser().getUserid().equals(user.getUserid())) {
                    hasReviewed = true;
                    break;
                }
            }
            
            if (hasReviewed) {
                return new ModelAndView("redirect:/reviews/" + productId, "error", "คุณได้รีวิวสินค้านี้ไปแล้ว");
            }
            
            // สร้างรีวิวใหม่
            Review review = new Review();
            review.setUser(user);
            review.setProduct(product);
            review.setRating(rating);
            review.setReviewText(reviewText);
            review.setReviewDate(LocalDateTime.now());
            
            // บันทึกลง database
            Review savedReview = campingService.saveReview(review);
            
            if (savedReview != null) {
                return new ModelAndView("redirect:/reviews/" + productId, "success", "รีวิวของคุณถูกบันทึกเรียบร้อยแล้ว");
            } else {
                return new ModelAndView("redirect:/reviews/" + productId, "error", "เกิดข้อผิดพลาดในการบันทึกรีวิว");
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            return new ModelAndView("redirect:/reviews/" + productId, "error", "เกิดข้อผิดพลาด: " + e.getMessage());
        }
    }
    
    
    @PostMapping("/favorite/add")
    @Transactional
    public ModelAndView addToFavorites(@RequestParam Integer productId, HttpSession session) {
        User user = (User) session.getAttribute("user");
        if (user == null) return new ModelAndView("redirect:/login");
        
        Product product = campingService.findProductById(productId);
        if (product != null && !campingService.isProductInFavorites(user, product)) {
            campingService.addToFavorites(user, product);
        }
        
        return new ModelAndView("redirect:/products/" + (product.getProductType() != null ? product.getProductType().getProductTypeid() : ""));
    }

    @PostMapping("/favorite/remove")
    @Transactional
    public ModelAndView removeFromFavorites(@RequestParam Integer productId, HttpSession session) {
        User user = (User) session.getAttribute("user");
        if (user == null) return new ModelAndView("redirect:/login");
        
        Product product = campingService.findProductById(productId);
        if (product != null) {
            campingService.removeFromFavorites(user, product);
        }

        return new ModelAndView("redirect:/favorites");
    }

    @GetMapping("/favorites")
    public ModelAndView viewFavorites(HttpSession session) {
        User user = (User) session.getAttribute("user");
        if (user == null) return new ModelAndView("redirect:/login");
        
        ModelAndView mv = new ModelAndView("favorites");
        List<Favorite> favorites = campingService.findFavoritesByUser(user);
        List<Product> favoriteProducts = favorites.stream()
            .map(Favorite::getProduct)
            .collect(Collectors.toList());
        
        mv.addObject("favoriteProducts", favoriteProducts);
        mv.addObject("favorites", favorites);
        return mv;
    }
    
    @GetMapping("/report")
    public ModelAndView reportPage(HttpSession session) {
        User user = (User) session.getAttribute("user");
        if (user == null) return new ModelAndView("redirect:/login");
        
        ModelAndView mv = new ModelAndView("report");
        List<Report> userReports = campingService.findReportsByUser(user);
        List<String> formattedDates = new ArrayList<>();
        for (Report report : userReports) {
            String formattedDate = report.getReportDate().format(DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm"));
            formattedDates.add(formattedDate);
        }
        
        mv.addObject("userReports", userReports);
        mv.addObject("formattedDates", formattedDates);
        return mv;
    }

    @PostMapping("/report/submit")
    public ModelAndView submitReport(@RequestParam String description,
                                   HttpSession session) {
        User user = (User) session.getAttribute("user");
        if (user == null) return new ModelAndView("redirect:/login");
        
        try {
            Report report = new Report(user, description);
            campingService.saveReport(report);
            
            return new ModelAndView("redirect:/report", "success", "ส่งรายงานปัญหาเรียบร้อยแล้ว! เราจะดำเนินการตรวจสอบโดยเร็ว");
        } catch (Exception e) {
            return new ModelAndView("redirect:/report", "error", "เกิดข้อผิดพลาดในการส่งรายงาน: " + e.getMessage());
        }
    }
    
}