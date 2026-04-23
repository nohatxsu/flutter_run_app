import 'package:flutter/material.dart';
import 'package:flutter_run_app/models/run.dart';
import 'package:flutter_run_app/services/supabase_service.dart';
import 'package:intl/intl.dart';

class UpdateDeleteRunUi extends StatefulWidget {
  // สร้างตัวแปรเพื่อรับข้อมูลที่ถูกส่งมาจากหน้าหลัก ShowAllRunUi
  Run? run;
  UpdateDeleteRunUi({super.key, this.run});

  @override
  State<UpdateDeleteRunUi> createState() => _UpdateDeleteRunUiState();
}

class _UpdateDeleteRunUiState extends State<UpdateDeleteRunUi> {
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
  // เมธอดอัปโหลดไฟล์และบันทึกแก้ไขข้อมูลจากการกดปุ่มบันทึกแก้ไข
  Future<void> update() async {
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

  // Method สำหรับลบข้อมูล
  //---- เมธอด ลบข้อมูล
  Future<void> delete() async {
    //แสดง popup/dialog/modal ถามผู้ใช้ก่อนเพื่อยืนยันการลบข้อมูล
    await showDialog<void>(
      context: context, // ใช้ context แแสดงที่หน้าปัจจุบัน
      barrierDismissible: false, //เป็นการdisable การใช้งานปุ่ม < บน Android
      builder: (context) => AlertDialog(
        //สร้างหน้าตาของ dialog
        title: Text('ยืนยันการลบข้อมูล'), //กําหนด title ของ dialog
        content: Text('คุณต้องการลบข้อมูลแน่นะ ?'),
        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text('ยกเลิก'),
          ),
          ElevatedButton(
            onPressed: () async {
              // สร้าง instance/object/ตัวแทน ของ SupabaseService เพื่อใช้งานเมธอดต่างๆ ที่สร้างไว้ใน SupabaseService
              final service = SupabaseService();
              // ลบข้อมูลออกจาก Database
              await service.deleteRun(widget.run!.id!, widget.run!);

              //แสดงข้อความแจ้งผลการทำงาน
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('ลบข้อมูลสำเร็จ'),
                  backgroundColor: Colors.green,
                  duration: Duration(seconds: 2),
                ),
              );

              //ปิด Dialog
              Navigator.pop(context);
            },
            child: Text('ตกลง'),
          ),
        ],
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    runNameCtrl.text = widget.run!.run_name!;
    runWhereCtrl.text = widget.run!.run_where!;
    runTimeCtrl.text = widget.run!.run_time.toString();
    runWhenCtrl.text = widget.run!.run_when!;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        title: Text(
          'Run Tracker App (แก้ไข)',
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
                // ป้อนวิ่งเมื่อไหร่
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
                    //เรียกใช้เมธอด update เพื่ออัปโหลดไฟล์และบันทึกข้อมูล
                    update();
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
                // ปุ่มลบ
                ElevatedButton(
                  onPressed: () {
                    //ลบข้อมูล
                    delete().then((value) {
                      Navigator.pop(context);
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
                    "ลบ",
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
