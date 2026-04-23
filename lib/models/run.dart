// ไฟล์ที่สร้างขึ้นเพื่อแมปกับข้อมูลใน table ที่เราจะทำงานด้วย
class Run {
  // ตัวแปรที่แมปกับชื่อคอลัมน์ใน table
  String? id;
  String? run_name;
  String? run_where;
  int? run_time;
  String? run_when;

  // construct
  Run({
    this.id,
    this.run_name,
    this.run_where,
    this.run_time,
    this.run_when,
  });

  // แปลงข้อมูลจาก Server/Cloud ซึ่งเป็นข้อมูล JSON มาเป็นข้อมูลที่จะใช้ในแอป (fromJson)
  factory Run.fromJson(Map<String, dynamic> json) => Run(
        id: json['id'],
        run_name: json['run_name'],
        run_where: json['run_where'],
        run_time: json['run_time'],
        run_when: json['run_when'],
      );

  // แปลงข้อมูลในแอปเป็น JSON เพื่อส่งไปยัง Server/Cloud (toJson)
  Map<String, dynamic> toJson() => {
        'run_name': run_name,
        'run_where': run_where,
        'run_time': run_time,
        'run_when': run_when,
      };
}
