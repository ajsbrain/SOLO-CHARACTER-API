package com.example.demo.controller;

import java.util.List;

import org.springframework.web.bind.annotation.*;

import com.example.demo.entity.GameCharacter;
import com.example.demo.service.CharacterService;

@RestController
public class CharacterController {

    private final CharacterService characterService;

    public CharacterController(CharacterService characterService) {
        this.characterService = characterService;
    }

    // GET /characters
    @GetMapping("/characters")
    public List<GameCharacter> getAll() {
        return characterService.getAllCharacters();
    }

    // GET /characters/{id}
    @GetMapping("/characters/{id}")
    public GameCharacter getById(@PathVariable Long id) {
        return characterService.getCharacterById(id);
    }

    // POST /characters
    @PostMapping("/characters")
    public GameCharacter addCharacter(@RequestBody GameCharacter character) {
        return characterService.saveCharacter(character);
    }

    // PUT /characters/{id}
    @PutMapping("/characters/{id}")
    public GameCharacter updateCharacter(@PathVariable Long id, @RequestBody GameCharacter character) {
        return characterService.updateCharacter(id, character);
    }

    // DELETE /characters/{id}
    @DeleteMapping("/characters/{id}")
    public void deleteCharacter(@PathVariable Long id) {
        characterService.deleteCharacter(id);
    }

    // GET /characters/category/{category}
    @GetMapping("/characters/category/{universe}")
    public List<GameCharacter> getByUniverse(@PathVariable String universe) {
        return characterService.getCharactersByUniverse(universe);
    }

    // GET /characters/search?name=substring
    @GetMapping("/characters/search")
    public List<GameCharacter> searchCharacters(@RequestParam String name) {
        return characterService.searchCharactersByName(name);
    }
}