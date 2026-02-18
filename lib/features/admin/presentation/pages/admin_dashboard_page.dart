import 'package:flutter/material.dart';
import 'category_management_page.dart';
import 'department_management_page.dart';
import 'item_management_page.dart';
import 'option_management_page.dart';

class AdminDashboardPage extends StatelessWidget {
  const AdminDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50], // Light background for contrast
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: const Text(
          'Admin Dashboard',
          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold),
        ),
        iconTheme: const IconThemeData(color: Colors.black87),
        actions: [
          IconButton(icon: const Icon(Icons.notifications_none), onPressed: () {}),
          const SizedBox(width: 8),
          const CircleAvatar(
            backgroundColor: Colors.orange,
            radius: 16,
            child: Icon(Icons.person, size: 20, color: Colors.white),
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Welcome back, Admin",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black87),
            ),
            const Text("Manage your store efficiently", style: TextStyle(fontSize: 16, color: Colors.grey)),
            const SizedBox(height: 24),

            // Grid of Actions
            Expanded(
              child: GridView.count(
                crossAxisCount: 2, // 2 columns
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 1.1, // Slightly taller cards
                children: [
                  _buildDashboardCard(
                    context,
                    title: "Departments",
                    subtitle: "Manage business units",
                    icon: Icons.business,
                    color: Colors.blueAccent,
                    onTap: () =>
                        Navigator.push(context, MaterialPageRoute(builder: (_) => const DepartmentManagementPage())),
                  ),
                  _buildDashboardCard(
                    context,
                    title: "Categories",
                    subtitle: "Organize products",
                    icon: Icons.category,
                    color: Colors.orangeAccent,
                    onTap: () =>
                        Navigator.push(context, MaterialPageRoute(builder: (_) => const CategoryManagementPage())),
                  ),
                  _buildDashboardCard(
                    context,
                    title: "Items",
                    subtitle: "Food & Products",
                    icon: Icons.fastfood,
                    color: Colors.redAccent,
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ItemManagementPage())),
                  ),
                  _buildDashboardCard(
                    context,
                    title: "Options",
                    subtitle: "Add-ons & Variants",
                    icon: Icons.settings,
                    color: Colors.purpleAccent,
                    onTap: () =>
                        Navigator.push(context, MaterialPageRoute(builder: (_) => const OptionManagementPage())),
                  ),
                  // Placeholder for future features
                  _buildDashboardCard(
                    context,
                    title: "Orders",
                    subtitle: "View Transactions",
                    icon: Icons.receipt_long,
                    color: Colors.green,
                    onTap: () {
                      // Navigator.push(context, MaterialPageRoute(builder: (_) => const OrderManagementPage()));
                    },
                  ),
                  _buildDashboardCard(
                    context,
                    title: "Analytics",
                    subtitle: "Sales Reports",
                    icon: Icons.bar_chart,
                    color: Colors.teal,
                    onTap: () {},
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDashboardCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      color: Colors.white,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(color: color.withOpacity(0.1), shape: BoxShape.circle),
                child: Icon(icon, color: color, size: 32),
              ),
              const Spacer(),
              Text(
                title,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
              ),
              const SizedBox(height: 4),
              Text(subtitle, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
            ],
          ),
        ),
      ),
    );
  }
}
