import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Care Soft & 재고 앱',
      home: const FirstPage(),
    );
  }
}

// 첫 화면: 로고 + 버튼
class FirstPage extends StatelessWidget {
  const FirstPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 로고 이미지 (assets 에 추가해둔 이미지 사용)
            Image.asset(
              'assets/logo.png',
              width: 150,
              height: 150,
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () {
                // 버튼 누르면 InventoryPage 로 이동
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const InventoryPage()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black87,
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
              ),
              child: const Text(
                'Get Started',
                style: TextStyle(fontSize: 18, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// 두 번째 화면: 재고 현황
class InventoryPage extends StatelessWidget {
  const InventoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('재고 현황'),
        backgroundColor: Colors.white,
      ),
      body: const InventoryTable(),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          debugPrint("카메라 버튼 클릭됨!");
        },
        backgroundColor: Colors.black87,
        elevation: 6,
        child: const Icon(Icons.camera_alt, color: Colors.white),
      ),
    );
  }
}

class InventoryTable extends StatelessWidget {
  const InventoryTable({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        headingRowColor: MaterialStateProperty.all(Colors.grey[800]),
        columns: const [
          DataColumn(
            label: Text(
              '물품명',
              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
            ),
          ),
          DataColumn(
            label: Text(
              '유통기한',
              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
            ),
          ),
          DataColumn(
            label: Text(
              '개수',
              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
            ),
          ),
          DataColumn(
            label: Text(
              '설정',
              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
            ),
          ),
        ],
        rows: [
          _buildRow('사과', '2024-02-15 (3일 임박)', '25개'),
          _buildRow('우유', '2024-01-20 (5일 임박)', '8개'),
          _buildRow('빵', '2024-01-18 (2일 임박)', '12개'),
          _buildRow('계란', '2024-01-25 (7일 임박)', '30개'),
          _buildRow('치킨', '2024-01-22 (1일 임박)', '5개'),
        ],
      ),
    );
  }

  DataRow _buildRow(String name, String date, String count) {
    return DataRow(cells: [
      DataCell(Text(name)),
      DataCell(Text(date, style: const TextStyle(color: Colors.red))),
      DataCell(Text(count)),
      const DataCell(Icon(Icons.settings, color: Colors.black87)),
    ]);
  }
}