package com.example.characterapi.controller;

import com.example.characterapi.entity.Character;
import com.example.characterapi.service.CharacterService;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/characters")
public class CharacterController {

    private final CharacterService service;

    public CharacterController(CharacterService service) {
        this.service = service;
    }

    // GET /characters
    @GetMapping
    public List<Character> getAllCharacters() {
        return service.getAllCharacters();
    }

    // GET /characters/{id}
    @GetMapping("/{id}")
    public Character getCharacterById(@PathVariable Long id) {
        return service.getCharacterById(id)
                .orElseThrow(() -> new RuntimeException("Character not found"));
    }

    // POST /characters
    @PostMapping
    public Character addCharacter(@RequestBody Character character) {
        return service.addCharacter(character);
    }

    // PUT /characters/{id}
    @PutMapping("/{id}")
    public Character updateCharacter(@PathVariable Long id, @RequestBody Character character) {
        return service.updateCharacter(id, character);
    }

    // DELETE /characters/{id}
    @DeleteMapping("/{id}")
    public void deleteCharacter(@PathVariable Long id) {
        service.deleteCharacter(id);
    }

    // GET /characters/category/{universe}
    @GetMapping("/category/{universe}")
    public List<Character> getByUniverse(@PathVariable String universe) {
        return service.getByUniverse(universe);
    }

    // GET /characters/search?name=abc
    @GetMapping("/search")
    public List<Character> searchCharacters(@RequestParam String name) {
        return service.searchByName(name);
    }
}