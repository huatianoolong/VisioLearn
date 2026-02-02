import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'language_provider.dart';

class AppLocalizations {
  final String languageCode;

  AppLocalizations(this.languageCode);

  // Method to get localized text
  String get(String key) {
    return _localizedValues[languageCode]?[key] ?? key;
  }

  // All your app strings organized by key
  static const Map<String, Map<String, String>> _localizedValues = {
    'en': {
      // Login Screen
      'app_name': 'VisioLearn',
      'app_tagline': 'Camera, Learn and Discover Malaysia!',
      'enter_name_label': 'ENTER YOUR NAME',
      'name_hint': 'Exp: Ali',
      'start_button': 'START LEARNING',
      
      //HomePage
      'homepage_title': 'VisioLearn',
      'overview_title': 'Progress Overview',
      'week_counter' : 'WEEK',
      'discovered' : 'DISCOVERED',
      'pending' : 'PENDING',
      'map_progress' : 'KNOWLEDGE MAP MASTERY',
      'mission' : 'MISSION',
      'missioncard_content' : 'Take a picture of a real-world object to unlock its secrets and grow your knowledge!',
      'found_counter' : 'RELATED',
      'explore' : 'Explore',
      'cameraButton' : 'START EXPLORATION',
      'recent_activity': 'Recent Activity',
      'learning_stats': 'Learning Statistics',
      'total_scans': 'Total Scans',
      'items_learned': 'Items Learned',
      'streak_days': 'Day Streak',
      'dashboard_title': 'Dashboard',
      'home_title': 'Home',
      'my_progress': 'My Progress',

      //Subjects
      'science_subject' :'Science',
      'maths_subject' :'Maths',
      'culture_subject' :'Culture',
      'history_subject' :'History',
      
      // Camera
      'camera_title': 'Camera',
      'point_camera': 'Point at object',
      'take_photo': 'Take Photo',
      'capture': 'Capture',
      'retake': 'Retake',
      'analyzing': 'Analyzing...',
      'scan_object': 'Scan Object',

      //Loading
      'loading_content_analysing' : 'Analyzing Objects...',
      'loading_content_consult' : 'Consulting Cikgu Visi',
      
      //History View
      'history_title' : 'My Scrapbook',
      'learned' : 'LEARNED' ,
      'new' : 'NEW',
      'last_viewed' : 'Last viewed',
      'detected' : 'Detected',
      'empty_dialogue' : 'NO ITEM',

      // Results
      'results_title': 'Results',
      'discover_more' : 'DISCOVER MORE',
      'wisdombox_title' : 'Cikgu\'s Wisdom',
      'reaction' : 'Great',
      'sentence_title' : 'EXAMPLE SENTENCES',
      'brain_power_ups' : 'BRAIN POWER UPS', 
      'tap_instruction' : 'TAP TO SEE ANSWER',
      'quiz_button' : 'LET\'S QUIZ!',
      'object_detected': 'Object Detected',
      'description': 'Description',
      'translation': 'Translation',
      'learn_more': 'Learn More',
      'details': 'Details',
      'information': 'Information',
      'fun_fact': 'Fun Fact',
      'did_you_know': 'Did You Know?',
      
      //quiz page
      'quiz_title' : 'Quiz Time!',
      'knowledge_check' : 'KNOWLEDGE CHECK',
      'quiz_slogan' : 'Prove what you learned!',
      'correct' : 'Correct!',
      'incorrect' : 'Try again next time!',
      'returnHome_button' : 'Return to Home', 

      // Profile
      'profile_title': 'My Profile',
      'status' : 'ACTIVE STUDENT',
      'rank' : 'RANK',
      'level_1' : 'CHEIF EXPLORER',
      'level_2' : 'CHEIF PIONEER',
      'discoveries' : 'DISCOVERIES',
      'quote_content' : 'Every object around you is a lesson waiting to be discovered. Keep exploring with Cikgu Visi!',
      'account_settings' : 'ACCOUNT SETTINGS',
      'parental_controls' : 'Parental Controls',
      'parental_controls_subtitle' : 'Manage safety settings',
      'log_out' : 'Log Out',
      'log_out_subtitle' : 'Logout and switch profile',
      'my_profile': 'My Profile',
      'settings': 'Settings',
      'language': 'Language',
      'notifications': 'Notifications',
      'about': 'About',
      'logout': 'Logout',
      'account': 'Account',
      'preferences': 'Preferences',
      
      // Language Settings
      'language_settings': 'LANGUAGE SETTINGS',
      'english': 'English',
      'malay': 'Bahasa Melayu',
      'switch_to_malay': 'Malay Mode',
      'switch_to_english': 'English Mode',
      'app_language': 'App Language',
      'display_language': 'Display Language',
      'translation_language': 'Translation Language',

      // Categories
      'landmarks': 'Landmarks',
      'food': 'Food',
      'culture': 'Culture',
      'nature': 'Nature',
      'animals': 'Animals',
      'plants': 'Plants',
      'buildings': 'Buildings',
      'monuments': 'Monuments',
      'all_categories': 'All Categories',
      'explore_category': 'Explore Category',
      
      // Navigation
      'home': 'Home',
      'camera': 'Camera',
      'history': 'History',
      'profile': 'Profile',
      
      // Common Actions
      'yes': 'Yes',
      'no': 'No',
      'ok': 'OK',
      'okay': 'Okay',
      'cancel': 'Cancel',
      'save': 'Save',
      'delete': 'Delete',
      'edit': 'Edit',
      'close': 'Close',
      'back': 'Back',
      'next': 'Next',
      'continue': 'Continue',
      'submit': 'Submit',
      'done': 'Done',
      'confirm': 'Confirm',
      'apply': 'Apply',
      
      // Status Messages
      'loading': 'Loading...',
      'processing': 'Processing...',
      'please_wait': 'Please wait...',
      'error': 'Error',
      'success': 'Success',
      'failed': 'Failed',
      'completed': 'Completed',
      
      // Greetings
      'welcome': 'Welcome',
      'hello': 'Hello',
      'good_morning': 'Good Morning',
      'good_afternoon': 'Good Afternoon',
      'good_evening': 'Good Evening',
      'welcome_back': 'Welcome Back',
      
      // Error Messages
      'goBack' : 'Go Back',
      'no_data': 'No data available',
      'try_again': 'Try again',
      'something_wrong': 'Something went wrong',
      'internet_error': 'No internet connection',
      'camera_error': 'Camera error',
      'permission_denied': 'Permission denied',
      'not_found': 'Not found',
      
      // Success Messages
      'saved_successfully': 'Saved successfully',
      'updated_successfully': 'Updated successfully',
      'deleted_successfully': 'Deleted successfully',
      
      // Learning
      'start_learning': 'Start Learning',
      'continue_learning': 'Continue Learning',
      'learn': 'Learn',
      'discover': 'Discover',
      'scan': 'Scan',
      'view_all': 'View All',
      'see_more': 'See More',
      'show_less': 'Show Less',
      
      // Time
      'today': 'Today',
      'yesterday': 'Yesterday',
      'this_week': 'This Week',
      'this_month': 'This Month',
      'all_time': 'All Time',
      
      // Miscellaneous
      'search': 'Search',
      'filter': 'Filter',
      'sort': 'Sort',
      'share': 'Share',
      'favorite': 'Favorite',
      'favorites': 'Favorites',
      'bookmark': 'Bookmark',
      'bookmarks': 'Bookmarks',
      'rating': 'Rating',
      'review': 'Review',
      'comment': 'Comment',
      'like': 'Like',
      'dislike': 'Dislike',
      'report': 'Report',
      'help': 'Help',
      'support': 'Support',
      'feedback': 'Feedback',
      'version': 'Version',
      'update': 'Update',
      'popular': 'Popular',
      'trending': 'Trending',
      'recommended': 'Recommended',
      'featured': 'Featured',
      'recent': 'Recent',
      'items': 'items',
    },

    'ms': {
      // Login Screen
      'app_name': 'VisioLearn',
      'app_tagline': 'Kamera, Belajar dan Terokai Malaysia!',
      'enter_name_label': 'MASUKKAN NAMA ANDA',
      'name_hint': 'Contoh: Ali',
      'start_button': 'MULA BELAJAR',
      
      // Homepage
      'homepage_title': 'VisioLearn',
      'overview_title': 'Ringkasan Kemajuan',
      'week_counter' : 'MINGGU',
      'discovered' : 'DIPELAJARI',
      'pending' : 'BELUM DITEMUI',
      'map_progress' : 'PENGUASAAN PETA ILMU',
      'missioncard_content' : 'Ambil gambar objek untuk mengetahui rahsianya!',
      'found_counter' : 'BERKAITAN',
      'mission' : 'MISI',
      'explore' : 'Penerokaan',
      'cameraButton' : 'MULA PENEROKAAN',
      'my_progress': 'Kemajuan Saya',
      'recent_activity': 'Aktiviti Terkini',
      'learning_stats': 'Statistik Pembelajaran',
      'total_scans': 'Jumlah Imbasan',
      'items_learned': 'Item Dipelajari',
      'streak_days': 'Hari Berturut-turut',
      'dashboard_title': 'Papan Pemuka',
      'home_title': 'Laman Utama',
      
      //Subjects
      'science_subject' :'Sains',
      'maths_subject' :'Matematik',
      'culture_subject' :'Kebudayaan',
      'history_subject' :'Sejarah',

      // Camera
      'camera_title': 'Kamera',
      'point_camera': 'Hala kamera ke \nmana-mana objek',
      'take_photo': 'Ambil Gambar',
      'capture': 'Tangkap',
      'retake': 'Ambil Semula',
      'analyzing': 'Menganalisis...',
      'scan_object': 'Imbas Objek',

      //Loading
      'loading_content_analysing' : 'Menganalisis Objek...',
      'loading_content_consult' : 'Sedang Merujuk kepada Cikgu Visi',
      
      //History View
      'history_title' : 'Buku Skrap Aku',
      'learned' : 'MEMPELAJARI' ,
      'new' : 'BAHARU',
      'last_viewed' : 'Terakhir dilihat',
      'detected' : 'Dikesan',
      'empty_dialogue' : 'TIADA ITEM',

      // Results
      'results_title': 'Keputusan',
      'discover_more' : 'TEMUI LEBIH LANJUT',
      'wisdombox_title' : 'Kearifan Cikgu',
      'reaction' : 'Baik',
      'sentence_title' : 'AYAT CONTOH',
      'brain_power_ups' : 'CABARAN MINDA', 
      'tap_instruction' : 'TAP UNTUK MELIHAT JAWAPAN',
      'quiz_button' : 'AMBIL QUIZ!',
      'object_detected': 'Objek Dikesan',
      'description': 'Penerangan',
      'translation': 'Terjemahan',
      'learn_more': 'Ketahui Lagi',
      'details': 'Butiran',
      'information': 'Maklumat',
      'fun_fact': 'Fakta Menarik',
      'did_you_know': 'Tahukah Anda?',

      //quiz page
      'quiz_title' : 'QUIZ!',
      'knowledge_check' : 'PEMERIKSAAN PENGETAHUAN',
      'quiz_slogan' : 'Buktikan apa yang anda pelajari!',
      'correct' : 'Betul!',
      'incorrect' : 'Sila cuba lain kali!',
      'returnHome_button' : 'Kembali ke Halaman Utama', 

      // Profile
      'profile_title': 'Profil Aku',
      'status' : 'PELAJAR AKTIF',
      'rank' : 'PANGKAT',
      'level_1' : 'CHEIF EXPLORER',
      'level_2' : 'CHEIF PIONEER',
      'discoveries' : 'PENEMUAN',
      'quote_content' : 'Setiap objek di sekeliling anda adalah pengajaran yang menanti untuk ditemui. Teruskan meneroka bersama Cikgu Visi!',
      'account_settings' : 'PENETAPAN AKAUN',
      'parental_controls' : 'Kawalan Ibu Bapa',
      'parental_controls_subtitle' : 'Urus tetapan keselamatan',
      'log_out' : 'Log Keluar',
      'log_out_subtitle' : 'Log keluar dan tukar profil',
      'notifications': 'Pemberitahuan',
      'about': 'Perihal',
      'logout': 'Log Keluar',
      'account': 'Akaun',
      'preferences': 'Keutamaan',
      
      // Language Settings
      'language_settings': 'TETAPAN BAHASA',
      'language': 'Bahasa',
      'english': 'Inggeris',
      'malay': 'Bahasa Melayu',
      'switch_to_malay': 'Mod Bahasa Malayu',
      'switch_to_english': 'Mod Inggeris',
      'app_language': 'Bahasa Aplikasi',
      'display_language': 'Bahasa Paparan',
      'translation_language': 'Bahasa Terjemahan',
      
      // Categories
      'landmarks': 'Mercu Tanda',
      'food': 'Makanan',
      'culture': 'Budaya',
      'nature': 'Alam Semula Jadi',
      'animals': 'Haiwan',
      'plants': 'Tumbuhan',
      'buildings': 'Bangunan',
      'monuments': 'Monumen',
      'all_categories': 'Semua Kategori',
      'explore_category': 'Terokai Kategori',
    
      // Navigation
      'home': 'Utama',
      'camera': 'Kamera',
      'history': 'Sejarah',
      'profile': 'Profil',
      
      // Common Actions
      'yes': 'Ya',
      'no': 'Tidak',
      'ok': 'OK',
      'okay': 'Okay',
      'cancel': 'Batal',
      'save': 'Simpan',
      'delete': 'Padam',
      'edit': 'Edit',
      'close': 'Tutup',
      'back': 'Kembali',
      'next': 'Seterusnya',
      'continue': 'Teruskan',
      'submit': 'Hantar',
      'done': 'Selesai',
      'confirm': 'Sahkan',
      'apply': 'Guna',
      
      // Status Messages
      'loading': 'Memuatkan...',
      'processing': 'Memproses...',
      'please_wait': 'Sila tunggu...',
      'error': 'Ralat',
      'success': 'Berjaya',
      'failed': 'Gagal',
      'completed': 'Selesai',
      
      // Greetings
      'welcome': 'Selamat Datang',
      'hello': 'Apa khabar',
      'good_morning': 'Selamat Pagi',
      'good_afternoon': 'Selamat Tengahari',
      'good_evening': 'Selamat Petang',
      'welcome_back': 'Selamat Kembali',
      
      // Error Messages
      'goBack' : 'Kembali',
      'no_data': 'Tiada data tersedia',
      'try_again': 'Cuba lagi',
      'something_wrong': 'Ada masalah',
      'internet_error': 'Tiada sambungan internet',
      'camera_error': 'Ralat kamera',
      'permission_denied': 'Kebenaran ditolak',
      'not_found': 'Tidak dijumpai',
      
      // Success Messages
      'saved_successfully': 'Berjaya disimpan',
      'updated_successfully': 'Berjaya dikemas kini',
      'deleted_successfully': 'Berjaya dipadam',
      
      // Learning
      'start_learning': 'Mula Belajar',
      'continue_learning': 'Teruskan Belajar',
      'learn': 'Belajar',
      'discover': 'Terokai',
      'scan': 'Imbas',
      'view_all': 'Lihat Semua',
      'see_more': 'Lihat Lagi',
      'show_less': 'Lihat Kurang',
      
      // Time
      'today': 'Hari Ini',
      'yesterday': 'Semalam',
      'this_week': 'Minggu Ini',
      'this_month': 'Bulan Ini',
      'all_time': 'Sepanjang Masa',
      
      // Miscellaneous
      'search': 'Cari',
      'filter': 'Tapis',
      'sort': 'Susun',
      'share': 'Kongsi',
      'favorite': 'Kegemaran',
      'favorites': 'Kegemaran',
      'bookmark': 'Tandabuku',
      'bookmarks': 'Tandabuku',
      'rating': 'Penilaian',
      'review': 'Ulasan',
      'comment': 'Komen',
      'like': 'Suka',
      'dislike': 'Tak Suka',
      'report': 'Laporkan',
      'help': 'Bantuan',
      'support': 'Sokongan',
      'feedback': 'Maklum Balas',
      'version': 'Versi',
      'update': 'Kemas Kini',
      'popular': 'Popular',
      'trending': 'Trending',
      'recommended': 'Disyorkan',
      'featured': 'Pilihan',
      'recent': 'Terkini',
      'items': 'item',
    },
  };
}

// Extension for easy access in any widget
extension LocalizationExtension on BuildContext {
  AppLocalizations get loc => AppLocalizations(
    watch<LanguageProvider>().currentLanguage,
  );
  
  LanguageProvider get langProvider => watch<LanguageProvider>();
}