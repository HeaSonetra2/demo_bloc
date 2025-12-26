import 'package:demo_bloc_stu/model/student_model.dart';

abstract class StudentState {}

class StudentInitial extends StudentState {}

class StudentLoaded extends StudentState {
 List<Student> students;

  StudentLoaded( this.students);
}
