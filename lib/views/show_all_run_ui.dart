import 'package:flutter/material.dart';
import 'package:flutter_run_app/models/run.dart';
import 'package:flutter_run_app/services/supabase_service.dart';
import 'package:flutter_run_app/views/add_run_ui.dart';
import 'package:flutter_run_app/views/update_delete_run_ui.dart';

class ShowAllRunUi extends StatefulWidget {
  const ShowAllRunUi({super.key});

  @override
  State<ShowAllRunUi> createState() => _ShowAllRunUiState();
}

class _ShowAllRunUiState extends State<ShowAllRunUi> {
  // สร้าง instance/ตัวแทน/object ของ SupabaseService
  final service = SupabaseService();

  // สร้างตัวแปรเพื่อเก็บข้อมูลที่ได้จากการดึงข้อมูลจาก Supabase
  List<Run> runs = [];

  // สร้างเมธอดเพื่อเรียกใช้งาน service ดึงข้อมูลมาเก็บในตัวแปร
  void loadRuns() async {
    final data = await service.getRuns();
    setState(() {
      runs = data;
    });
  }

  @override
  initState() {
    super.initState();
    // เรียกใช้งานเมธอดเพื่อดึงข้อมูล ตอนหน้าจอถูกเปิดขึ้นมา
    loadRuns();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Appbar
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        title: Text(
          'Run Tracker App',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      // ปุ่มเพิ่มข้อมูล
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AddRunUi(),
            ),
          ).then((value) => loadRuns());
        },
        backgroundColor: Colors.blueAccent,
        child: Icon(
          Icons.add,
          color: Colors.white,
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      // Body
      body: Center(
        child: Column(
          children: [
            // Logo
            SizedBox(height: 40),
            Image.asset(
              'assets/images/logo.png',
              width: 180,
              height: 180,
              fit: BoxFit.cover,
            ),
            SizedBox(height: 20),
            // ส่วนของ ListView ที่แสดงข้อมูลที่ดึงจาก Supabase
            Expanded(
              child: ListView.builder(
                itemCount: runs.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(
                      top: 10,
                      bottom: 10,
                      left: 35,
                      right: 35,
                    ),
                    child: ListTile(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => UpdateDeleteRunUi(
                              run: runs[index],
                            ),
                          ),
                        ).then((value) => loadRuns());
                      },
                      title: Text('วิ่ง: ${runs[index].run_name}'),
                      subtitle: Text('สถานที่: ${runs[index].run_where}'),
                      trailing: Icon(
                        Icons.info,
                        color: Colors.blue,
                      ),
                      tileColor: Colors.blueAccent.withOpacity(0.2),
                      contentPadding: EdgeInsets.all(10),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
