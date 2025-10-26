package model;

public class Teacher extends Person {
    private String subjectId;
    private final Role role = Role.Teacher;

    public Teacher() {
        super();
    }

    public Teacher(String fullName, int age) {
        super(fullName, age);
    }

    public Teacher(String fullName, String subjectId, int age) {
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
