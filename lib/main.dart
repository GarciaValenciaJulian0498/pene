import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';

import 'core/theme/app_theme.dart';
import 'core/constants/route_constants.dart';
import 'firebase_options.dart';

// Providers
import 'presentation/providers/auth_provider.dart';
import 'presentation/providers/deck_provider.dart';
import 'presentation/providers/flashcard_provider.dart';
import 'presentation/providers/study_provider.dart';
import 'presentation/providers/category_provider.dart';
import 'presentation/providers/progress_provider.dart';

// Screens - Auth
import 'presentation/screens/auth/login_screen.dart';
import 'presentation/screens/auth/register_screen.dart';
import 'presentation/screens/auth/splash_screen.dart';

// Screens - Home
import 'presentation/screens/home/home_screen.dart';

// Screens - Deck
import 'presentation/screens/deck/deck_list_screen.dart';
import 'presentation/screens/deck/deck_detail_screen.dart';
import 'presentation/screens/deck/deck_create_screen.dart';
import 'presentation/screens/deck/flashcard_create_screen.dart';

// Screens - Study
import 'presentation/screens/study/study_session_screen.dart';
import 'presentation/screens/study/study_result_screen.dart';

// Screens - Profile
import 'presentation/screens/profile/profile_screen.dart';

// Services
import 'services/auth_service.dart';
import 'services/firestore_service.dart';
import 'services/storage_service.dart';
import 'data/repositories/auth_repository.dart';
import 'data/repositories/deck_repository.dart';
import 'data/repositories/flashcard_repository.dart';
import 'data/repositories/study_repository.dart';
import 'data/repositories/progress_repository.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const AntigravityApp());
}

class AntigravityApp extends StatelessWidget {
  const AntigravityApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Servicios de infraestructura
    final authService      = AuthService();
    final firestoreService = FirestoreService();
    final storageService   = StorageService();

    // Repositorios
    final authRepository     = AuthRepository(authService: authService, firestoreService: firestoreService);
    final deckRepository     = DeckRepository(firestoreService: firestoreService);
    final flashcardRepository= FlashcardRepository(firestoreService: firestoreService, storageService: storageService);
    final studyRepository    = StudyRepository(firestoreService: firestoreService);
    final progressRepository = ProgressRepository(firestoreService: firestoreService);

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider(authRepository: authRepository)),
        ChangeNotifierProvider(create: (_) => DeckProvider(deckRepository: deckRepository)),
        ChangeNotifierProvider(create: (_) => FlashcardProvider(flashcardRepository: flashcardRepository)),
        ChangeNotifierProvider(create: (_) => StudyProvider(studyRepository: studyRepository)),
        ChangeNotifierProvider(create: (_) => CategoryProvider(firestoreService: firestoreService)),
        ChangeNotifierProvider(create: (_) => ProgressProvider(progressRepository: progressRepository)),
      ],
      child: MaterialApp(
        title: 'Antigravity',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.darkTheme,
        initialRoute: RouteConstants.splash,
        routes: {
          RouteConstants.splash:          (_) => const SplashScreen(),
          RouteConstants.login:           (_) => const LoginScreen(),
          RouteConstants.register:        (_) => const RegisterScreen(),
          RouteConstants.home:            (_) => const HomeScreen(),
          RouteConstants.deckList:        (_) => const DeckListScreen(),
          RouteConstants.deckDetail:      (_) => const DeckDetailScreen(),
          RouteConstants.deckCreate:      (_) => const DeckCreateScreen(),
          RouteConstants.flashcardCreate: (_) => const FlashcardCreateScreen(),
          RouteConstants.studySession:    (_) => const StudySessionScreen(),
          RouteConstants.studyResult:     (_) => const StudyResultScreen(),
          RouteConstants.profile:         (_) => const ProfileScreen(),
        },
        onUnknownRoute: (_) => MaterialPageRoute(builder: (_) => const LoginScreen()),
      ),
    );
  }
}