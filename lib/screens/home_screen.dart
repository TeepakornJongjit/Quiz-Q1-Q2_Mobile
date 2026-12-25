import 'package:flutter/material.dart';

import '../config.dart';
import '../models/book.dart';
import 'add_screen.dart';
import 'detail_screen.dart';

/// Home: shows the reading log.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Book> _books = [];

  Future<void> _addBook() async {
    final book = await Navigator.of(
      context,
    ).push<Book>(MaterialPageRoute(builder: (_) => const AddScreen()));
    if (!mounted) return;
    if (book == null) return;

    setState(() {
      _books.add(book);
    });
  }

  Future<void> _openDetail(Book book) async {
    final finished = await Navigator.of(
      context,
    ).push<bool>(MaterialPageRoute(builder: (_) => DetailScreen(book: book)));
    if (!mounted) return;
    if (finished != true || book.finished) return;

    setState(() {
      book.finished = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    const mint = Color(0xFFB9F1E7);
    final finishedCount = _books.where((book) => book.finished).length;

    return Scaffold(
      appBar: AppBar(
        title: Text('บันทึกการอ่าน · $studentId'),
        backgroundColor: mint,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Text(
              'อ่านจบ $finishedCount/${_books.length} เล่ม',
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            child: _books.isEmpty
                ? const Center(child: Text('ยังไม่มีหนังสือ กด + เพื่อเพิ่ม'))
                : ListView.builder(
                    itemCount: _books.length,
                    itemBuilder: (context, index) {
                      final book = _books[index];
                      return InkWell(
                        onTap: () => _openDetail(book),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          child: Row(
                            children: [
                              CircleAvatar(
                                backgroundColor: mint,
                                child: Text('${book.pages}'),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  book.title,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    decoration: book.finished
                                        ? TextDecoration.lineThrough
                                        : null,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Icon(
                                book.finished
                                    ? Icons.check_circle
                                    : Icons.menu_book,
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addBook,
        backgroundColor: mint,
        foregroundColor: Colors.black87,
        shape: const CircleBorder(),
        child: const Icon(Icons.add),
      ),
    );
  }
}
