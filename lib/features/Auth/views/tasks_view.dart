import 'package:flutter/material.dart';
import 'package:task_nti1/features/Auth/views/View_tasks.dart';

class TasksView extends StatelessWidget {
  const TasksView({super.key});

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
              Row(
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

              const SizedBox(height: 30),

              Container(
                height: 135,
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFF149954),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Expanded(
                      child: Text(
                        "Your today’s tasks almost done!",
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ViewTasks(),
                        ),
                      ),
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const ViewTasks(),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: const Color(0xFF149954),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          "Tasks View",
                          style: TextStyle(fontSize: 14),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 14),

              const Text(
                "In Progress",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(
                height: 138,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  padding: EdgeInsets.zero,
                  itemBuilder: (context, index) {
                    if (index == 0) {
                      return _buildTaskCard(
                        title: "Work Task",
                        description: "Add New Features",
                        color: Colors.black,
                        icon: Icons.work,
                        iconColor: Colors.white,
                        textColor: Colors.white,
                      );
                    } else if (index == 1) {
                      return _buildTaskCard(
                        title: "Personal Task",
                        description:
                            "Improve my English skills by trying to speak",
                        color: const Color(0xFFCBE9DC),
                        icon: Icons.person,
                        iconColor: const Color(0xFF149253),
                        textColor: Colors.black,
                      );
                    } else {
                      return _buildTaskCard(
                        title: "Work Task",
                        description:
                            "Add new feature for Do It app and commit it",
                        color: const Color(0xFFFED6E8),
                        icon: Icons.work,
                        iconColor: Colors.pink,
                        textColor: Colors.black,
                      );
                    }
                  },
                  separatorBuilder: (_, __) => const SizedBox(width: 15),
                  itemCount: 3,
                ),
              ),

              const SizedBox(height: 10),

              // Personal Task
              Container(
                height: 63,
                decoration: BoxDecoration(
                  color:  Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Row(
                  
                  children: const [
                    Icon(Icons.person,size: 33, color:
                     Color(0xFF149253)),
                    SizedBox(width: 10),
                    Text(
                      "Personal Task",
                      
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 10),

              Container(
                height: 63,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Row(
                  children: const [
                    Icon(Icons.home,size: 33, color: Color(0xFF1565C0)),
                    SizedBox(width: 10),
                    Text(
                      "Home Task",
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 10),

              // Work Task
              Container(
                height: 63,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Row(
                  children: const [
                    Icon(Icons.work,size: 33, color: Colors.pink),
                    SizedBox(width: 10),
                    Text(
                      "Work Task",
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                    ),
                  ],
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
                              builder: (context) => const ViewTasks(),
                            ),
                          );        },
        child: const Icon(Icons.note_add, size: 28),
      ),
    );
  }

  static Widget _buildTaskCard({
    required String title,
    required String description,
    required Color color,
    required IconData icon,
    required Color iconColor,
    required Color textColor,
  }) {
    return Container(
      width: 200,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: iconColor, size: 28),
          const SizedBox(height: 10),
          Text(
            title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: textColor,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            description,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 14,
              color: textColor.withOpacity(0.8),
            ),
          ),
        ],
      ),
    );
  }
}
