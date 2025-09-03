import 'package:flutter/material.dart';
import 'package:task_nti1/features/Auth/views/EditTaskScreen%20.DART';

class EditTaskPage extends StatelessWidget {
  final bool isDone;
  EditTaskPage({this.isDone = false});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Edit Task",
          style: TextStyle(color: Colors.black),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete, color: Colors.red),
            onPressed: () {},
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Avatar + Status + Quote
            Row(
              children: [
                const CircleAvatar(
                  radius: 28,
                  backgroundColor: Colors.white,
                  backgroundImage: AssetImage(
                    "assets/images/GettyImages-1315607788 2.png",
                  ),
                ),
                const SizedBox(width: 10),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "In Progress",
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.black54,
                      ),
                    ),
                    Text(
                      "Believe you can, and you're halfway \nthere.",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 16),

            /// Group Dropdown
            DropdownButtonFormField<String>(
              icon: Icon(Icons.arrow_drop_down),
              value: "Home",
              items: ["Home", "Personal", "Work"]
                  .map(
                    (e) => DropdownMenuItem(
                      value: e,
                      child: Row(
                        children: [
                          const Icon(Icons.home, color: Colors.pink),
                          const SizedBox(width: 8),
                          Text(e),
                        ],
                      ),
                    ),
                  )
                  .toList(),
              onChanged: (val) {},
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 12),

            /// Title
            TextField(
              controller: TextEditingController(text: "Grocery Shopping App"),
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 12),

            /// Description
            TextField(
              controller: TextEditingController(
                text:
                    "Go for grocery to buy some products. Go for grocery to buy some products. "
                    "Go for grocery to buy some products. Go for grocery to buy some products.",
              ),
              maxLines: 4,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 12),

            /// Date Picker
            TextField(
              readOnly: true,
              controller: TextEditingController(
                text: "30 June, 2022   10:00 pm",
              ),
              decoration: InputDecoration(
                suffixIcon: const Icon(Icons.calendar_today,
                    color: Color(0xFF149954)),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 20),

            /// Mark as Done Button
            if (!isDone)
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF149954),
                  padding: const EdgeInsets.symmetric(vertical: 15,horizontal: 210),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child:
                    const Text("Mark as Done", style: TextStyle(fontSize: 16)),
              ),

            const SizedBox(height: 10),

            /// Update Button
            OutlinedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => EditTaskScreen(),
                  ),
                );
              },
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 22,horizontal: 215),
                side: const BorderSide(color: Color(0xFF149954)),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                "Update",
                style: TextStyle(fontSize: 16, color: Color(0xFF149954)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
