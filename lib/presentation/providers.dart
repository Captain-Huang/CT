import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../data/app_database.dart';
import '../data/repositories.dart';
import '../domain/ai_feedback_service.dart';
import '../domain/training_content.dart';
import 'app_shell.dart';
import 'pages/errors_page.dart';
import 'pages/feedback_page.dart';
import 'pages/home_page.dart';
import 'pages/review_page.dart';
import 'pages/settings_page.dart';
import 'pages/skill_map_page.dart';
import 'pages/training_page.dart';

final databaseProvider = Provider<AppDatabase>((ref) {
  final database = AppDatabase();
  ref.onDispose(database.close);
  return database;
});

final repositoryProvider = Provider<AppRepository>((ref) {
  return AppRepository(ref.watch(databaseProvider));
});

final aiFeedbackProvider = Provider<AiFeedbackService>((ref) {
  return LocalAiFeedbackService();
});

final sessionsProvider = StreamProvider<List<TrainingSession>>((ref) {
  return ref.watch(repositoryProvider).watchSessions();
});

final errorsProvider = StreamProvider<List<ErrorRecord>>((ref) {
  return ref.watch(repositoryProvider).watchErrors();
});

final dailyReviewsProvider = StreamProvider<List<DailyReview>>((ref) {
  return ref.watch(repositoryProvider).watchDailyReviews();
});

final weeklyReviewsProvider = StreamProvider<List<WeeklyReview>>((ref) {
  return ref.watch(repositoryProvider).watchWeeklyReviews();
});

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      ShellRoute(
        builder: (context, state, child) => AppShell(child: child),
        routes: [
          GoRoute(
            path: '/',
            builder: (context, state) => const HomePage(),
          ),
          GoRoute(
            path: '/training',
            builder: (context, state) => TrainingPage(
              initialTemplateId: state.uri.queryParameters['template'],
            ),
          ),
          GoRoute(
            path: '/feedback',
            builder: (context, state) => const FeedbackPage(),
          ),
          GoRoute(
            path: '/feedback/:id',
            builder: (context, state) => FeedbackPage(
              sessionId: int.tryParse(state.pathParameters['id'] ?? ''),
            ),
          ),
          GoRoute(
            path: '/errors',
            builder: (context, state) => const ErrorsPage(),
          ),
          GoRoute(
            path: '/review',
            builder: (context, state) => const ReviewPage(),
          ),
          GoRoute(
            path: '/skills',
            builder: (context, state) => const SkillMapPage(),
          ),
          GoRoute(
            path: '/settings',
            builder: (context, state) => const SettingsPage(),
          ),
        ],
      ),
    ],
  );
});

TrainingTemplate todayTemplate(List<ErrorRecord> errors) {
  final openReminder = errors
      .where((error) => !error.improved)
      .toList()
    ..sort((a, b) => b.date.compareTo(a.date));
  if (openReminder.isNotEmpty) {
    final ability = abilityForErrorType(openReminder.first.errorType);
    return trainingTemplates.firstWhere(
      (template) => template.abilityPoint == ability,
      orElse: () => recommendedTemplateFor(DateTime.now()),
    );
  }
  return recommendedTemplateFor(DateTime.now());
}
