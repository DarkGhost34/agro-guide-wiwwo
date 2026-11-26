import 'package:flutter/material.dart';
import '../models/crop_model.dart';
import '../services/storage_service.dart';
import 'add_crop_screen.dart';
import 'auth_screen.dart';
import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {
  final String username;

  const HomeScreen({super.key, required this.username});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Crop> _crops = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final loadedCrops = await StorageService.loadUserCrops(widget.username);
    setState(() {
      _crops = loadedCrops;
      _isLoading = false;
    });
  }

  Future<void> _saveData() async {
    await StorageService.saveUserCrops(widget.username, _crops);
  }

  void _toggleFavorite(int index) {
    setState(() {
      _crops[index].isFavorite = !_crops[index].isFavorite;
    });
    _saveData();
  }

  Future<void> _navigateToAddScreen() async {
    final newCrop = await Navigator.push<Crop>(
      context,
      MaterialPageRoute(builder: (_) => const AddCropScreen()),
    );

    if (newCrop != null) {
      setState(() {
        _crops.add(newCrop);
      });
      _saveData();
    }
  }

  Future<void> _navigateToDetailScreen(int index) async {
    final bool? shouldDelete = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => DetailScreen(crop: _crops[index]),
      ),
    );

    if (shouldDelete == true) {
      setState(() {
        _crops.removeAt(index);
      });
      _saveData();
    }
  }

  Future<void> _logout() async {
    await StorageService.logout();
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const AuthScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final int favoriteCount = _crops.where((c) => c.isFavorite).length;

    return Scaffold(
      appBar: AppBar(
        title: Text('Agro Guide (${widget.username})'),
        backgroundColor: Colors.green[700],
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Выйти из аккаунта',
            onPressed: _logout,
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.all(12),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.green[50],
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.green.shade300),
                  ),
                  child: Text(
                    'Всего культур: ${_crops.length}  |  В избранном: $favoriteCount',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.green[900],
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                Expanded(
                  child: _crops.isEmpty
                      ? const Center(
                          child: Text('Список пуст. Добавьте культуру!'),
                        )
                      : ListView.builder(
                          itemCount: _crops.length,
                          itemBuilder: (context, index) {
                            final crop = _crops[index];
                            return Card(
                              margin: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              child: ListTile(
                                leading: CircleAvatar(
                                  backgroundColor: Colors.green[100],
                                  child: Icon(
                                    Icons.grass,
                                    color: Colors.green[800],
                                  ),
                                ),
                                title: Text(
                                  crop.name,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                subtitle: Text(
                                  'Посев: ${crop.plantingDate} • Влага: ${crop.humidityNorm}',
                                ),
                                trailing: IconButton(
                                  icon: Icon(
                                    crop.isFavorite
                                        ? Icons.star
                                        : Icons.star_border,
                                    color: crop.isFavorite
                                        ? Colors.amber
                                        : Colors.grey,
                                  ),
                                  onPressed: () => _toggleFavorite(index),
                                ),
                                onTap: () => _navigateToDetailScreen(index),
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.green[700],
        foregroundColor: Colors.white,
        onPressed: _navigateToAddScreen,
        child: const Icon(Icons.add),
      ),
    );
  }
}