import 'package:demo_bloc_stu/bloc/student_bloc.dart';
import 'package:demo_bloc_stu/bloc/student_event.dart';
import 'package:demo_bloc_stu/bloc/student_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class StudentScreen extends StatelessWidget {
  const StudentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController controller = TextEditingController();
    return Scaffold(
      appBar: AppBar(
        title: Text('State Student'),
        backgroundColor: Colors.amber,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    decoration: InputDecoration(hintText: 'Enter student name'),
                  ),
                ),
                IconButton(
                  onPressed: () {
                    context.read<StudentBloc>().add(
                      AddStudentEvent(name: controller.text),
                    );
                    controller.clear();
                  },
                  icon: Icon(Icons.add),
                ),
              ],
            ),
          ),

          Expanded(
            child: BlocBuilder<StudentBloc, StudentState>(
              builder: (context, state) {
                if (state is StudentLoaded) {
                  return ListView.builder(
                    itemCount: state.students.length,
                    itemBuilder: (context, index) {
                      return ListTile(
                        title: Text(state.students[index].name),
                        trailing: IconButton(
                          onPressed: () {
                            context.read<StudentBloc>().add(
                              RemoveStudentEvent(index: index),
                            );
                          },
                          icon: Icon(Icons.remove_circle_outline),
                        ),
                      );
                    },
                  );
                }
                return Center(child: Text('No Student'));
              },
            ),
          ),
        ],
      ),
    );
  }
}
