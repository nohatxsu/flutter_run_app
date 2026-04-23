import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:flutter_run_app/models/run.dart';
import 'package:flutter_run_app/services/supabase_service.dart';

class AddRunUi extends StatefulWidget {
  const AddRunUi({super.key});

  @override
  State<AddRunUi> createState() => _AddRunUiState();
}

class _AddRunUiState extends State<AddRunUi> {
  // สร้างตัวควบคุม TextField และตัวแปรที่จะต้องเก็บข้อมูลที่ผู้ใช้ป้อนหรือเลือก เพื่อบันทึกใน task_tb
  TextEditingController runNameCtrl = TextEditingController();
  TextEditingController runWhereCtrl = TextEditingController();
  TextEditingController runTimeCtrl = TextEditingController();
  TextEditingController runWhenCtrl = TextEditingController();

  //---- เปิดปฏิทันเลือกวันที่ และกำหนดค่าวันที่ ----
  DateTime? selectedDate;

  Future<void> pickDate() async {
    //เปิดปฏิทิน
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );

    //เอาค่าวันที่เลือกจากปฏิทินไปกำหนดให้กับ taskDuedateCtrl
    if (picked != null) {
      setState(() {
        selectedDate = picked;
        runWhenCtrl.text = DateFormat('yyyy-MM-dd').format(picked);
      });
    }
  }
  //-------------------------

  //---- เมธอดอัปโหลดไฟล์ และบันทึกข้อมูลจากการกดปุ่มบันทึก ----
  Future<void> save() async {
    // Validate UI ว่าผู้ใช้งานป้อนหรือเลือกข้อมูลครบถ้วนหรือยัง ถ้ายังแสดงข้อความแจ้ง
    if (runNameCtrl.text.isEmpty ||
        runWhereCtrl.text.isEmpty ||
        runTimeCtrl.text.isEmpty ||
        runWhenCtrl.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('กรุณาป้อนข้อมูลให้ครบถ้วน'),
          backgroundColor: Colors.red,
          duration: Duration(seconds: 2),
        ),
      );

      return; //*** อย่าลืม return เพื่อไม่ให้ทำงานต่อ หรือ ให้ออกจากการทำงานของเมธอดนี้เลย
    }

    // สร้าง instance/object/ตัวแทน ของ SupabaseService เพื่อใช้งานเมธอดต่างๆ ที่สร้างไว้ใน SupabaseService
    final service = SupabaseService();

    // บันทึกข้อมูลลง run_tb
    // แพ็กข้อมูล
    final run = Run(
      run_name: runNameCtrl.text,
      run_where: runWhereCtrl.text,
      run_time: int.parse(runTimeCtrl.text),
      run_when: runWhenCtrl.text,
    );
    // เรียกใช้เมธอด insertRun ที่สร้างไว้ใน SupabaseService เพื่อบันทึกข้อมูลลง run_tb
    await service.insertRun(run);

    // แจ้งผลการทำงาน (แสดงเป็น SnackBar หรือ AlertDialog ก็ได้)
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('บันทึกข้อมูลสำเร็จ'),
        backgroundColor: Colors.green,
        duration: Duration(seconds: 2),
      ),
    );

    // ย้อนกลับไปยังหน้าหลัก ShowAllTaskUi
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        title: Text(
          'Run Tracker App (เพิ่ม)',
          style: TextStyle(
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(
            Icons.arrow_back_ios_new_rounded,
            color: Colors.white,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(
            top: 30,
            left: 45,
            right: 45,
            bottom: 50,
          ),
          child: Center(
            child: Column(
              children: [
                // ป้อนวิ่งอะไร
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'วิ่งอะไร',
                    style: TextStyle(
                      fontSize: 18,
                    ),
                  ),
                ),
                TextField(
                  controller: runNameCtrl,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5.0),
                    ),
                    hintText: 'เช่น วิ่งออกกำลังกาย, วิ่งแข่ง',
                  ),
                ),
                SizedBox(height: 20),
                // ป้อนวิ่งที่ไหน
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'วิ่งที่ไหน',
                    style: TextStyle(
                      fontSize: 18,
                    ),
                  ),
                ),
                TextField(
                  controller: runWhereCtrl,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5.0),
                    ),
                    hintText: 'เช่น สวนสาธารณะ, ริมทะเล',
                  ),
                ),
                SizedBox(height: 20),
                // ป้อนวิ่งกี่นาที
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'วิ่งกี่นาที',
                    style: TextStyle(
                      fontSize: 18,
                    ),
                  ),
                ),
                TextField(
                  controller: runTimeCtrl,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5.0),
                    ),
                    hintText: 'เช่น 30, 60',
                  ),
                ),
                SizedBox(height: 20),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'วิ่งวันไหน',
                    style: TextStyle(
                      fontSize: 18,
                    ),
                  ),
                ),
                TextField(
                  controller: runWhenCtrl,
                  readOnly: true,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5.0),
                    ),
                    hintText: 'เช่น 2020-01-31',
                    suffixIcon: Icon(Icons.calendar_today),
                  ),
                  onTap: () {
                    pickDate();
                  },
                ),
                SizedBox(height: 20),
                // ปุ่มบันทึก
                ElevatedButton(
                  onPressed: () {
                    //เรียกใช้เมธอด save เพื่ออัปโหลดไฟล์และบันทึกข้อมูล
                    save();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5.0),
                    ),
                    fixedSize: Size(
                      MediaQuery.of(context).size.width,
                      50,
                    ),
                  ),
                  child: Text(
                    "บันทึก",
                    style: TextStyle(
                      color: Colors.white,
                    ),
                  ),
                ),
                SizedBox(height: 10),
                // ปุ่มยกเลิก
                ElevatedButton(
                  onPressed: () {
                    //เคลียหน้าจอ
                    setState(() {
                      runNameCtrl.clear();
                      runWhereCtrl.clear();
                      runTimeCtrl.clear();
                      runWhenCtrl.clear();
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5.0),
                    ),
                    fixedSize: Size(
                      MediaQuery.of(context).size.width,
                      50,
                    ),
                  ),
                  child: Text(
                    "ยกเลิก",
                    style: TextStyle(
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
