package com.example.libraryapp.service;

import com.example.libraryapp.entity.Author;
import com.example.libraryapp.entity.Book;
import com.example.libraryapp.repository.AuthorRepository;
import com.example.libraryapp.repository.BookRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class BookService {

    @Autowired
    BookRepository repo;

    @Autowired
    AuthorRepository authorRepo;

    public List<Book> getAllBooks(){
        return repo.getAllBooks();
    }
    public void save(Book book){
        try {
            Author author = book.getAuthor();

            authorRepo.save(author);
            repo.save(book);

        } catch (Exception e){
            System.out.println("Error while saving book: " + e.getMessage());
        }
    }
    public Book getBookById(Long id){
        return repo.findById(id).orElse(null);
    }
}
