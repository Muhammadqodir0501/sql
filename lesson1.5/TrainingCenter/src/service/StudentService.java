package service;

import model.Student;

import java.util.ArrayList;

public class StudentService {
    public static ArrayList<Student> allStudents = new ArrayList<>();

    public Student addStudent(Student student) {
        if (allStudents.contains(student)) {
            return null;
        }
        Student newStudent = new Student();
        newStudent.setFullName(student.getFullName());
        newStudent.setAge(student.getAge());
        newStudent.setSubjectId(student.getSubjectId());
        allStudents.add(newStudent);
        return newStudent;
    }

    public Student studentSubject(String studentName, String subjectId) {
        for (Student student : allStudents) {
            if (student.getFullName().equals(studentName)) {
                if (student.getSubjectId() == null) {
                    student.setSubjectId(subjectId);
                } else {
                    Student newStudent = new Student();
                    newStudent.setFullName(student.getFullName());
                    newStudent.setAge(student.getAge());
                    newStudent.setSubjectId(subjectId);
                    allStudents.add(newStudent);
                }
                return student;
            }
        }
        return null;
    }

    public ArrayList<Student> getAllStudents() {
        return allStudents;
    }
}
