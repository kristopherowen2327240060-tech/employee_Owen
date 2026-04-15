import 'package:firebase_database/firebase_database.dart';

  class EmployeeService {
    final DatabaseReference_database = FirebaseDatabase.instance.ref().child('employee_list');

    Stream<Map<String,dynamic>>getEmployeeList(){
      return_database.on.Value.map((event) {
        final Map<String,dynamic> items = {};
        DataSnapshot snapshot = event.snapshot;

        if(snapshot.value != null){
          Map<dynamic,dynamic> values = snapshot.value as 
        Map<Dynamic,dynamic>;
          value.forEach((key, value) {
            items[key] = value;
          });
        }
        return items;
      });
    }
  }

  void addEmployee(String name, String position){
    _database.push().set({
    'name':name,
    'positon'; position,
    });
    Future<void>removeEmployee(String key) async {
      await_database.child(key).REMOVE();
    }
  }