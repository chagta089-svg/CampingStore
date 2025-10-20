package com.springboot.repository;

import com.springboot.model.Product;
import com.springboot.model.User;

import jakarta.transaction.Transactional;

import com.springboot.model.Favorite;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import java.util.List;
import java.util.Optional;



@Repository
public interface FavoriteRepository extends JpaRepository<Favorite, Integer> {
    List<Favorite> findByUser(User user);
    Optional<Favorite> findByUserAndProduct(User user, Product product);
    boolean existsByUserAndProduct(User user, Product product);
    @Modifying
    @Transactional
    @Query("DELETE FROM Favorite f WHERE f.user = :user AND f.product = :product")
    void deleteByUserAndProduct(@Param("user") User user, @Param("product") Product product);
    
    @Query("SELECT COUNT(f) FROM Favorite f WHERE f.user = :user")
    int countByUser(@Param("user") User user);
}