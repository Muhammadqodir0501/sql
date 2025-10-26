package model;

import java.util.UUID;

public class Course {
    private UUID id;
    private String courseName;
    private String teacherId;
    private String teacherName;

    public Course() {
        this.id = UUID.randomUUID();
    }

    public Course(String courseName) {
        this();
        this.courseName = courseName;
    }

    public Course(String courseName, Teacher teacher) {
        this();
        this.courseName = courseName;
        this.teacherId = teacher.getId().toString();
        this.teacherName = teacher.getFullName();
    }

    public UUID getId() {
        return id;
    }

    public String getCourseName() {
        return courseName;
    }

    public void setCourseName(String courseName) {
        this.courseName = courseName;
    }

    public String getTeacherId() {
        return teacherId;
    }

    public void setTeacherId(String teacherId) {
        this.teacherId = teacherId;
    }

    public String getTeacherName() {
        return teacherName;
    }

    public void setTeacherName(String teacherName) {
        this.teacherName = teacherName;
    }
}
