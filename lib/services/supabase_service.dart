// ไฟล์นี้ใช้สำหรับสร้างการทำงานต่าง ๆ กับ Supabase
// CRUD กับ Table -> Database (PostgreSQL) -> Supabase
// Upload/delete file กับ Bucket -> Storage -> Supabase

import 'package:flutter_run_app/models/run.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  // สร้าง instance/ตัวแทน ของ Supabase เพื่อใช้งาน
  final supabase = Supabase.instance.client;

  // สร้างคำสั่ง/เมธอดการทำงานต่าง ๆ กับ Supabase
  // เมธอดดึงข้อมูลงานทั้งหมดจาก run_tb และรีเทิร์นค่าที่ได้จากการดึงไปใช้งาน
  Future<List<Run>> getRuns() async {
  // ดึงข้อมูลงานทั้งหมดจาก run_tb
  final data = await supabase.from('run_tb').select('*');
  // รีเทิร์นค่าที่ได้จากการดึงไปใช้งาน
  return data.map((run) => Run.fromJson(run)).toList();
  }

  // เมธอดเพิ่มข้อมูลไปยัง run_tb
  Future insertRun(Run run) async {
    await supabase.from('run_tb').insert(run.toJson());
  } 

  // เมธอดแก้ไขข้อมูลใน run_tb
  Future updateRun(String id, Run run) async {
    await supabase.from('run_tb').update(run.toJson()).eq('id', id);
  } 

  // เมธอดลบข้อมูลใน run_tb
  Future deleteRun(String id, Run run) async {
    await supabase.from('run_tb').delete().eq('id', id);
  } 
}
