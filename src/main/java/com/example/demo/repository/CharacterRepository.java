package com.example.demo.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.example.demo.entity.GameCharacter;

@Repository
public interface CharacterRepository extends JpaRepository<GameCharacter, Long> {
    List<GameCharacter> findByUniverse(String universe);
    List<GameCharacter> findByNameContainingIgnoreCase(String name);
}