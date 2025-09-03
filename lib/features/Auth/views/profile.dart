import 'package:flutter/material.dart';
import 'package:task_nti1/features/Auth/views/ChangePasswordPage.dart';
import 'package:task_nti1/features/Auth/views/SettingsPage.dart';
import 'package:task_nti1/features/Auth/views/UpdateProfilePage.dart';


class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const ListTile(
                leading: CircleAvatar(
                  radius: 25,
                  backgroundImage: AssetImage("assets/images/GettyImages-1315607788 2.png"),
                ),
                title: Text("Hello!"),
                subtitle: Text("Mohamed Beshr"),
              ),
              const SizedBox(height: 20),
              _buildMenuItem(
                context,
                icon: Icons.person,
                text: "Profile",
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const UpdateProfilePage()),
                  );
                },
              ),
              _buildMenuItem(
                context,
                icon: Icons.lock,
                text: "Change Password",
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const ChangePasswordPage()),
                  );
                },
              ),
              _buildMenuItem(
                context,
                icon: Icons.settings,
                text: "Settings",
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const SettingsPage()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMenuItem(BuildContext context,
      {required IconData icon,
      required String text,
      required VoidCallback onTap}) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Icon(icon),
        title: Text(text),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: onTap,
      ),
    );
  }
}


