import 'package:bmi_cal/widgets/app_drawer.dart';
import 'package:flutter/material.dart';

class BmiCalculatorPage extends StatefulWidget {
  const BmiCalculatorPage({super.key});

  @override
  State<BmiCalculatorPage> createState() => _BmiCalculatorPageState();
}

class _BmiCalculatorPageState extends State<BmiCalculatorPage> {
  // ---------------------------------------------------------
  // ส่วนที่ 1: การประกาศตัวแปร (Variables)
  // ---------------------------------------------------------

  // Controller เชื่อมต่อกับ TextField
  // ทำให้เราสามารถอ่านค่า (.text) หรือสั่งล้างค่า (.clear) ได้
  final TextEditingController _heightController = TextEditingController();
  final TextEditingController _weightController = TextEditingController();

  // ตัวแปรเก็บเพศ: ต้องเป็น String? (มี ?) เพราะตอนเริ่มแอปยังไม่มีการเลือก (เป็น null)
  String? _selectedGender;

  // ตัวแปรเก็บผลลัพธ์ BMI: เป็น double? เพราะตอนเริ่มยังไม่ได้คำนวณ
  // เราจะใช้ค่า null นี้เป็นตัวบอกว่า "ยังไม่ต้องแสดงผลลัพธ์ที่หน้าจอ"
  double? _bmiValue;

  // ตัวแปรเก็บข้อความและสีที่จะแสดงผลตามเกณฑ์
  String _resultText = "";
  String _resultDetail = "";
  Color _resultColor = Colors.black;

  // ---------------------------------------------------------
  // ส่วนที่ 2: ฟังก์ชันการทำงาน (Logic)
  // ---------------------------------------------------------

