import 'package:flutter/material.dart';

void main() {
  runApp(const KalkulatorApp());
}

class KalkulatorApp extends StatelessWidget {
  const KalkulatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kalkulator BMI',
      theme: ThemeData(
        colorSchemeSeed: Colors.teal,
        useMaterial3: true,
      ),
      home: const KalkulatorScreen(),
    );
  }
}

class KalkulatorScreen extends StatefulWidget {
  const KalkulatorScreen({super.key});

  @override
  State<KalkulatorScreen> createState() => _KalkulatorScreenState();
}

class _KalkulatorScreenState extends State<KalkulatorScreen> {
  final _berat = TextEditingController();
  final _tinggi = TextEditingController();

  double? _hasil;
  String? _keterangan;
  String? _gender;

  void hitungBMI() {
    final double weight = double.tryParse(_berat.text) ?? 0;
    final double height = double.tryParse(_tinggi.text) ?? 0;

    setState(() {
      if (weight > 0 && height > 0 && _gender != null) {
        final double heightInM = height / 100;
        final double bmi = weight / (heightInM * heightInM);
        _hasil = bmi;

        if (_gender == "Laki-laki") {
          if (bmi < 18.5) {
            _keterangan = "Anda kurus";
          } else if (bmi < 25) {
            _keterangan = "Berat badan ideal";
          } else if (bmi < 30) {
            _keterangan = "Anda sedikit gemuk";
          } else {
            _keterangan = "Anda obesitas";
          }
        } else {
          if (bmi < 18) {
            _keterangan = "Anda kurus";
          } else if (bmi < 24) {
            _keterangan = "Berat badan ideal";
          } else if (bmi < 29) {
            _keterangan = "Anda sedikit gemuk";
          } else {
            _keterangan = "Anda obesitas";
          }
        }
      } else {
        _hasil = null;
        _keterangan = "Masukkan data yang valid dan pilih gender";
      }
    });
  }

  void resetData() {
    setState(() {
      _berat.clear();
      _tinggi.clear();
      _hasil = null;
      _keterangan = null;
      _gender = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kalkulator BMI'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text(
              "Jenis Kelamin",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            RadioListTile(
              title: const Text("Laki-laki"),
              value: "Laki-laki",
              groupValue: _gender,
              onChanged: (value) {
                setState(() => _gender = value);
              },
            ),
            RadioListTile(
              title: const Text("Perempuan"),
              value: "Perempuan",
              groupValue: _gender,
              onChanged: (value) {
                setState(() => _gender = value);
              },
            ),
            const SizedBox(height: 10),

            TextField(
              controller: _berat,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.monitor_weight),
                labelText: 'Berat Badan (kg)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),

            TextField(
              controller: _tinggi,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.height),
                labelText: 'Tinggi Badan (cm)',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 25),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  onPressed: hitungBMI,
                  icon: const Icon(Icons.calculate),
                  label: const Text('Hitung'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    foregroundColor: Colors.white,
                  ),
                ),
                OutlinedButton.icon(
                  onPressed: resetData,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Reset'),
                ),
              ],
            ),

            const SizedBox(height: 30),

            if (_hasil != null)
              Card(
                color: Colors.teal.shade50,
                elevation: 3,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Text(
                        "Hasil BMI Anda:",
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        _hasil!.toStringAsFixed(1),
                        style: const TextStyle(
                            fontSize: 36,
                            fontWeight: FontWeight.bold,
                            color: Colors.teal),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        _keterangan ?? '',
                        style: const TextStyle(fontSize: 16),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        "Gender: ${_gender ?? '-'}",
                        style:
                            const TextStyle(fontSize: 14, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              )
            else
              Center(
                  child: Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Text(
                  _keterangan ?? "Masukkan data untuk menghitung BMI",
                  style: const TextStyle(color: Colors.grey),
                ),
              )),
          ],
        ),
      ),
    );
  }
}
