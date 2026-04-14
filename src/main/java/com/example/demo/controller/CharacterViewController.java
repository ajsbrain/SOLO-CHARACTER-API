package com.example.demo.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;

import com.example.demo.entity.GameCharacter;
import com.example.demo.service.CharacterService;

@Controller
public class CharacterViewController {

    private final CharacterService characterService;

    public CharacterViewController(CharacterService characterService) {
        this.characterService = characterService;
    }

    // ===================== LIST ALL =====================
    @GetMapping("/characters/view")
    public String listCharacters(Model model) {
        model.addAttribute("characterList",
                characterService.getAllCharacters());
        return "character-list";
    }

    // ===================== DETAILS =====================
    @GetMapping("/characters/view/{id}")
    public String getCharacter(@PathVariable Long id, Model model) {
        GameCharacter character = characterService.getCharacterById(id);

        if (character == null) {
            model.addAttribute("error", "Character not found");
            return "character-list";
        }

        model.addAttribute("character", character);
        return "character-details";
    }

    // ===================== CREATE FORM =====================
    @GetMapping("/createForm")
    public String showCreateForm() {
        return "character-create";
    }

    // ===================== CREATE POST =====================
    @PostMapping("/create")
    public String createCharacter(GameCharacter character) {
        characterService.saveCharacter(character);
        return "redirect:/characters/view";
    }

    // ===================== UPDATE FORM =====================
    @GetMapping("/updateForm/{id}")
    public String showUpdateForm(@PathVariable Long id, Model model) {
        GameCharacter character = characterService.getCharacterById(id);
        model.addAttribute("character", character);
        return "character-update";
    }

    // ===================== UPDATE POST =====================
    @PostMapping("/update")
    public String updateCharacter(GameCharacter character) {
        characterService.updateCharacter(character.getId(), character);
        return "redirect:/characters/view/" + character.getId();
    }

    // ===================== DELETE =====================
    @GetMapping("/delete/{id}")
    public String deleteCharacter(@PathVariable Long id) {
        characterService.deleteCharacter(id);
        return "redirect:/characters/view";
    }

    // ===================== ABOUT PAGE =====================
    @GetMapping("/about")
    public String aboutPage() {
        return "about";
    }
}