import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:task_nti1/features/Auth/views/AddTaskPage.dart';
import 'package:task_nti1/features/Auth/views/profile.dart';
import 'package:task_nti1/features/Auth/views/tasks_view.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6F6), 
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GestureDetector(
                onTap: (){
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ProfilePage(),
                    ),
                  );
                },
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 28, 
                      backgroundColor: Colors.white, 
                      backgroundImage: const AssetImage(
                        "assets/images/GettyImages-1315607788 2.png",
                      ),
                    ),
                    const SizedBox(width: 10),
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Hello!",
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.black54,
                          ),
                        ),
                        Text(
                          "Mohamed Beshr",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 50),

              const Center(
                child: Text(
                  "There are no tasks yet,\nPress the button\nTo add New Task",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.black87,
                    height: 1.5,
                  ),
                ),
              ),

              const SizedBox(height: 30),

              Center(
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const TasksView(),
                      ),
                    );
                  },
                  child: SvgPicture.asset(
                    "assets/icons/55024598_9264826 1 (1).svg",
                    width: 250,
                    height: 250,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF149954),
        onPressed: () {
          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>  AddTaskPage(),
                            ),
                          );
        },
        child: const Icon(Icons.note_add, size: 28),
      ),
    );
  }
}
