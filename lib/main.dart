import 'package:flutter/material.dart';

void main() {
  runApp(const CityFixApp());
}

class CityFixApp extends StatelessWidget {
  const CityFixApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CityFix PT',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const ReportScreen(),
    );
  }
}

class ReportScreen extends StatefulWidget {
  const ReportScreen({super.key});

  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {
  String _coordinates = "A aguardar GPS...";
  bool _isSubmitted = false;

  // Simula a ação de tirar foto e captar GPS (Mocking para o TPC#3)
  void _takePhotoAndGetLocation() {
    setState(() {
      _coordinates = "41.1495, -8.6083"; // Coordenadas simuladas do Porto
    });
  }

  void _submitReport() {
    setState(() {
      _isSubmitted = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('CityFix - Novo Reporte')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (_isSubmitted)
              Container(
                padding: EdgeInsets.all(10),
                color: Colors.green,
                child: Text('Ocorrência Submetida com Sucesso!', 
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            const SizedBox(height: 20),
            ElevatedButton(
              key: const Key('take_photo_button'),
              onPressed: _takePhotoAndGetLocation,
              child: const Text('Tirar Fotografia (Simulação)'),
            ),
            const SizedBox(height: 20),
            Text('Coordenadas: $_coordinates', style: const TextStyle(fontSize: 16)),
            const Spacer(),
            ElevatedButton(
              onPressed: _coordinates != "A aguardar GPS..." ? _submitReport : null,
              style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
              child: const Text('SUBMETER OCORRÊNCIA', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}