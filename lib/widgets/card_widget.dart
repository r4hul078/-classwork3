import 'package:flutter_for_college/models/student.dart';
import 'package:flutter_for_college/utils/my_snackbar.dart';
import 'package:material_ui/material_ui.dart';

class CardWidget extends StatelessWidget {
  const CardWidget({
    super.key,
    required this.studentModel,
    required this.color,
  });

  final Student studentModel;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      width: double.infinity,
      child: Card(
        color: color,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(16),
        ),
        elevation: 8,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () {
            showMySnackbar(
              context: context,
              message:
                  'First name:${studentModel.fname}\n'
                  'Last name: ${studentModel.lname}',
            );
          },
          child: SizedBox.expand(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "First name: ${studentModel.fname}",
                  style: TextStyle(fontSize: 24, color: Colors.grey.shade800),
                ),
                Text(
                  "Last name: ${studentModel.lname}",
                  style: TextStyle(fontSize: 24, color: Colors.grey.shade800),
                ),
                Text(
                  "City: ${studentModel.city}",
                  style: TextStyle(fontSize: 24, color: Colors.grey.shade800),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
