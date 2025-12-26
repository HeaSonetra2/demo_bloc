abstract class StudentEvent {}

class AddStudentEvent extends StudentEvent {
  final String name;

  AddStudentEvent({required this.name});
}

class RemoveStudentEvent extends StudentEvent {
  final int index;

  RemoveStudentEvent({required this.index});
}
