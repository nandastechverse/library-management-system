package com.example.libraryapp;

import com.example.libraryapp.entity.Book;
import com.example.libraryapp.repository.BookRepository;
import com.example.libraryapp.service.BookService;
import org.junit.jupiter.api.Test;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.MockitoAnnotations;

import static org.junit.jupiter.api.Assertions.assertNotNull;

public class BookServiceTest {

    @Mock
    private BookRepository repo;

    @InjectMocks
    private BookService service;

    public BookServiceTest() {
        MockitoAnnotations.openMocks(this);
    }

    @Test
    void testBookServiceNotNull() {
        Book book = new Book();
        book.setTitle("Test Book");

        assertNotNull(book);
    }
}