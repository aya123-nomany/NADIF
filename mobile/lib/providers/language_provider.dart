import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LanguageProvider with ChangeNotifier {
  String _currentLanguage = 'fr';

  String get currentLanguage => _currentLanguage;

  LanguageProvider() {
    _loadLanguage();
  }

  void _loadLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    _currentLanguage = prefs.getString('language') ?? 'fr';
    notifyListeners();
  }

  void setLanguage(String lang) async {
    _currentLanguage = lang;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('language', lang);
    notifyListeners();
  }

  static const Map<String, Map<String, String>> _translations = {
    'fr': {
      'welcome': 'Bienvenue !',
      'login_desc': 'Connectez-vous pour rendre le Maroc plus propre.',
      'email': 'Email',
      'password': 'Mot de passe',
      'login_btn': 'SE CONNECTER',
      'my_reports': 'Mes Signalements',
      'settings': 'Paramètres',
      'home': 'Accueil',
      'map': 'Carte',
      'profile': 'Profil',
      'rewards': 'Boutique',
      'language': 'Langue',
      'report_title': 'SIGNALER',
      'photo_proof': 'Preuve Photo',
      'take_photo': 'Prendre une photo',
      'mandatory': 'Obligatoire pour validation',
      'issue_type': 'Type de problème',
      'location': 'Localisation',
      'address_hint': 'Adresse ou point de repère...',
      'my_location': 'Ma localisation',
      'description': 'Description (Optionnel)',
      'desc_hint': "Ex: Près de l'entrée du parking...",
      'send_report': 'SIGNALER LE PROBLÈME',
      'status_waiting': 'En attente',
      'status_valid': 'Validé',
      'status_done': 'Traité',
      'points_balance': 'VOTRE SOLDE',
      'ranking': 'Classement Local',
      'badges': 'MES BADGES',
      'logout': 'Déconnexion',
      'confirm_logout': 'Êtes-vous sûr de vouloir vous déconnecter ?',
      'cancel': 'Annuler',
    },
    'en': {
      'welcome': 'Welcome!',
      'login_desc': 'Login to make Morocco cleaner.',
      'email': 'Email',
      'password': 'Password',
      'login_btn': 'LOGIN',
      'my_reports': 'My Reports',
      'settings': 'Settings',
      'home': 'Home',
      'map': 'Map',
      'profile': 'Profile',
      'rewards': 'Store',
      'language': 'Language',
      'report_title': 'REPORT',
      'photo_proof': 'Photo Proof',
      'take_photo': 'Take a photo',
      'mandatory': 'Mandatory for validation',
      'issue_type': 'Issue type',
      'location': 'Location',
      'address_hint': 'Address or landmark...',
      'my_location': 'My location',
      'description': 'Description (Optional)',
      'desc_hint': 'Ex: Near the parking entrance...',
      'send_report': 'REPORT ISSUE',
      'status_waiting': 'Pending',
      'status_valid': 'Validated',
      'status_done': 'Treated',
      'points_balance': 'YOUR BALANCE',
      'ranking': 'Local Ranking',
      'badges': 'MY BADGES',
      'logout': 'Logout',
      'confirm_logout': 'Are you sure you want to logout?',
      'cancel': 'Cancel',
    },
    'ar': {
      'welcome': 'مرحباً بك!',
      'login_desc': 'سجل دخولك لجعل المغرب أكثر نظافة.',
      'email': 'البريد الإلكتروني',
      'password': 'كلمة السر',
      'login_btn': 'تسجيل الدخول',
      'my_reports': 'بلاغاتي',
      'settings': 'الإعدادات',
      'home': 'الرئيسية',
      'map': 'الخريطة',
      'profile': 'الملف الشخصي',
      'rewards': 'المتجر',
      'language': 'اللغة',
      'report_title': 'تبليغ',
      'photo_proof': 'صورة الإثبات',
      'take_photo': 'التقاط صورة',
      'mandatory': 'إلزامي للتحقق',
      'issue_type': 'نوع المشكل',
      'location': 'الموقع',
      'address_hint': 'العنوان أو علامة مميزة...',
      'my_location': 'موقعي الحالي',
      'description': 'وصف (اختياري)',
      'desc_hint': 'مثال: بجانب مدخل المرآب...',
      'send_report': 'إرسال التقرير',
      'status_waiting': 'في الانتظار',
      'status_valid': 'تم التحقق',
      'status_done': 'تمت المعالجة',
      'points_balance': 'رصيدك',
      'ranking': 'الترتيب المحلي',
      'badges': 'أوسمتي',
      'logout': 'تسجيل الخروج',
      'confirm_logout': 'هل أنت متأكد من رغبتك في تسجيل الخروج؟',
      'cancel': 'إلغاء',
    },
  };

  String translate(String key) {
    return _translations[_currentLanguage]?[key] ?? key;
  }
  
  bool get isRTL => _currentLanguage == 'ar';
}
