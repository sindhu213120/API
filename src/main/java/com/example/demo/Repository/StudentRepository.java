package com.example.demo.Repository;

import com.example.demo.Model.Student;
import org.springframework.data.mongodb.repository.MongoRepository;

import java.util.Optional;

public interface StudentRepository  extends MongoRepository<Student, String> {


    Optional<Student> findByName(String name);
}
