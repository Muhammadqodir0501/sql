package model;

import java.util.UUID;

public class Person {
    private UUID id;
    private String fullName;
    private int age;

    public Person() {
        this.id = UUID.randomUUID();
    }

    public Person(String fullName, int age) {
        this.id = UUID.randomUUID();
        this.fullName = fullName;
        this.age = age;
    }

    public UUID getId() {
        return id;
    }

    public String getFullName() {
        return fullName;
    }

    public void setFullName(String fullName) {
        this.fullName = fullName;
    }

    public int getAge() {
        return age;
    }

    public void setAge(int age) {
        this.age = age;
    }
}
