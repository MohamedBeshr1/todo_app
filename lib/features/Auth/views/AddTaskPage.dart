import 'package:flutter/material.dart';
import 'package:task_nti1/features/Auth/views/EditTaskPage.dart';



class AddTaskPage extends StatefulWidget {
  @override
  _AddTaskPageState createState() => _AddTaskPageState();
}

class _AddTaskPageState extends State<AddTaskPage> {
  String? selectedGroup;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Add Task", style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.black),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                "assets/images/GettyImages-1315607788 2.png",
                height: 180,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(height: 16),

            TextField(
              decoration: InputDecoration(
                labelText: "Title",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),  
                ),
              ),
            ),
            SizedBox(height: 12),

            TextField(
              maxLines: 3,
              decoration: InputDecoration(
                labelText: "Description",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            SizedBox(height: 12),

            DropdownButtonFormField<String>(
              value: selectedGroup,
              items: ["Home", "Personal", "Work"]
                  .map((e) => DropdownMenuItem(
                        value: e,
                        child: Row(
                          children: [
                            Icon(Icons.home, color: Colors.pink),
                            SizedBox(width: 8),
                            Text(e),
                          ],
                        ),
                      ))
                  .toList(),
              onChanged: (val) {
                setState(() => selectedGroup = val);
              },
              decoration: InputDecoration(
                labelText: "Group",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            SizedBox(height: 12),

            TextField(
              readOnly: true,
              decoration: InputDecoration(
                labelText: "End Time",
                suffixIcon: Icon(Icons.calendar_today, color: Color(0xFF149954)),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => EditTaskPage()),
                );
              },
            ),
            SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => EditTaskPage()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF149954),
                padding: EdgeInsets.symmetric(vertical: 25),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text("Add Task", style: TextStyle(fontSize: 16)),
            ),
          ],
        ),
      ),
    );
  }
}

