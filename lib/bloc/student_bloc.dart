import 'package:demo_bloc_stu/bloc/student_event.dart';
import 'package:demo_bloc_stu/bloc/student_state.dart';
import 'package:demo_bloc_stu/model/student_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class StudentBloc extends Bloc<StudentEvent, StudentState> {
  List<Student> students = [];

  StudentBloc() : super(StudentInitial()) {
    on<AddStudentEvent>((event, emit) {
      students.add(Student(name: event.name));
      emit(StudentLoaded(List.from(students)));
    });
    on<RemoveStudentEvent>((event, emit) {
      students.removeAt(event.index);
      emit(StudentLoaded(List.from(students)));
    });
  }
}
