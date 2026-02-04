
import 'package:edu_track/edu_track.dart';
import 'person.dart';
import 'course.dart';

// Student inherits name and id from Person
class Student extends Person {
  // Map to save grades (Course Code -> Grade)
  final Map <String,double> _greads = {};

  // List to save enrolled courses
final List<Course> _enrolledCourses = [];
  Student({required String name, 
  required String id} ):super(name :name ,id: id);


void addGreade({required String courseCode, required double grade}){
  _greads [courseCode]= grade;
}

// Register a course and check for duplicates
void enroll(Course course){
if (!_enrolledCourses.contains(course)){
  _enrolledCourses.add(course);
  print("Status: Enrolling in [${course.courseCode} - ${course.title}]");
}else {
  print("Error: Already enrolled in ${course.title}");
}
}

// Calculate GPA based on credit hours and grades
double calculateGPA(){
  double totalPoints = 0;
  int totalCredits =0;

  for(var course in _enrolledCourses){
    double? grade = _greads[course.courseCode];
    if (grade != null ){
     double points = 0;
      if(grade >= 90) points = 4.0;
      else if (grade >=80) points = 3.0;
      else if (grade >= 70) points = 2.0;
      else if(grade >=60) points = 1.0;
      else points = 0.0;
      

      totalPoints = totalPoints +(points * course.creditHours);
      totalCredits = totalCredits + course.creditHours;

    }}

return totalCredits == 0? 0.0 : totalPoints/totalCredits;

}

// Print the final academic report for the student
void printAcademicReport(){
  double gpa = calculateGPA();
  String standing;

  if (gpa >=3.5){
    standing = "Excellent";
  }else if (gpa >=3.0 ){
    standing ="Very Good";
  }else if (gpa >=2.5){
    standing = "Good";
  } else if (gpa >=2.0){
    standing = "Pass";
  }else { standing = "Fail";}

print("-------Academic Report-------");
print("Student $name (ID: $id)");
print("GPA: ${gpa.toStringAsFixed(2)}");
print("Standing: $standing");
print("--------------------------------");
}
 
}
