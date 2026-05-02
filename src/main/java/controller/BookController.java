package com.example.libraryapp.controller;

import com.example.libraryapp.entity.Book;
import com.example.libraryapp.service.BookService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
public class BookController {

    @Autowired
    BookService service;

    @GetMapping("/books")
    public String viewBooks(Model model){
        model.addAttribute("books", service.getAllBooks());
        return "books";
    }

    @GetMapping("/add")
    public String addPage(){
        return "addBook";
    }
    @GetMapping("/edit/{id}")
    public String editBook(@PathVariable Long id, Model model){
        model.addAttribute("book", service.getBookById(id));
        return "updateBook";
    }

    @PostMapping("/save")
    public String save(Book book){
        service.save(book);
        return "redirect:/books";
    }
    @PostMapping("/update")
    public String updateBook(Book book){
        service.save(book);
        return "redirect:/books";
    }
}