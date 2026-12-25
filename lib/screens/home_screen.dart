import 'package:flutter/material.dart';

import '../config.dart';

/// Home: shows the reading log.
/// TODO(P1) AppBar title contains studentId · empty-state text when the list is empty
/// TODO(P3) each row is a Row (not ListTile): CircleAvatar(pages) · title · status icon
///          counter "อ่านจบ m/n เล่ม" · a very long title must not overflow
/// TODO(P4) FAB opens AddScreen and waits for the Book it pops
/// TODO(P5) tapping a row opens DetailScreen(book: ...) and waits for true
/// TODO(P6) decide where the list lives
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    const mint = Color(0xFFB9F1E7);

    return Scaffold(
      appBar: AppBar(
        title: Text('บันทึกการอ่าน · $studentId'),
        backgroundColor: mint,
      ),
      body: const Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Text(
              'อ่านจบ 0/0 เล่ม',
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            child: Center(
              child: Text('ยังไม่มีหนังสือ กด + เพื่อเพิ่ม'),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: mint,
        foregroundColor: Colors.black87,
        shape: const CircleBorder(),
        child: const Icon(Icons.add),
      ),
    );
  }
}