  // ฟังก์ชันคำนวณ BMI จะทำงานเมื่อกดปุ่ม "คำนวณผลลัพธ์"
  void _calculateBmi() {
    // 2.1 การตรวจสอบข้อมูล (Validation)
    // เช็คว่าผู้ใช้ลืมกรอกช่องไหนหรือเปล่า?
    if (_heightController.text.isEmpty ||
        _weightController.text.isEmpty ||
        _selectedGender == null) {

      // ถ้าข้อมูลไม่ครบ ให้แสดงแถบแจ้งเตือนด้านล่าง (SnackBar)
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('กรุณากรอกข้อมูลให้ครบถ้วน'),
          backgroundColor: Colors.red,
        ),
      );
      return; // สั่งจบฟังก์ชันทันที ไม่ต้องคำนวณต่อ
    }

    // 2.2 การคำนวณและอัปเดตหน้าจอ
    // ต้องใช้ setState เพื่อบอก Flutter ว่าข้อมูลเปลี่ยนแล้วนะ ให้วาดหน้าจอใหม่ด้วย
    setState(() {
      // แปลงข้อความ (String) จากช่องกรอก เป็นตัวเลข (double)
      // หาร 100 เพื่อแปลง เซนติเมตร เป็น เมตร
      double heightM = double.parse(_heightController.text) / 100;
      double weightKg = double.parse(_weightController.text);

      // สูตร BMI = น้ำหนัก (kg) หารด้วย ส่วนสูงกำลังสอง (m^2)
      _bmiValue = weightKg / (heightM * heightM);

      // 2.3 การแปลผลแยกตามเพศ (Decision Logic)
      if (_selectedGender == 'ชาย') {
        // --- เกณฑ์สำหรับผู้ชาย ---
        if (_bmiValue! < 18.5) {
          _resultText = "น้ำหนักน้อย (ชาย)";
          _resultDetail = "ควรรับประทานอาหารที่มีประโยชน์เพื่อเพิ่มน้ำหนัก";
          _resultColor = Colors.blue;
        } else if (_bmiValue! < 25.0) {
          _resultText = "ปกติ (ชาย)";
          _resultDetail = "รักษาสุขภาพให้แข็งแรงต่อไป";
          _resultColor = Colors.green;
        } else if (_bmiValue! < 30.0) {
          _resultText = "ท้วม / โรคอ้วนระดับ 1 (ชาย)";
          _resultDetail = "ควรออกกำลังกายและควบคุมอาหาร";
          _resultColor = Colors.orange;
        } else {
          _resultText = "อ้วนมาก / โรคอ้วนระดับ 2 (ชาย)";
          _resultDetail = "ควรปรึกษาแพทย์เพื่อลดน้ำหนัก";
          _resultColor = Colors.red;
        }
      } else {
        // --- เกณฑ์สำหรับผู้หญิง ---
        // (ตัวอย่างการปรับเกณฑ์ให้ต่างกันเล็กน้อย)
        if (_bmiValue! < 18.5) {
          _resultText = "น้ำหนักน้อย (หญิง)";
          _resultDetail = "ผอมเกินไป ควรดูแลโภชนาการ";
          _resultColor = Colors.blue;
        } else if (_bmiValue! < 24.0) {
          _resultText = "ปกติ (หญิง)";
          _resultDetail = "หุ่นดี สุขภาพแข็งแรง";
          _resultColor = Colors.green;
        } else if (_bmiValue! < 29.0) {
          _resultText = "เริ่มอ้วน (หญิง)";
          _resultDetail = "ควรเริ่มควบคุมแป้งและน้ำตาล";
          _resultColor = Colors.orange;
        } else {
          _resultText = "อ้วนมาก (หญิง)";
          _resultDetail = "เสี่ยงต่อสุขภาพ ควรพบแพทย์";
          _resultColor = Colors.red;
        }
      }
    });
  }

  // ฟังก์ชันสำหรับปุ่ม "เริ่มใหม่"
  void _resetForm() {
    setState(() {
      _heightController.clear(); // ล้างช่องพิมพ์
      _weightController.clear();
      _selectedGender = null;    // ล้างตัวเลือกเพศ
      _bmiValue = null;          // ล้างค่า BMI (เพื่อให้หน้าจอซ่อนผลลัพธ์)
      _resultText = "";
      _resultDetail = "";
      _resultColor = Colors.black;
    });
  }

  // ---------------------------------------------------------
  // ส่วนที่ 3: การสร้างหน้าจอ (User Interface)
  // ---------------------------------------------------------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("คำนวณ BMI"),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      drawer: AppDrawer(),
      // SingleChildScrollView ช่วยให้เลื่อนหน้าจอได้เมื่อคีย์บอร์ดบัง
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              // --- 3.1 ส่วนเลือกเพศ (Radio) ---
              Card(
                elevation: 2,
                child: Column(
                  children: [
                    const Padding(
                      padding: EdgeInsets.all(10.0),
                      child: Text("ระบุเพศ", style: TextStyle(fontSize: 16)),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        // ปุ่มเลือกชาย
                        Row(
                          children: [
                            Radio<String>(
                              value: "ชาย",               // ค่าประจำปุ่มนี้คือ "ชาย"
                              groupValue: _selectedGender, // ตรวจสอบว่าตรงกับค่าที่เลือกปัจจุบันไหม
                              activeColor: Colors.blue,
                              onChanged: (val) {
                                // เมื่อกดปุ่ม ให้เอาค่า "ชาย" ไปใส่ในตัวแปร _selectedGender
                                setState(() => _selectedGender = val);
                              },
                            ),
                            const Text("ชาย"),
                          ],
                        ),
                        // ปุ่มเลือกหญิง
                        Row(
                          children: [
                            Radio<String>(
                              value: "หญิง",
                              groupValue: _selectedGender,
                              activeColor: Colors.pink,
                              onChanged: (val) {
                                setState(() => _selectedGender = val);
                              },
                            ),
                            const Text("หญิง"),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // --- 3.2 ส่วนกรอกข้อมูล (TextField) ---
              TextField(
                controller: _heightController,      // ผูกกับ Controller ที่ประกาศไว้
                keyboardType: TextInputType.number, // บังคับคีย์บอร์ดตัวเลข
                decoration: const InputDecoration(
                  labelText: "ส่วนสูง (cm)",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.height),
                ),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: _weightController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "น้ำหนัก (kg)",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.monitor_weight),
                ),
              ),
              const SizedBox(height: 25),

              // --- 3.3 ปุ่มคำนวณ (Button) ---
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _calculateBmi, // กดปุ่มแล้วเรียกฟังก์ชันคำนวณ
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text("คำนวณผลลัพธ์", style: TextStyle(fontSize: 18)),
                ),
              ),

              TextButton(
                onPressed: _resetForm, // ปุ่มล้างค่า
                child: const Text("เริ่มใหม่"),
              ),

              // --- 3.4 ส่วนแสดงผลลัพธ์ (Conditional Display) ---
              // เช็คเงื่อนไข: ถ้า _bmiValue "ไม่เป็นค่าว่าง" (คำนวณเสร็จแล้ว)
              // ถึงจะแสดง Widget ภายในบล็อกนี้ออกมา
              if (_bmiValue != null) ...[
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: _resultColor.withOpacity(0.1), // พื้นหลังจางๆ ตามสีผลลัพธ์
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: _resultColor, width: 2),
                  ),
                  child: Column(
                    children: [
                      Text("เพศ: $_selectedGender", style: const TextStyle(fontSize: 16)),
                      const SizedBox(height: 5),
                      const Text("ค่า BMI ของคุณ", style: TextStyle(fontSize: 18)),

                      // แสดงตัวเลขทศนิยม 2 ตำแหน่ง
                      Text(
                        _bmiValue!.toStringAsFixed(2),
                        style: TextStyle(
                          fontSize: 40,
                          fontWeight: FontWeight.bold,
                          color: _resultColor,
                        ),
                      ),
                      const SizedBox(height: 10),

                      // แสดงข้อความแปลผล (เช่น ปกติ, อ้วน)
                      Text(
                        _resultText,
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: _resultColor,
                        ),
                      ),
                      const SizedBox(height: 5),

                      // แสดงคำแนะนำเพิ่มเติม
                      Text(
                        _resultDetail,
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}