package TrainingCenter;

import model.Course;
import model.Student;
import model.Teacher;
import service.CourseService;
import service.StudentService;
import service.TeacherService;

import java.util.Scanner;

public class TrainingCenterMain {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        CourseService courseService = new CourseService();
        TeacherService teacherService = new TeacherService();
        StudentService studentService = new StudentService();

        while (true) {
            System.out.println("\n---- Training Center ----");
            System.out.println("1. Add teacher");
            System.out.println("2. Add student");
            System.out.println("3. Add course");
            System.out.println("4. Assign teacher to course");
            System.out.println("5. Add student to course");
            System.out.println("6. Show teachers");
            System.out.println("7. Show students");
            System.out.println("8. Show courses");
            System.out.println("0. Exit");
            System.out.print("Choose: ");

            int choice = scanner.nextInt();
            scanner.nextLine();

            switch (choice) {
                case 1 -> {
                    System.out.print("Teacher name: ");
                    String tName = scanner.nextLine();
                    System.out.print("Age: ");
                    int tAge = scanner.nextInt();
                    scanner.nextLine();
                    Teacher teacher = new Teacher(tName, tAge);
                    teacherService.addTeacher(teacher);
                    System.out.println("Teacher added.");
                }

                case 2 -> {
                    System.out.print("Student name: ");
                    String sName = scanner.nextLine();
                    System.out.print("Age: ");
                    int sAge = scanner.nextInt();
                    scanner.nextLine();
                    Student student = new Student(sName, sAge);
                    studentService.addStudent(student);
                    System.out.println("Student added.");
                }

                case 3 -> {
                    System.out.print("Course name: ");
                    String cName = scanner.nextLine();
                    Course course = new Course();
                    course.setCourseName(cName);
                    courseService.addCourse(course);
                    System.out.println("Course created.");
                }

                case 4 -> {
                    System.out.print("Course name: ");
                    String cName = scanner.nextLine();
                    System.out.print("Teacher name: ");
                    String tName = scanner.nextLine();
                    Teacher teacher = teacherService.getAllTeachers()
                            .stream()
                            .filter(t -> t.getFullName().equalsIgnoreCase(tName))
                            .findFirst()
                            .orElse(null);
                    if (teacher != null) {
                        courseService.addTeacherInfo(cName, teacher);
                        System.out.println("Teacher assigned to course.");
                    } else {
                        System.out.println("Teacher not found.");
                    }
                }

                case 5 -> {
                    System.out.print("Student name: ");
                    String sName = scanner.nextLine();
                    System.out.print("Course name: ");
                    String cName = scanner.nextLine();
                    Course course = courseService.getCourseList()
                            .stream()
                            .filter(c -> c.getCourseName().equalsIgnoreCase(cName))
                            .findFirst()
                            .orElse(null);
                    if (course != null) {
                        studentService.studentSubject(sName, course.getId().toString());
                        System.out.println("Student added to course.");
                    } else {
                        System.out.println("Course not found.");
                    }
                }

                case 6 -> {
                    System.out.println("\n--- Teachers ---");
                    if (teacherService.getAllTeachers().isEmpty()) {
                        System.out.println("No teachers yet.");
                    } else {
                        teacherService.getAllTeachers().forEach(t ->
                                System.out.println(t.getFullName() + " (" + t.getAge() + ")"));
                    }
                }

                case 7 -> {
                    System.out.println("\n--- Students ---");
                    if (studentService.getAllStudents().isEmpty()) {
                        System.out.println("No students yet.");
                    } else {
                        studentService.getAllStudents().forEach(s ->
                                System.out.println(s.getFullName() + " (" + s.getAge() + ")"));
                    }
                }

                case 8 -> {
                    System.out.println("\n--- Courses ---");
                    if (courseService.getCourseList().isEmpty()) {
                        System.out.println("No courses yet.");
                    } else {
                        courseService.getCourseList().forEach(c ->
                                System.out.println(c.getCourseName() +
                                        (c.getTeacherName() != null ? " | Teacher: " + c.getTeacherName() : "")));
                    }
                }

                case 0 -> {
                    System.out.println("Goodbye!");
                    return;
                }

                default -> System.out.println("Wrong option, try again.");
            }
        }
    }
}
