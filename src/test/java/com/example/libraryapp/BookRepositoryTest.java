package com.example.libraryapp;

import com.example.libraryapp.repository.BookRepository;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;

import static org.junit.jupiter.api.Assertions.assertNotNull;

@SpringBootTest
public class BookRepositoryTest {

    @Autowired
    private BookRepository repo;

    @Test
    void testRepositoryLoaded() {
        assertNotNull(repo);
    }
}
