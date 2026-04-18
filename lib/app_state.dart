import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';
import 'dart:convert';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    prefs = await SharedPreferences.getInstance();
    _safeInit(() {
      if (prefs.containsKey('ff_category')) {
        try {
          _category = jsonDecode(prefs.getString('ff_category') ?? '');
        } catch (e) {
          print("Can't decode persisted json. Error: $e.");
        }
      }
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  dynamic _city = jsonDecode(
      '{\"city\":[\"الرياض\",\"جدة\",\"مكة المكرمة\",\"المدينة المنورة\",\"الدمام\",\"الخبر\",\"الظهران\",\"الجبيل\",\"الأحساء\",\"الهفوف\",\"القطيف\",\"حفر الباطن\",\"الخفجي\",\"بقيق\",\"رأس تنورة\",\"الطائف\",\"القنفذة\",\"الليث\",\"الباحة\",\"بلجرشي\",\"المخواة\",\"المجاردة\",\"أبها\",\"خميس مشيط\",\"جازان\",\"نجران\",\"صبيا\",\"أبو عريش\",\"صامطة\",\"بيشة\",\"محايل عسير\",\"النماص\",\"شرورة\",\"بريدة\",\"عنيزة\",\"الرس\",\"حائل\",\"البكيرية\",\"تبوك\",\"ينبع\",\"عرعر\",\"سكاكا\",\"دومة الجندل\",\"رفحاء\",\"طريف\",\"القريات\",\"أملج\",\"الوجه\",\"ضباء\",\"العلا\"]}');
  dynamic get city => _city;
  set city(dynamic value) {
    _city = value;
  }

  dynamic _category = jsonDecode(
      '{\"category\":[\"🏛️ المتاحف\",\"🗣️ اللغة والترجمة\",\"🎬 الأفلام\",\"🎵 الموسيقى\",\"✒️ الأدب\",\"🎨 الفنون البصرية\",\"🏺 التراث\",\"📚 المكتبات\",\"🌴 التراث الطبيعي\",\"🧵 الأزياء\",\"🎭 المسرح والفنون الأدائية\",\"🎉 المهرجانات والفعاليات الثقافية\",\"📖 الكتب والنشر\",\"📐 فنون العمارة والتصميم\",\"🏰 المواقع الثقافية والأثرية\",\"☕ فنون الطهي\"]}');
  dynamic get category => _category;
  set category(dynamic value) {
    _category = value;
    prefs.setString('ff_category', jsonEncode(value));
  }

  String _filterCity = '';
  String get filterCity => _filterCity;
  set filterCity(String value) {
    _filterCity = value;
  }

  List<String> _filterCategories = [];
  List<String> get filterCategories => _filterCategories;
  set filterCategories(List<String> value) {
    _filterCategories = value;
  }

  void addToFilterCategories(String value) {
    filterCategories.add(value);
  }

  void removeFromFilterCategories(String value) {
    filterCategories.remove(value);
  }

  void removeAtIndexFromFilterCategories(int index) {
    filterCategories.removeAt(index);
  }

  void updateFilterCategoriesAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    filterCategories[index] = updateFn(_filterCategories[index]);
  }

  void insertAtIndexInFilterCategories(int index, String value) {
    filterCategories.insert(index, value);
  }

  String _filterGender = '';
  String get filterGender => _filterGender;
  set filterGender(String value) {
    _filterGender = value;
  }

  double _filterDuration = 1000.0;
  double get filterDuration => _filterDuration;
  set filterDuration(double value) {
    _filterDuration = value;
  }

  double _filterPrice = 5000.0;
  double get filterPrice => _filterPrice;
  set filterPrice(double value) {
    _filterPrice = value;
  }

  List<String> _recommendedWorkshops = ['rP6zCvV8GFJm72kYGSou'];
  List<String> get recommendedWorkshops => _recommendedWorkshops;
  set recommendedWorkshops(List<String> value) {
    _recommendedWorkshops = value;
  }

  void addToRecommendedWorkshops(String value) {
    recommendedWorkshops.add(value);
  }

  void removeFromRecommendedWorkshops(String value) {
    recommendedWorkshops.remove(value);
  }

  void removeAtIndexFromRecommendedWorkshops(int index) {
    recommendedWorkshops.removeAt(index);
  }

  void updateRecommendedWorkshopsAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    recommendedWorkshops[index] = updateFn(_recommendedWorkshops[index]);
  }

  void insertAtIndexInRecommendedWorkshops(int index, String value) {
    recommendedWorkshops.insert(index, value);
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}
