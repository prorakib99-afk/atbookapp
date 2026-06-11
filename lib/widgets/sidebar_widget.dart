import 'package:flutter/material.dart';

class SidebarWidget extends StatelessWidget {
  final Function(int) onMenuTap;

  const SidebarWidget({super.key, required this.onMenuTap});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: Colors.orange),
            child: Center(
              child: Text(
                "ATBOOK ERP",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          ListTile(
            leading: const Icon(Icons.dashboard),
            title: const Text("Dashboard"),
            onTap: () => onMenuTap(0),
          ),

          ExpansionTile(
            leading: const Icon(Icons.account_balance),
            title: const Text("Accounting"),
            children: [
              ListTile(
                title: const Text("Chart Of Accounts"),
                onTap: () => onMenuTap(1),
              ),
              ListTile(
                title: const Text("Bank Accounts"),
                onTap: () => onMenuTap(2),
              ),
              ListTile(
                title: const Text("Expenses"),
                onTap: () => onMenuTap(3),
              ),
              ListTile(
                title: const Text("Deposits"),
                onTap: () => onMenuTap(4),
              ),
            ],
          ),

          ExpansionTile(
            leading: const Icon(Icons.shopping_cart),
            title: const Text("Sales"),
            children: [
              ListTile(
                title: const Text("Customers"),
                onTap: () => onMenuTap(5),
              ),
              ListTile(
                title: const Text("Invoices"),
                onTap: () => onMenuTap(6),
              ),
            ],
          ),

          ExpansionTile(
            leading: const Icon(Icons.badge),
            title: const Text("HRM"),
            children: [
              ListTile(
                title: const Text("Departments"),
                onTap: () => onMenuTap(7),
              ),
              ListTile(
                title: const Text("Employees"),
                onTap: () => onMenuTap(8),
              ),
              ListTile(
                title: const Text("Attendance"),
                onTap: () => onMenuTap(9),
              ),
              ListTile(
                title: const Text("Payroll"),
                onTap: () => onMenuTap(10),
              ),
            ],
          ),

          ListTile(
            leading: const Icon(Icons.people),
            title: const Text("Users"),
            onTap: () => onMenuTap(11),
          ),

          ListTile(
            leading: const Icon(Icons.security),
            title: const Text("Roles"),
            onTap: () => onMenuTap(12),
          ),

          ListTile(
            leading: const Icon(Icons.bar_chart),
            title: const Text("Reports"),
            onTap: () => onMenuTap(13),
          ),

          ListTile(
            leading: const Icon(Icons.notifications),
            title: const Text("Notifications"),
            onTap: () => onMenuTap(14),
          ),

          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text("Settings"),
            onTap: () => onMenuTap(15),
          ),
        ],
      ),
    );
  }
}
