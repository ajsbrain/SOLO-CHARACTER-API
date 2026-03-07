package com.example.characterapi.repository;

import com.example.characterapi.entity.Character;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;

public interface CharacterRepository extends JpaRepository<Character, Long> {

    List<Character> findByUniverse(String universe);

    List<Character> findBySpecies(String species);

    List<Character> findByNameContainingIgnoreCase(String name);

}