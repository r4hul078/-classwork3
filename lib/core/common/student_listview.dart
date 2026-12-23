import 'package:flutter_for_college/models/student.dart';
import 'package:material_ui/material_ui.dart';

class StudentListview extends StatelessWidget {
  const StudentListview({super.key, required this.lstStudents});

  final List<Student> lstStudents;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      separatorBuilder: (context, index) => const Divider(),
      itemCount: lstStudents.length,
      itemBuilder: (context, index) {
        return ListTile(
          leading: const Icon(Icons.person),
          title: Text(
            '${lstStudents[index].fname} ${lstStudents[index].lname}',
          ),
          subtitle: Text(lstStudents[index].city),
          trailing: IconButton(
            onPressed: () {},
            icon: const Icon(Icons.delete),
          ),
        );
      },
    );
  }
}
