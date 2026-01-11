import 'package:flutter/material.dart';
import 'bmi_calculator_page.dart';

class MainMenuPage extends StatelessWidget {
  const MainMenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("เมนูหลัก"),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Container(
        color: Colors.grey[100],
        padding: const EdgeInsets.all(20),
        child: GridView.count(
          crossAxisCount: 2, // 2 ปุ่มต่อแถว
          mainAxisSpacing: 20,
          crossAxisSpacing: 20,
          children: [
            // ปุ่มที่ 1: ไปหน้า BMI (ลิ้งค์จริง)
            _buildMenuButton(
              context,
              title: "คำนวณ BMI",
              icon: Icons.accessibility_new,
              color: Colors.teal,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const BmiCalculatorPage()),
                );
              },
            ),
            // ปุ่มที่ 2-6: ปุ่มตัวอย่าง (ยังไม่ได้ลิ้งค์ไปไหน)
            _buildMenuButton(context, title: "คำนวณ 2", icon: Icons.person, color: Colors.blue, onTap: () {}),
            _buildMenuButton(context, title: "คำนวณ 3", icon: Icons.settings, color: Colors.orange, onTap: () {}),
            _buildMenuButton(context, title: "คำนวณ 4", icon: Icons.bar_chart, color: Colors.purple, onTap: () {}),
            _buildMenuButton(context, title: "คำนวณ 5", icon: Icons.article, color: Colors.redAccent, onTap: () {}),
            _buildMenuButton(context, title: "คำนวณ 6", icon: Icons.help, color: Colors.green, onTap: () {}),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuButton(BuildContext context, {required String title, required IconData icon, required Color color, required VoidCallback onTap}) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        elevation: 5,
      ),
      onPressed: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 40),
          const SizedBox(height: 10),
          Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}