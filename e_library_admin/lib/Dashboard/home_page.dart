import 'package:flutter/material.dart';

class AdminHomePage extends StatelessWidget {
  const AdminHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E3C72),
        title: const Text("Admin Dashboard"),
      ),
      drawer: Drawer(
        child: Column(
          children: [
            UserAccountsDrawerHeader(
              accountName: const Text("Admin Name"),
              accountEmail: const Text("admin@elibrary.com"),
              currentAccountPicture: CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(Icons.admin_panel_settings, color: Color(0xFF1E3C72), size: 40),
              ),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF1E3C72), Color(0xFF2A5298)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
            ),
            _drawerItem(
              icon: Icons.book,
              text: "Book Management",
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, "/bookManagement");
              },
            ),
            _drawerItem(
              icon: Icons.people,
              text: "User Management",
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, "/userManagement");
              },
            ),
            _drawerItem(
              icon: Icons.library_books,
              text: "Borrow/Return Management",
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, "/borrowReturnManagement");
              },
            ),
            _drawerItem(
              icon: Icons.analytics,
              text: "Reports & Analytics",
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, "/reportsAnalytics");
              },
            ),
            const Spacer(),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text("Logout"),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushReplacementNamed(context, "/signin");
              },
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: GridView(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 20,
            mainAxisSpacing: 20,
            childAspectRatio: 1.2,
          ),
          children: [
            _dashboardCard(
              context,
              icon: Icons.book,
              title: "Book Management",
              description: "Add/Edit/Delete books & Upload PDFs/ePub",
              color: Colors.blueAccent,
              routeName: "/bookManagement",
            ),
            _dashboardCard(
              context,
              icon: Icons.people,
              title: "User Management",
              description: "View users, borrowing history, block/unblock",
              color: Colors.green,
              routeName: "/userManagement",
            ),
            _dashboardCard(
              context,
              icon: Icons.library_books,
              title: "Borrow/Return Management",
              description: "Approve/Reject borrow requests, set return dates",
              color: Colors.orange,
              routeName: "/borrowReturnManagement",
            ),
            _dashboardCard(
              context,
              icon: Icons.analytics,
              title: "Reports & Analytics",
              description: "Most borrowed books, active users, overdue stats",
              color: Colors.purple,
              routeName: "/reportsAnalytics",
            ),
          ],
        ),
      ),
    );
  }

  Widget _drawerItem({required IconData icon, required String text, required VoidCallback onTap}) {
    return ListTile(
      leading: Icon(icon, color: const Color(0xFF1E3C72)),
      title: Text(
        text,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
      ),
      onTap: onTap,
    );
  }

  Widget _dashboardCard(BuildContext context,
      {required IconData icon,
        required String title,
        required String description,
        required Color color,
        required String routeName}) {
    return InkWell(
      onTap: () {
        Navigator.pushNamed(context, routeName);
      },
      borderRadius: BorderRadius.circular(15),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: [color.withOpacity(0.85), color]),
          borderRadius: BorderRadius.circular(15),
          boxShadow: const [
            BoxShadow(color: Colors.black26, blurRadius: 5, offset: Offset(2, 2)),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 50, color: Colors.white),
            const SizedBox(height: 15),
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              description,
              style: const TextStyle(color: Colors.white70, fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }
}
