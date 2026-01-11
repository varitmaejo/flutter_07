import 'package:flutter/material.dart';
// ต้อง import หน้าเมนูหลัก เพื่อลิ้งค์ไปหา
import 'main_menu_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // กำหนดสีพื้นหลังให้ดูสบายตา
      backgroundColor: Colors.indigo[50],
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // --- ส่วนที่ 1: ไอคอนขนาดใหญ่ ---
              Container(
                padding: const EdgeInsets.all(30),
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.indigo.withOpacity(0.2),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.calculate_rounded, // ไอคอนเครื่องคิดเลข
                  size: 100,               // ขนาดใหญ่
                  color: Colors.indigo,    // สีหลัก
                ),
              ),

              const SizedBox(height: 30),

              // --- ส่วนที่ 2: ข้อความต้อนรับ ---
              const Text(
                "Super Calculator",
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.indigo,
                  letterSpacing: 1.5,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                "รวมเครื่องมือคำนวณไว้ในที่เดียว",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey[600],
                ),
              ),

              const SizedBox(height: 60),

              // --- ส่วนที่ 3: ปุ่มกดไปหน้าเมนูหลัก ---
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: SizedBox(
                  width: double.infinity,
                  height: 60, // ความสูงของปุ่ม
                  child: ElevatedButton(
                    onPressed: () {
                      // ใช้ pushReplacement เพื่อไม่ให้กดย้อนกลับมาหน้านี้ได้ (เหมือน Splash Screen)
                      // หรือถ้าอยากให้ย้อนกลับได้ ให้ใช้ Navigator.push เฉยๆ
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => const MainMenuPage()),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.indigo,
                      foregroundColor: Colors.white,
                      elevation: 5,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30), // ปุ่มขอบมน
                      ),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "เริ่มต้นใช้งาน",
                          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                        SizedBox(width: 10),
                        Icon(Icons.arrow_forward_rounded),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}