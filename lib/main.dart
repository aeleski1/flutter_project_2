import 'package:flutter/material.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';
import 'home_page.dart';
import 'profile_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int currentIndex = 0;

  String summary = "";
  String experience = "";

  final TextEditingController summaryController = TextEditingController();
  final TextEditingController expController = TextEditingController();

  void submitData() {
    final sum = summaryController.text.trim();
    final exp = expController.text.trim();

    // VALIDASI
    if (sum.isEmpty || exp.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Summary & Experience tidak boleh kosong"),
        ),
      );
      return;
    }

    setState(() {
      summary = sum;
      experience = exp;
      currentIndex = 1; // pindah ke Profile

      // clear form
      summaryController.clear();
      expController.clear();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Data berhasil disimpan")),
    );
  }

  void deleteData() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Konfirmasi"),
        content: const Text("Yakin hapus data?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Batal"),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                summary = "";
                experience = "";
                summaryController.clear();
                expController.clear();
              });

              Navigator.pop(context);

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Data dihapus")),
              );
            },
            child: const Text("Hapus"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: currentIndex == 0
            ? HomePage(
                summaryController: summaryController,
                expController: expController,
                onSubmit: submitData,
                onDelete: deleteData,
              )
            : ProfilePage(
                summary: summary,
                experience: experience,
              ),
        bottomNavigationBar: SalomonBottomBar(
          currentIndex: currentIndex,
          onTap: (i) => setState(() => currentIndex = i),
          items: [
            SalomonBottomBarItem(
              icon: const Icon(Icons.home),
              title: const Text("Beranda"),
              selectedColor: Colors.blue,
            ),
            SalomonBottomBarItem(
              icon: const Icon(Icons.person),
              title: const Text("Profile"),
              selectedColor: Colors.indigo,
            ),
          ],
        ),
      ),
    );
  }
}