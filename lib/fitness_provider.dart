import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'models.dart';

class FitnessProvider extends ChangeNotifier {
  int _dailyCalories = 0;
  int _weeklyCalories = 0;
  int _totalWorkouts = 0;
  bool _isDarkMode = false;
  String _userName = 'Foydalanuvchi';
  String _userEmail = '';
  bool _isLoading = false;
  String? _error;
  Set<String> _favoriteWorkoutIds = {};
  Set<String> _unlockedAchievements = {};
  Map<String, dynamic> _userStats = {};
  int _dailyCalorieGoal = 500;
  List<Map<String, dynamic>> _workoutHistory = [];

  int get dailyCalories => _dailyCalories;
  int get weeklyCalories => _weeklyCalories;
  int get totalWorkouts => _totalWorkouts;
  bool get isDarkMode => _isDarkMode;
  String get userName => _userName;
  String get userEmail => _userEmail;
  bool get isLoading => _isLoading;
  String? get error => _error;
  Set<String> get favoriteWorkoutIds => _favoriteWorkoutIds;
  Set<String> get unlockedAchievements => _unlockedAchievements;
  int get dailyCalorieGoal => _dailyCalorieGoal;

  FitnessProvider() {
    _loadData();
  }

  Future<void> _loadData() async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final prefs = await SharedPreferences.getInstance();
      _dailyCalories = prefs.getInt('dailyCalories') ?? 0;
      _weeklyCalories = prefs.getInt('weeklyCalories') ?? 0;
      _totalWorkouts = prefs.getInt('totalWorkouts') ?? 0;
      _isDarkMode = prefs.getBool('isDarkMode') ?? false;
      _userName = prefs.getString('userName') ?? 'Foydalanuvchi';
      _userEmail = prefs.getString('userEmail') ?? '';
      _dailyCalorieGoal = prefs.getInt('dailyCalorieGoal') ?? 500;
      
      // Load favorites
      final favorites = prefs.getStringList('favoriteWorkouts') ?? [];
      _favoriteWorkoutIds = favorites.toSet();
      
      // Load achievements
      final achievements = prefs.getStringList('unlockedAchievements') ?? [];
      _unlockedAchievements = achievements.toSet();
      
      // Load user stats
      final statsJson = prefs.getString('userStats') ?? '{}';
      _userStats = jsonDecode(statsJson) as Map<String, dynamic>;
      
