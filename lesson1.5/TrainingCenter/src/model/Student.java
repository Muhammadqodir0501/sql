package model;

public class Student extends Person {
    private String subjectId;
    private final Role role = Role.Student;

    public Student() {
        super();
    }

    public Student(String fullName, int age) {
        super(fullName, age);
    }

    public Student(String fullName, String subjectId, int age) {
        super(fullName, age);
        this.subjectId = subjectId;
    }

    public String getSubjectId() {
        return subjectId;
    }

    public void setSubjectId(String subjectId) {
        this.subjectId = subjectId;
    }

    public Role getRole() {
        return role;
    }
}
