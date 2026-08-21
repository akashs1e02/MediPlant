import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'data/repositories/disease_repository.dart';
import 'data/repositories/history_repository.dart';
import 'data/repositories/plant_repository.dart';
import 'data/repositories/remedy_repository.dart';
import 'services/camera_service.dart';
import 'services/recognition_service.dart';
import 'services/voice_service.dart';
import 'ui/screens/splash_screen.dart';
import 'ui/theme/app_theme.dart';
import 'viewmodels/history_viewmodel.dart';
import 'viewmodels/recognition_viewmodel.dart';
import 'viewmodels/remedies_viewmodel.dart';
import 'viewmodels/search_viewmodel.dart';
import 'viewmodels/voice_viewmodel.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // Instantiate singleton services and repositories
  final plantRepository = MockPlantRepository();
  final diseaseRepository = MockDiseaseRepository();
  final remedyRepository = MockRemedyRepository();
  final historyRepository = MockHistoryRepository();

  final recognitionService = MockRecognitionService();
  final cameraService = MobileCameraGalleryService();
  final voiceService = MockVoiceTtsService();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => RecognitionViewModel(
            recognitionService: recognitionService,
            cameraService: cameraService,
            historyRepository: historyRepository,
          ),
        ),
        ChangeNotifierProvider(
          create: (_) => SearchViewModel(
            diseaseRepository: diseaseRepository,
            plantRepository: plantRepository,
          ),
        ),
        ChangeNotifierProvider(
          create: (_) => RemediesViewModel(
            remedyRepository: remedyRepository,
          ),
        ),
        ChangeNotifierProvider(
          create: (_) => HistoryViewModel(
            historyRepository: historyRepository,
          ),
        ),
        ChangeNotifierProvider(
          create: (_) => VoiceViewModel(
            voiceService: voiceService,
          ),
        ),
      ],
      child: const MediPlantApp(),
    ),
  );
}

/// MediPlant Root Application
class MediPlantApp extends StatelessWidget {
  const MediPlantApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MediPlant',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      home: const SplashScreen(),
    );
  }
}
