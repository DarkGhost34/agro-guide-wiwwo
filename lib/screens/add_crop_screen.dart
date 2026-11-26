import 'package:flutter/material.dart';
import '../models/crop_model.dart';

class AddCropScreen extends StatefulWidget {
  const AddCropScreen({super.key});

  @override
  State<AddCropScreen> createState() => _AddCropScreenState();
}

class _AddCropScreenState extends State<AddCropScreen> {
  final _nameController = TextEditingController();
  final _dateController = TextEditingController();
  final _humidityController = TextEditingController();
  final _descController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _dateController.dispose();
    _humidityController.dispose();
    _descController.dispose();
    super.dispose();
  }

  void _saveCrop() {
    if (_nameController.text.trim().isEmpty ||
        _dateController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Заполните название и срок посева')),
      );
      return;
    }

    final newCrop = Crop(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: _nameController.text.trim(),
      plantingDate: _dateController.text.trim(),
      humidityNorm: _humidityController.text.trim().isEmpty
          ? 'Не указана'
          : _humidityController.text.trim(),
      description: _descController.text.trim().isEmpty
          ? 'Описание отсутствует.'
          : _descController.text.trim(),
    );

    Navigator.pop(context, newCrop);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Новая культура'),
        backgroundColor: Colors.green[700],
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Название культуры *',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _dateController,
              decoration: const InputDecoration(
                labelText: 'Срок посева (например: 10 мая – 20 мая) *',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _humidityController,
              decoration: const InputDecoration(
                labelText: 'Норма влажности (например: 65%)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _descController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Описание и рекомендации по уходу',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green[700],
                  foregroundColor: Colors.white,
                ),
                onPressed: _saveCrop,
                child: const Text('Сохранить'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}