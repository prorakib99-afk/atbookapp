import 'package:atbookapp/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:atbookapp/features/auth/presentation/bloc/auth_event.dart';
import 'package:atbookapp/features/auth/presentation/bloc/auth_state.dart';
import 'package:atbookapp/pages/dashboard_page.dart';
import 'package:atbookapp/views/login_screen.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int selectedIndex = 0;

  final pages = [
    const DashboardPage(),

    const Center(child: Text("Users")),

    const Center(child: Text("Departments")),

    const Center(child: Text("Employees")),

    const Center(child: Text("Reports")),

    const Center(child: Text("Settings")),
  ];

  void changePage(int index) {
    setState(() {
      selectedIndex = index;
    });

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthLoggedOut) {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (_) => const LoginScreen()),
            (route) => false,
          );
        }
      },
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.orange,
          title: const Text(
            "ATBOOK ERP",
            style: TextStyle(color: Colors.white),
          ),
        ),

        drawer: Drawer(
          child: ListView(
            children: [
              const DrawerHeader(
                decoration: BoxDecoration(color: Colors.orange),
                child: Center(
                  child: Text(
                    "ATBOOK ERP",
                    style: TextStyle(color: Colors.white, fontSize: 24),
                  ),
                ),
              ),

              ListTile(
                leading: const Icon(Icons.dashboard),
                title: const Text("Dashboard"),
                onTap: () => changePage(0),
              ),

              ListTile(
                leading: const Icon(Icons.people),
                title: const Text("Users"),
                onTap: () => changePage(1),
              ),

              ListTile(
                leading: const Icon(Icons.apartment),
                title: const Text("Departments"),
                onTap: () => changePage(2),
              ),

              ListTile(
                leading: const Icon(Icons.badge),
                title: const Text("Employees"),
                onTap: () => changePage(3),
              ),

              ListTile(
                leading: const Icon(Icons.bar_chart),
                title: const Text("Reports"),
                onTap: () => changePage(4),
              ),

              ListTile(
                leading: const Icon(Icons.settings),
                title: const Text("Settings"),
                onTap: () => changePage(5),
              ),

              const Divider(),

              ListTile(
                leading: const Icon(Icons.logout, color: Colors.red),
                title: const Text("Logout"),
                onTap: () {
                  context.read<AuthBloc>().add(LogoutRequested());
                },
              ),
            ],
          ),
        ),

        body: pages[selectedIndex],
      ),
    );
  }
}
