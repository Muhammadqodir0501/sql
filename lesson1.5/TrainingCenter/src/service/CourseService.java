package service;

import model.Course;
import model.Teacher;

import java.util.ArrayList;

public class CourseService {
    public static ArrayList<Course> allSubjects = new ArrayList<>();

    public Course addCourse(Course course) {
        if (allSubjects.contains(course)) {
            return null;
        }
        Course newCourse = new Course();
        newCourse.setCourseName(course.getCourseName());
        newCourse.setTeacherId(course.getTeacherId());
        newCourse.setTeacherName(course.getTeacherName());
        allSubjects.add(newCourse);
        return newCourse;
    }

    public Course addTeacherInfo(String courseName, Teacher teacher) {
        for (Course course : allSubjects) {
            if (course.getCourseName().equals(courseName) && course.getTeacherName() == null) {
                course.setTeacherName(teacher.getFullName());
                course.setTeacherId(teacher.getId().toString());
                return course;
            }
        }
        return null;
    }

    public ArrayList<Course> getCourseList() {
        return allSubjects;
    }
}