import 'package:flutter/material.dart';

class Employee {
  final String id;
  final String fullName;
  final String gender;
  final String department;
  final String username;
  final String password;

  Employee(this.id, this.fullName, this.gender, this.department, this.username, this.password);
}

final List<Employee> employees = [
  Employee('EMP001', 'Ram kumar ', 'Male', 'Engineering', 'ram.kumar', 'pass@123'),
  Employee('EMP002', 'hari Thapa', 'male', 'HR', 'hari.thapa', 'hari@456'),
  Employee('EMP003', 'Bikash Lama', 'Male', 'Finance', 'bikash.lama', 'bksh@789'),
  Employee('EMP004', 'Priya xettri', 'Female', 'Marketing', 'priya.xettri', 'priya@321'),
  Employee('EMP005', 'kamal KC', 'Male', 'IT Support', 'kamal.kc', 'kamal@654'),
];

class EmployeeScreen extends StatelessWidget {
  const EmployeeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Employee Screen'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: ListView.separated(
        itemCount: employees.length,
        separatorBuilder: (_, _) => const Divider(),
        itemBuilder: (context, index) {
          final e = employees[index];
          return ListTile(
            title: Text(e.fullName),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('ID: ${e.id}'),
                Text('Gender: ${e.gender}'),
                Text('Department: ${e.department}'),
                Text('Username: ${e.username}'),
                Text('Password: ${e.password}'),
              ],
            ),
            isThreeLine: true,
          );
        },
      ),
    );
  }
}