      // Load workout history
      final historyJson = prefs.getString('workoutHistory') ?? '[]';
      final historyList = jsonDecode(historyJson) as List;
      _workoutHistory = historyList.map((item) {
        final map = Map<String, dynamic>.from(item as Map);
        if (map.containsKey('date')) {
          map['date'] = DateTime.parse(map['date'] as String);
        }
        return map;
      }).toList();
    } catch (e) {
      _error = 'Ma\'lumotlarni yuklashda xatolik: ${e.toString()}';
      debugPrint(_error);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> completeWorkout(Workout workout) async {
    try {
      _dailyCalories += workout.calories;
      _weeklyCalories += workout.calories;
      _totalWorkouts += 1;

      // Update stats
      _userStats['totalCaloriesBurned'] = (_userStats['totalCaloriesBurned'] ?? 0) + workout.calories;
      _userStats['totalWorkoutTime'] = (_userStats['totalWorkoutTime'] ?? 0) + workout.duration;
      _userStats['lastWorkoutDate'] = DateTime.now().toIso8601String();
      _userStats['workoutStreak'] = (_userStats['workoutStreak'] ?? 0) + 1;

      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt('dailyCalories', _dailyCalories);
      await prefs.setInt('weeklyCalories', _weeklyCalories);
      await prefs.setInt('totalWorkouts', _totalWorkouts);
      await prefs.setInt('dailyCalorieGoal', _dailyCalorieGoal);
      await prefs.setStringList('favoriteWorkouts', _favoriteWorkoutIds.toList());
      await prefs.setStringList('unlockedAchievements', _unlockedAchievements.toList());
      await prefs.setString('userStats', jsonEncode(_userStats));
      await prefs.setString('workoutHistory', jsonEncode(_workoutHistory.map((item) {
        final map = Map<String, dynamic>.from(item);
        if (map.containsKey('date')) {
          map['date'] = (map['date'] as DateTime).toIso8601String();
        }
        return map;
      }).toList()));

      notifyListeners();
      return true;
    } catch (e) {
      _error = 'Mashg\'ulotni saqlashda xatolik: ${e.toString()}';
      debugPrint(_error);
      notifyListeners();
      return false;
    }
  }

  Future<bool> resetData() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.clear();
      _dailyCalories = 0;
      _weeklyCalories = 0;
      _totalWorkouts = 0;
      _favoriteWorkoutIds = {};
      _unlockedAchievements = {};
      _userStats = {};
      _error = null;
      notifyListeners();
      return true;
    } catch (e) {
      _error = 'Ma\'lumotlarni tozalashda xatolik: ${e.toString()}';
      debugPrint(_error);
      notifyListeners();
      return false;
    }
  }

  Future<bool> toggleDarkMode() async {
    try {
      _isDarkMode = !_isDarkMode;
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('isDarkMode', _isDarkMode);
      notifyListeners();
      return true;
    } catch (e) {
      _error = 'Tungi rejimni o\'zgartirishda xatolik: ${e.toString()}';
      debugPrint(_error);
      notifyListeners();
      return false;
    }
  }

  Future<bool> setDarkMode(bool value) async {
    try {
      _isDarkMode = value;
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('isDarkMode', _isDarkMode);
      notifyListeners();
      return true;
    } catch (e) {
      _error = 'Tungi rejimni o\'zgartirishda xatolik: ${e.toString()}';
      debugPrint(_error);
      notifyListeners();
      return false;
    }
  }

  Future<bool> updateProfile({required String name, required String email}) async {
    try {
      _userName = name;
      _userEmail = email;
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('userName', _userName);
      await prefs.setString('userEmail', _userEmail);
      notifyListeners();
      return true;
    } catch (e) {
      _error = 'Profilni yangilashda xatolik: ${e.toString()}';
      debugPrint(_error);
      notifyListeners();
      return false;
    }
  }

  Future<bool> resetDailyCalories() async {
    try {
      _dailyCalories = 0;
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt('dailyCalories', _dailyCalories);
      notifyListeners();
      return true;
    } catch (e) {
      _error = 'Kaloriyalarni tozalashda xatolik: ${e.toString()}';
      debugPrint(_error);
      notifyListeners();
      return false;
    }
  }

  // Favorite workouts
  Future<bool> toggleFavorite(String workoutId) async {
    try {
      if (_favoriteWorkoutIds.contains(workoutId)) {
        _favoriteWorkoutIds.remove(workoutId);
      } else {
        _favoriteWorkoutIds.add(workoutId);
      }
      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList('favoriteWorkouts', _favoriteWorkoutIds.toList());
      notifyListeners();
      return true;
    } catch (e) {
      _error = 'Sevimlilarni boshqarishda xatolik: ${e.toString()}';
      debugPrint(_error);
      notifyListeners();
      return false;
    }
  }

  bool isFavorite(String workoutId) {
    return _favoriteWorkoutIds.contains(workoutId);
  }

  // Kunlik statistikani qayta yuklash
  Future<void> refreshDailyStats() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final lastResetDate = prefs.getString('lastResetDate');
      final today = DateTime.now().toIso8601String().split('T')[0];

      if (lastResetDate != today) {
        _dailyCalories = 0;
        await prefs.setInt('dailyCalories', 0);
        await prefs.setString('lastResetDate', today);
        notifyListeners();
      }
    } catch (e) {
      debugPrint('Kunlik statistikani yangilashda xatolik: $e');
    }
  }

  // Set daily calorie goal
  Future<bool> setDailyCalorieGoal(int goal) async {
    try {
      _dailyCalorieGoal = goal;
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt('dailyCalorieGoal', _dailyCalorieGoal);
      notifyListeners();
      return true;
    } catch (e) {
      _error = 'Maqsadni o\'rnatishda xatolik: ${e.toString()}';
      debugPrint(_error);
      notifyListeners();
      return false;
    }
  }

  // Check and unlock achievements
  Future<List<String>> checkAchievements() async {
    final newAchievements = <String>[];
    
    // First workout
    if (_totalWorkouts >= 1 && !_unlockedAchievements.contains('first_workout')) {
      _unlockedAchievements.add('first_workout');
      newAchievements.add('Birinchi mashg\'ulot! 🎉');
    }
    
    // 100 kcal burned
    if (_weeklyCalories >= 100 && !_unlockedAchievements.contains('100_kcal')) {
      _unlockedAchievements.add('100_kcal');
      newAchievements.add('100 kcal yoqotildi! 🔥');
    }
    
    // 500 kcal burned
    if (_weeklyCalories >= 500 && !_unlockedAchievements.contains('500_kcal')) {
      _unlockedAchievements.add('500_kcal');
      newAchievements.add('500 kcal yoqotildi! 💪');
    }
    
    // 10 workouts completed
    if (_totalWorkouts >= 10 && !_unlockedAchievements.contains('10_workouts')) {
      _unlockedAchievements.add('10_workouts');
      newAchievements.add('10 ta mashg\'ulot! 🏆');
    }
    
    // Save achievements
    if (newAchievements.isNotEmpty) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList('unlockedAchievements', _unlockedAchievements.toList());
      notifyListeners();
    }
    
    return newAchievements;
  }

  // Get achievement status
  List<Map<String, dynamic>> getAllAchievements() {
    return [
      {
        'id': 'first_workout',
        'title': 'Birinchi mashg\'ulot',
        'description': 'Birinchi mashg\'ulotni yakunlang',
        'iconData': Icons.emoji_events,
        'color': Colors.amber,
        'unlocked': _unlockedAchievements.contains('first_workout'),
      },
      {
        'id': '100_kcal',
        'title': '100 kcal',
        'description': '100 kcal yoqoting',
        'iconData': Icons.local_fire_department,
        'color': Colors.orange,
        'unlocked': _unlockedAchievements.contains('100_kcal'),
      },
      {
        'id': '500_kcal',
        'title': '500 kcal',
        'description': '500 kcal yoqoting',
        'iconData': Icons.whatshot,
        'color': Colors.red,
        'unlocked': _unlockedAchievements.contains('500_kcal'),
      },
      {
        'id': '10_workouts',
        'title': '10 mashg\'ulot',
        'description': '10 ta mashg\'ulotni yakunlang',
        'iconData': Icons.fitness_center,
        'color': Colors.purple,
        'unlocked': _unlockedAchievements.contains('10_workouts'),
      },
      {
        'id': '7_day_streak',
        'title': '7 kun qatoridan',
        'description': '7 kun qatoridan mashq qiling',
        'iconData': Icons.stars,
        'color': Colors.blue,
        'unlocked': _unlockedAchievements.contains('7_day_streak'),
      },
      {
        'id': 'early_bird',
        'title': 'Ertalabki qush',
        'description': '6:00 dan oldin mashq qiling',
        'iconData': Icons.wb_sunny,
        'color': Colors.teal,
        'unlocked': _unlockedAchievements.contains('early_bird'),
      },
    ];
  }

  // Get user statistics
  Map<String, dynamic> getUserStats() {
    return {
      'totalCaloriesBurned': _userStats['totalCaloriesBurned'] ?? 0,
      'totalWorkoutTime': _userStats['totalWorkoutTime'] ?? 0,
      'lastWorkoutDate': _userStats['lastWorkoutDate'] ?? '',
      'workoutStreak': _userStats['workoutStreak'] ?? 0,
      'favoriteWorkouts': _favoriteWorkoutIds.length,
    };
  }

  // Get weekly progress data for charts
  List<Map<String, dynamic>> getWeeklyProgress() {
    final now = DateTime.now();
    final weekStart = now.subtract(Duration(days: now.weekday - 1));
    
    return List.generate(7, (index) {
      final date = weekStart.add(Duration(days: index));
      final isToday = date.day == now.day && date.month == now.month;
      final isFuture = date.isAfter(now);
      
      // Mock data - in real app, you would store daily data
      final progress = isFuture ? 0 : (index * 15 + 20).toDouble();

      return {
        'day': ['D', 'S', 'Ch', 'P', 'J', 'Sh', 'Y'][index],
        'fullDay': ['Dushanba', 'Seshanba', 'Chorshanba', 'Payshanba', 'Juma', 'Shanba', 'Yakshanba'][index],
        'progress': progress,
        'isToday': isToday,
        'isFuture': isFuture,
        'date': date,
      };
    });
  }

  // Workout History functions
  Future<void> addToWorkoutHistory({
    required String workoutId,
    required int calories,
    required int duration,
    required int mood,
    required String intensity,
  }) async {
    final historyEntry = {
      'workoutId': workoutId,
      'calories': calories,
      'duration': duration,
      'mood': mood,
      'intensity': intensity,
      'date': DateTime.now(),
      'completed': true,
    };
    
    _workoutHistory.add(historyEntry);
    
    // Update stats
    _userStats['totalCaloriesBurned'] = (_userStats['totalCaloriesBurned'] ?? 0) + calories;
    _userStats['totalWorkoutTime'] = (_userStats['totalWorkoutTime'] ?? 0) + duration;
    _userStats['lastWorkoutDate'] = DateTime.now().toIso8601String();
    _userStats['workoutStreak'] = (_userStats['workoutStreak'] ?? 0) + 1;
    
    notifyListeners();
  }

  List<Map<String, dynamic>> getWorkoutHistory(String workoutId) {
    return _workoutHistory
        .where((item) => item['workoutId'] == workoutId)
        .toList()
      ..sort((a, b) => (b['date'] as DateTime).compareTo(a['date'] as DateTime));
  }

  List<Map<String, dynamic>> getAllWorkoutHistory() {
    return _workoutHistory
      ..sort((a, b) => (b['date'] as DateTime).compareTo(a['date'] as DateTime));
  }

  Map<String, dynamic> getWorkoutStats() {
    final totalWorkouts = _workoutHistory.length;
    final totalCalories = _workoutHistory.fold<int>(
      0,
      (sum, item) => sum + (item['calories'] as int),
    );
    final totalTime = _workoutHistory.fold<int>(
      0,
      (sum, item) => sum + (item['duration'] as int),
    );
    final avgMood = _workoutHistory.isNotEmpty
        ? _workoutHistory.fold<int>(
            0,
            (sum, item) => sum + (item['mood'] as int),
          ) /
            _workoutHistory.length
        : 0.0;

    return {
      'totalWorkouts': totalWorkouts,
      'totalCalories': totalCalories,
      'totalTime': totalTime,
      'avgMood': avgMood,
      'lastWorkout': _workoutHistory.isNotEmpty
          ? _workoutHistory.first['date']
          : null,
    };
  }
}
