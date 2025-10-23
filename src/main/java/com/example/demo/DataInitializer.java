package com.example.demo;

import com.example.demo.Model.Student;
import com.example.demo.Repository.StudentRepository;
import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;

import java.util.List;

@Component
public class DataInitializer implements CommandLineRunner {

    private final StudentRepository repo;

    public DataInitializer(StudentRepository repo) {
        this.repo = repo;
    }

    @Override
    public void run(String... args) {

        if (repo.findByName("sindhu").isEmpty()) {
            Student s1 = new Student();
            s1.setName("Sindhu");
            s1.setEmail("sindhu@gmail.com");
            s1.setAge(25);
            s1.setCity("Sandy");
            repo.save(s1);
            System.out.println("✅ Sindhu inserted");
        }

        if (repo.findByName("Riya").isEmpty()) {
            Student s2 = new Student();
            s2.setName("Riya");
            s2.setEmail("riya@gmail.com");
            s2.setAge(24);
            s2.setCity("Provo");
            repo.save(s2);
            System.out.println("✅ Riya inserted");
        }
    }
}
