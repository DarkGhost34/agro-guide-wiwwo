import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/crop_model.dart';

class StorageService {
  static const String _usersKey = 'registered_users';
  static const String _currentUserKey = 'current_user';

  static Future<List<String>> getSavedUsernames() async {
    final prefs = await SharedPreferences.getInstance();
    final String? usersJson = prefs.getString(_usersKey);
    if (usersJson == null) return [];

    final Map<String, dynamic> users =
        jsonDecode(usersJson) as Map<String, dynamic>;
    return users.keys.toList();
  }

  static Future<bool> registerUser(String username, String password) async {
    final prefs = await SharedPreferences.getInstance();
    final String? usersJson = prefs.getString(_usersKey);
    Map<String, dynamic> users =
        usersJson != null ? jsonDecode(usersJson) as Map<String, dynamic> : {};

    if (users.containsKey(username)) {
      return false;
    }

    users[username] = password;
    await prefs.setString(_usersKey, jsonEncode(users));
    await prefs.setString(_currentUserKey, username);

    await saveUserCrops(username, _getDefaultCrops());
    return true;
  }

  static Future<bool> loginUser(String username, String password) async {
    final prefs = await SharedPreferences.getInstance();
    final String? usersJson = prefs.getString(_usersKey);
    if (usersJson == null) return false;

    final Map<String, dynamic> users =
        jsonDecode(usersJson) as Map<String, dynamic>;
    if (users[username] == password) {
      await prefs.setString(_currentUserKey, username);
      return true;
    }
    return false;
  }

  static Future<String?> getCurrentUser() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_currentUserKey);
  }

  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_currentUserKey);
  }

  static Future<void> saveUserCrops(String username, List<Crop> crops) async {
    final prefs = await SharedPreferences.getInstance();
    final String encoded = jsonEncode(crops.map((e) => e.toJson()).toList());
    await prefs.setString('crops_$username', encoded);
  }

  static Future<List<Crop>> loadUserCrops(String username) async {
    final prefs = await SharedPreferences.getInstance();
    final String? cropsJson = prefs.getString('crops_$username');
    if (cropsJson == null) return [];

    final List<dynamic> decoded = jsonDecode(cropsJson) as List<dynamic>;
    return decoded
        .map((item) => Crop.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  static List<Crop> _getDefaultCrops() {
    return [
      Crop(
        id: '1',
        name: 'Пшеница яровая',
        plantingDate: '15 мая – 25 мая',
        humidityNorm: '60–70%',
        description:
            'Основная зерновая культура. Требует хорошо прогретой почвы и умеренного увлажнения в фазе кущения.',
        isFavorite: true,
      ),
      Crop(
        id: '2',
        name: 'Подсолнечник',
        plantingDate: '1 мая – 15 мая',
        humidityNorm: '50–60%',
        description:
            'Масличная культура, устойчивая к засухе благодаря глубокой корневой системе.',
        isFavorite: false,
      ),
      Crop(
        id: '3',
        name: 'Картофель',
        plantingDate: '10 мая – 20 мая',
        humidityNorm: '75–80%',
        description:
            'Требует рыхлой почвы и регулярного полива в период клубнеобразования.',
        isFavorite: true,
      ),
      Crop(
        id: '4',
        name: 'Ячмень',
        plantingDate: '5 мая – 18 мая',
        humidityNorm: '55–65%',
        description:
            'Скороспелая зерновая культура, нетребовательная к плодородию почв.',
        isFavorite: false,
      ),
      Crop(
        id: '5',
        name: 'Кукуруза на силос',
        plantingDate: '10 мая – 25 мая',
        humidityNorm: '70–75%',
        description:
            'Теплолюбивая культура, чувствительная к весенним заморозкам.',
        isFavorite: false,
      ),
    ];
  }
}