package service;

import model.Teacher;

import java.util.ArrayList;

public class TeacherService {
    public static ArrayList<Teacher> allTeachers = new ArrayList<>();

    public Teacher addTeacher(Teacher teacher) {
        if (allTeachers.contains(teacher)) {
            return null;
        }
        Teacher newTeacher = new Teacher();
        newTeacher.setFullName(teacher.getFullName());
        newTeacher.setAge(teacher.getAge());
        newTeacher.setSubjectId(teacher.getSubjectId());
        allTeachers.add(newTeacher);
        return newTeacher;
    }

    public Teacher teacherSubject(String teacherName, String subjectId) {
        for (Teacher teacher : allTeachers) {
            if (teacher.getFullName().equals(teacherName)) {
                if (teacher.getSubjectId() == null) {
                    teacher.setSubjectId(subjectId);
                } else {
                    Teacher newTeacher = new Teacher();
                    newTeacher.setFullName(teacher.getFullName());
                    newTeacher.setAge(teacher.getAge());
                    newTeacher.setSubjectId(subjectId);
                    allTeachers.add(newTeacher);
                }
                return teacher;
            }
        }
        return null;
    }

    public ArrayList<Teacher> getAllTeachers() {
        return allTeachers;
    }
}
