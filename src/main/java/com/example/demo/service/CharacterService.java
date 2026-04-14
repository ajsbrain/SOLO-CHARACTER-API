package com.example.demo.service;

import java.util.List;

import org.springframework.stereotype.Service;

import com.example.demo.entity.GameCharacter;
import com.example.demo.repository.CharacterRepository;

@Service
public class CharacterService {

    private final CharacterRepository characterRepository;

    public CharacterService(CharacterRepository characterRepository) {
        this.characterRepository = characterRepository;
    }

    public List<GameCharacter> getAllCharacters() {
        return characterRepository.findAll();
    }

    public GameCharacter getCharacterById(Long id) {
        return characterRepository.findById(id).orElse(null);
    }

    public GameCharacter saveCharacter(GameCharacter character) {
        return characterRepository.save(character);
    }

    public GameCharacter updateCharacter(Long id, GameCharacter updatedCharacter) {
        GameCharacter existing = characterRepository.findById(id).orElse(null);

        if (existing != null) {
            existing.setName(updatedCharacter.getName());
            existing.setUniverse(updatedCharacter.getUniverse());
            return characterRepository.save(existing);
        }

        return null;
    }

    public void deleteCharacter(Long id) {
        characterRepository.deleteById(id);
    }

    public List<GameCharacter> getCharactersByUniverse(String universe) {
        return characterRepository.findByUniverse(universe);
    }

    public List<GameCharacter> searchCharactersByName(String name) {
        return characterRepository.findByNameContainingIgnoreCase(name);
    }
}