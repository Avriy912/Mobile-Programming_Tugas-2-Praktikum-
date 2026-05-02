import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _controller = TextEditingController();

  String hasil = '';
  Color warna = Colors.black;

  String mode = "Ganjil Genap";

  // Fungsi FizzBuzz
  String fizzBuzz(int n) {
    if (n % 3 == 0 && n % 5 == 0) {
      return "FizzBuzz";
    } else if (n % 3 == 0) {
      return "Fizz";
    } else if (n % 5 == 0) {
      return "Buzz";
    } else {
      return n.toString();
    }
  }

  void proses() {
    String input = _controller.text;

    if (input.isEmpty) {
      setState(() {
        hasil = "Input tidak boleh kosong";
        warna = Colors.red;
      });
      return;
    }

    int? angka = int.tryParse(input);

    if (angka == null) {
      setState(() {
        hasil = "Input harus berupa angka";
        warna = Colors.red;
      });
      return;
    }

    setState(() {
      if (mode == "Ganjil Genap") {
        hasil = (angka % 2 == 0)
            ? "$angka adalah Bilangan Genap"
            : "$angka adalah Bilangan Ganjil";
      } else if (mode == "FizzBuzz") {
        hasil = fizzBuzz(angka);
      }
      warna = Colors.green;
    });
  }

  // Generate list 1–20
  List<String> generateDeret() {
    List<String> deret = [];
    for (int i = 1; i <= 20; i++) {
      deret.add(fizzBuzz(i));
    }
    return deret;
  }

  @override
  Widget build(BuildContext context) {
    List<String> deret = generateDeret();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Cek Ganjil Genap & FizzBuzz"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Dropdown Mode
            DropdownButton<String>(
              value: mode,
              isExpanded: true,
              items: const [
                DropdownMenuItem(
                  value: "Ganjil Genap",
                  child: Text("Ganjil / Genap"),
                ),
                DropdownMenuItem(
                  value: "FizzBuzz",
                  child: Text("FizzBuzz"),
                ),
                DropdownMenuItem(
                  value: "Deret FizzBuzz",
                  child: Text("Deret FizzBuzz 1–20"),
                ),
              ],
              onChanged: (value) {
                setState(() {
                  mode = value!;
                  hasil = '';
                });
              },
            ),

            const SizedBox(height: 16),

            // Kalau bukan mode list → tampilkan input & tombol
            if (mode != "Deret FizzBuzz") ...[
              TextField(
                controller: _controller,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Masukkan angka",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: proses,
                child: const Text("Cek"),
              ),
              const SizedBox(height: 20),
              Text(
                hasil,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: warna,
                ),
              ),
            ],

            // Mode ListView
            if (mode == "Deret FizzBuzz") ...[
              const SizedBox(height: 16),
              Expanded(
                child: ListView.separated(
                  itemCount: deret.length,
                  separatorBuilder: (context, index) =>
                  const Divider(),
                  itemBuilder: (context, index) {
                    return ListTile(
                      leading: CircleAvatar(
                        child: Text("${index + 1}"),
                      ),
                      title: Text(deret[index]),
                    );
                  },
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}