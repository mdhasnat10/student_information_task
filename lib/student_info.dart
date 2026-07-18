import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class StudentInfo extends StatefulWidget {
  const StudentInfo({super.key});

  @override
  State<StudentInfo> createState() => _StudentInfoState();
}

class _StudentInfoState extends State<StudentInfo> {
  TextEditingController _nameController = TextEditingController();
  TextEditingController _rollController = TextEditingController();
  TextEditingController _deptController = TextEditingController();

  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  Future<void> _saveStudentsInfo() async {
    if (_nameController.text.isNotEmpty &&
        _rollController.text.isNotEmpty &&
        _deptController.text.isNotEmpty) {
      await firestore.collection('students').add({
        'name': _nameController.text,
        'roll': _rollController.text,
        'department': _deptController.text,
      });

      _nameController.clear();
      _rollController.clear();
      _deptController.clear();

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Student information added!')));
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Please fill in all fields.')));
    }
  }

  dispose() {
    _nameController.dispose();
    _rollController.dispose();
    _deptController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Student Information')),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          children: [
            TextField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: 'Name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              keyboardType: TextInputType.number,
              controller: _rollController,
              decoration: InputDecoration(
                labelText: 'Roll',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),
            TextField(
              controller: _deptController,
              decoration: InputDecoration(
                labelText: 'Department',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            FilledButton(onPressed: _saveStudentsInfo, child: Text('Save')),

            const Divider(),

            const Text(
              'Students List',
              style: TextStyle(fontSize: 20, fontWeight: .bold),
            ),

            const Divider(),

            Expanded(
              child: StreamBuilder(
                stream: FirebaseFirestore.instance
                    .collection('students')
                    .orderBy('roll')
                    .snapshots(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return CircularProgressIndicator();
                  }

                  if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                    return Text('No students found.');
                  }

                  if (snapshot.hasError) {
                    return Center(
                      child: Text('Error: ${snapshot.error.toString()}'),
                    );
                  }

                  final students = snapshot.data!.docs;
                  return ListView.builder(
                    itemCount: students.length,
                    itemBuilder: (context, index) {
                      final student = students[index];
                      return Dismissible(
                        key: Key(student.id),
                        onDismissed: (_) {
                          _onDismisses(student.id);
                        },
                        child: ListTile(
                          title: Text(
                            'Name: ${student['name']} | Roll: ${student['roll']} | Department: ${student['department']}',
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _onDismisses(String id) {
    
    FirebaseFirestore.instance.collection('students').doc(id).delete();
  }
}
