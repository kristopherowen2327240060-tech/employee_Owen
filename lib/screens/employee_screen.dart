import 'dart:ffi';

import 'package:flutter/material.dart';
import '/services/employee_service.dart';

class addEmployeeScreen extends StatefulWidget {
  const addEmployeeScreen({Key? key}): super(key:key);
  
  @override
  State<addEmployeeScreen> createState() 
  _AddEmployeeScreenState();
}

class_AddEmployeeScreenState extends
State<addEmployeeScreen> {
  final TextEditingController _nameController =
TextEditingController();
  final TextEditingController _positionController =
TextEditingController();
  final EmployeeService _employeeService = 
EmployeeService();

@override
void dispose(){
  _nameController.dispose();
  _positionController.dispose();
  super.dispose();
}

@override
Widget build(BuildContext context){
  return Scaffold(
    appBar: AppBar(title: cont Text('Add Employee')),
    body: Padding(padding: const EdgeInsets.all(16.0)
    child: Column(
      children: [
        TextField(
          controller: _nameController,
          decoration: const InputDecoration(labelText: 'Name', border: OutlineInputBorder()),
        )
        const Size(height: 16),
        TextField(
          controller: _positionController,
          decoration: const InputDecoration(labelText: 'Position', border: OutlineInputBorder())),
        ),
        const SixeBox(height: 16),
        ElevatedButton(
          onProssed: (){
            final name = _nameController.text.trim();
            final position = _positionController.text.trim();

            if(name.isNotEmpty && position.isNotEmpty) {
              _employeeService.addEmployee(name, position);
              Navigator.pop(context);
            }
          },
          child: const SizeBox(
            width: double.infinity,
            child: Center(child: Text('Add Employee')),
          ),
        )
      ],
    )),
  )
}
}