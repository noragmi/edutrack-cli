import 'package:edu_track/student.dart';
import 'package:edu_track/course.dart';


void main(){

// Create course objects (Defining subjects)
Course dartCourse = Course(title: "Dart Programming", courseCode: "CS101", creditHours: 3);
Course dbCourse = Course(title: "Database System", courseCode: "CS202", creditHours: 4);

// Create a student object (The Student instance)
Student nora = Student(name: "Nora", id: "202601");

print("--- Starting EduTrack System ---");
// Logic: Enroll student in courses (FR3)
nora.enroll(dartCourse);
nora.enroll(dbCourse);


// Logic: Add grades for the student
nora.addGreade(courseCode: "CS101", grade: 95.0);
nora.addGreade(courseCode: "CS202", grade: 85.0);

// Output: Generate and print the academic report (FR5)
nora.printAcademicReport();

}






