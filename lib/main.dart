import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'views/login_view.dart';
import 'views/homepage_view.dart';
import 'views/results_view.dart';
import 'views/quiz_view.dart';
import 'views/history_view.dart';
import 'views/profile_view.dart';

import 'models/app_state.dart';
import 'models/detected_item.dart';
import 'models/history_item.dart';

import 'services/storage_service.dart';
import 'services/gemini_service.dart';

import 'language_provider.dart';
import '../app_localizations.dart';
import 'dart:convert';
import 'package:image/image.dart' as img;
import 'widgets/app_container_widget.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  final languageProvider = LanguageProvider();
  await languageProvider.initialize();
  
  runApp(
    ChangeNotifierProvider.value(
      value: languageProvider,
      child: const VisioLearnApp(),
    ),
  );
}

class VisioLearnApp extends StatelessWidget {
  const VisioLearnApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'VisioLearn',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        textTheme: GoogleFonts.balsamiqSansTextTheme(),
        scaffoldBackgroundColor: const Color(0xFFFDFDFF),
      ),
      home: const AppScreen(),
    );
  }
}

class AppScreen extends StatefulWidget {
  const AppScreen({Key? key}) : super(key: key);

  @override
  State<AppScreen> createState() => _AppScreenState();
}

class _AppScreenState extends State<AppScreen> {
  AppState _state = AppState.login;
  String _studentName = '';
  DetectedItem? _activeItem;
  List<HistoryItem> _history = [];
  final StorageService _storage = StorageService();
  final GeminiService _gemini = GeminiService();
  bool _isViewingFromHistory = false;
  DetectedItem? _focusedItem;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final savedHistory = await _storage.getHistory();
    setState(() {
      _history = savedHistory;
      _state = AppState.login;
    });
  }

  Future<String> _cropImage(Uint8List imageBytes, List<double> box) async {
    final image = img.decodeImage(imageBytes);
    if (image == null) return '';

    final left = ((box[1] / 1000) * image.width).round();
    final top = ((box[0] / 1000) * image.height).round();
    final width = (((box[3] - box[1]) / 1000) * image.width).round();
    final height = (((box[2] - box[0]) / 1000) * image.height).round();

    final cropped = img.copyCrop(image, x: left, y: top, width: width, height: height);
    final croppedBytes = img.encodePng(cropped);

    return 'data:image/png;base64,${base64Encode(croppedBytes)}';
  }

  Future<void> _saveItemsToHistory(DetectedItem main, List<DetectedItem> others) async {
    final now = DateTime.now().millisecondsSinceEpoch;

    setState(() {
      final mainItem = HistoryItem(
        id: main.id,
        objectName: main.objectName,
        translation: main.translation,
        subjects: main.subjects,
        fact: main.fact,
        vocabulary: main.vocabulary,
        dictionarySentencesEN: main.dictionarySentencesEN,
        dictionarySentencesBM: main.dictionarySentencesBM,
        brainChallenges: main.brainChallenges,
        boundingBox: main.boundingBox,
        quiz: main.quiz,
        croppedImage: main.croppedImage,
        timestamp: now,
        lastViewedAt: now,
        isDiscovered: true,
      );

      _history.removeWhere((i) => i.objectName == main.objectName);
      _history.insert(0, mainItem);

      for (var other in others) {
        if (!_history.any((i) => i.objectName == other.objectName)) {
          _history.add(HistoryItem(
            id: other.id,
            objectName: other.objectName,
            translation: other.translation,
            subjects: other.subjects,
            fact: other.fact,
            vocabulary: other.vocabulary,
            dictionarySentencesEN: other.dictionarySentencesEN,
            dictionarySentencesBM: other.dictionarySentencesBM,
            brainChallenges: other.brainChallenges,
            boundingBox: other.boundingBox,
            quiz: other.quiz,
            croppedImage: other.croppedImage,
            timestamp: now,
            isDiscovered: false,
          ));
        }
      }

      if (_history.length > 50) {
        _history = _history.sublist(0, 50);
      }
    });

    await _storage.saveHistory(_history);
  }

  Future<void> _handleCapture(Uint8List imageBytes, String mlKitLabel) async {
    setState(() => _state = AppState.loading);
    try {
      final langCode = Provider.of<LanguageProvider>(context, listen: false).currentLanguage;
      final result = await _gemini.analyzeImage(imageBytes, mlKitLabel, langCode);

      result.mainItem.croppedImage = await _cropImage(imageBytes, result.mainItem.boundingBox);

      for (var item in result.otherItems) {
        item.croppedImage = await _cropImage(imageBytes, item.boundingBox);
      }

      await _saveItemsToHistory(result.mainItem, result.otherItems);

      setState(() {
        _activeItem = result.mainItem;
        _isViewingFromHistory = false;
        _state = AppState.result;
      });
    } catch (err) {
      setState(() => _state = AppState.home);
    }
  }

  Future<void> _handleFocusItem(DetectedItem item) async {
  final now = DateTime.now().millisecondsSinceEpoch;
  setState(() {
    _history = _history.map((h) {
      if (h.id == item.id) {
        return h.copyWith(isDiscovered: true, lastViewedAt: now);
      }
      return h;
    }).toList();
    _activeItem = item;
    _isViewingFromHistory = false; 
    _state = AppState.result;
  });
  await _storage.saveHistory(_history);
}

  Future<void> _handleLogout() async {
    await _storage.clearAll();
    setState(() {
      _studentName = '';
      _history = [];
      _state = AppState.login;
    });
  }

  Future<void> _takeNativePhoto() async {
    final ImagePicker picker = ImagePicker();
    final XFile? photo = await picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 100, 
    );

    if (photo != null) {
      final Uint8List bytes = await photo.readAsBytes();
      _handleCapture(bytes, "");
    }
  }

  @override
  Widget build(BuildContext context) {
    switch (_state) {
      case AppState.login:
        return LoginView(
          onLogin: (name) async {
            setState(() => _studentName = name);
            await _storage.saveStudentName(name);
            setState(() => _state = AppState.home);
          },
        );

      case AppState.home:
        return HomePageView(
          studentName: _studentName,
          history: _history,
          onStartExploration: () => _takeNativePhoto(),
          onNavigateToHistory: () => setState(() => _state = AppState.history),
          onNavigateToProfile: () => setState(() => _state = AppState.profile),
        );

      case AppState.result:
        if (_activeItem == null) return const SizedBox();

        final List<HistoryItem> discoverMoreList = _history.where((item) {
          bool isNew = !item.isDiscovered;
          bool isNotCurrent = item.id != _activeItem!.id;
          return isNew && isNotCurrent;
        }).toList();

        discoverMoreList.sort((a, b) => b.timestamp.compareTo(a.timestamp));

        return ResultView(
          item: _activeItem!,
          allDetected: discoverMoreList.map((h) => h.toDetectedItem()).toList(),
          startQuiz: () => setState(() => _state = AppState.quiz),
          onNavigateToHistory: () => setState(() => _state = AppState.history),
          onStartExploration: () => _takeNativePhoto(),
          onFocusItem: _handleFocusItem,
          isFromHistory: _isViewingFromHistory,
        );

      case AppState.quiz:
        if (_activeItem == null) return const SizedBox();
        return QuizView(
          quiz: _activeItem!.quiz,
          onBack: () => setState(() => _state = AppState.result),
          returnHome: () => setState(() => _state = AppState.home),
        );

      case AppState.history:
        return HistoryView(
          history: _history,
          returnHome: () => setState(() => _state = AppState.home),
          onSelect: _handleFocusItem,
        );

      case AppState.profile:
        return ProfileView(
          studentName: _studentName,
          history: _history,
          returnHome: () => setState(() => _state = AppState.home),
          onNavigateToHistory: () => setState(() => _state = AppState.history),
          onLogout: _handleLogout,
        );

      case AppState.loading:
        return AppContainerWidget(
        hasScrolling: false,
        child: _buildLoadingContent(),
      );

      default:
        return const SizedBox();
    }
  }

  Widget _buildLoadingContent() {
    final loc = context.loc;

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 96,
                  height: 96,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: const Color(0xFFE0E7FF),
                      width: 8,
                    ),
                  ),
                ),
                const SizedBox(
                  width: 90,
                  height: 90,
                  child: CircularProgressIndicator(
                    strokeWidth: 8,
                    valueColor:
                        AlwaysStoppedAnimation<Color>(Colors.blueAccent),
                  ),
                ),
                const Text('🔎', style: TextStyle(fontSize: 40)),
              ],
            ),
            const SizedBox(height: 32),
            Text(
              loc.get('loading_content_analysing'),
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w900,
                color: Color(0xFF4B779D),
                letterSpacing: -0.5,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              loc.get('loading_content_consult'),
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Color(0xFF94A3B8),
                fontWeight: FontWeight.w700,
                letterSpacing: -0.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
