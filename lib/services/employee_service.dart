  import 'dart:ffi';

import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/foundation.dart';

  class EmployeeService {
    final DatabaseReference_database = FirebaseDatabase.instance.ref().child('employee_list');

    Stream<Map<String,dynamic>>getEmployeeList(){
      return_database.on.Value.map((event) {
        final Map<String,dynamic> item = {};
        DataSnapshot snapshot = event.snapshot;

        if(snapshot.value != null){
          Map<dynamic,dynamic> values = snapshot.value as 
        Map<Dynamic,dynamic>;
          value.forEach 
        }
      }
      )
    }
  }