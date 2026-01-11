import 'package:bmi_cal/pages/bmi_calculator_page.dart';
import 'package:bmi_cal/pages/main_menu_page.dart';
import 'package:flutter/material.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          // --- ส่วนหัว (Header) ---
          UserAccountsDrawerHeader(
            decoration: const BoxDecoration(color: Colors.indigo),
            accountName: const Text(
              "เมนูหลัก",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            accountEmail: const Text("เลือกรายการที่ต้องการใช้งาน"),
            currentAccountPicture: const CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(Icons.apps, size: 40, color: Colors.indigo),
            ),
          ),

          // --- รายการเมนู (List Items) ---
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                // 1. เมนูกลับหน้าหลัก (Home)
                ListTile(
                  leading: const Icon(Icons.home, color: Colors.grey),
                  title: const Text('หน้าหลัก'),
                  onTap: () {
                    Navigator.pop(context); // ปิด Drawer
                    // ไปที่หน้า MainMenuPage (ใช้ pushReplacement เพื่อไม่ให้ซ้อนกัน)
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => const MainMenuPage()),
                    );
                  },
                ),

                const Divider(), // เส้นคั่นแบ่งโซน

                // 2. เมนูคำนวณ BMI (ลิ้งค์จริง)
                ListTile(
                  leading: const Icon(Icons.accessibility_new, color: Colors.teal),
                  title: const Text('คำนวณ BMI'),
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const BmiCalculatorPage()),
                    );
                  },
                ),

                // 3. เมนูคำนวณ 2 (ตัวอย่าง)
                ListTile(
                  leading: const Icon(Icons.person, color: Colors.blue),
                  title: const Text('คำนวณ 2'),
                  onTap: () {
                    Navigator.pop(context);
                    // ใส่ code เปลี่ยนหน้าตรงนี้ในอนาคต
                  },
                ),

                // 4. เมนูคำนวณ 3 (ตัวอย่าง)
                ListTile(
                  leading: const Icon(Icons.settings, color: Colors.orange),
                  title: const Text('คำนวณ 3'),
                  onTap: () {
                    Navigator.pop(context);
                  },
                ),

                // 5. เมนูคำนวณ 4 (ตัวอย่าง)
                ListTile(
                  leading: const Icon(Icons.bar_chart, color: Colors.purple),
                  title: const Text('คำนวณ 4'),
                  onTap: () {
                    Navigator.pop(context);
                  },
                ),

                // 6. เมนูคำนวณ 5 (ตัวอย่าง)
                ListTile(
                  leading: const Icon(Icons.article, color: Colors.redAccent),
                  title: const Text('คำนวณ 5'),
                  onTap: () {
                    Navigator.pop(context);
                  },
                ),

                // 7. เมนูคำนวณ 6 (ตัวอย่าง)
                ListTile(
                  leading: const Icon(Icons.help, color: Colors.green),
                  title: const Text('คำนวณ 6'),
                  onTap: () {
                    Navigator.pop(context);
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}