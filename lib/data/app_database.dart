import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'app_database.g.dart';

class TrainingSessions extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get trainingType => text()();
  TextColumn get mode => text()();
  TextColumn get templateId => text()();
  TextColumn get status => text().withDefault(const Constant('draft'))();
  TextColumn get answersJson => text().withDefault(const Constant('{}'))();
  TextColumn get selfReviewJson => text().withDefault(const Constant('{}'))();
  TextColumn get aiFeedbackJson => text().withDefault(const Constant('{}'))();
  TextColumn get nextSuggestion => text().withDefault(const Constant(''))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get submittedAt => dateTime().nullable()();
  DateTimeColumn get completedAt => dateTime().nullable()();
}

class ErrorRecords extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get sessionId => integer().nullable().references(TrainingSessions, #id)();
  DateTimeColumn get date => dateTime().withDefault(currentDateAndTime)();
  TextColumn get trainingType => text()();
  TextColumn get title => text()();
  TextColumn get description => text()();
  TextColumn get errorType => text()();
  TextColumn get triggerScene => text()();
  TextColumn get thoughtAtTheTime => text()();
  TextColumn get betterPractice => text()();
  TextColumn get nextReminder => text()();
  BoolColumn get repeated => boolean().withDefault(const Constant(false))();
  BoolColumn get improved => boolean().withDefault(const Constant(false))();
}

class DailyReviews extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get date => dateTime()();
  TextColumn get completedTraining => text()();
  TextColumn get outputs => text()();
  TextColumn get exposedErrors => text()();
  TextColumn get tomorrowFix => text()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

class WeeklyReviews extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get weekStart => dateTime()();
  IntColumn get trainingDays => integer().withDefault(const Constant(0))();
  IntColumn get cognitiveCount => integer().withDefault(const Constant(0))();
  IntColumn get communicationCount => integer().withDefault(const Constant(0))();
  IntColumn get outputCount => integer().withDefault(const Constant(0))();
  IntColumn get errorCount => integer().withDefault(const Constant(0))();
  TextColumn get repeatedTop3Json => text().withDefault(const Constant('[]'))();
  TextColumn get mostValuableTraining => text()();
  TextColumn get keepNextWeek => text()();
  TextColumn get reduceNextWeek => text()();
  TextColumn get focusNextWeek => text()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

class ChatConversations extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
  TextColumn get pinnedContextJson => text().withDefault(const Constant('{}'))();
}

class ChatMessages extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get conversationId =>
      integer().references(ChatConversations, #id, onDelete: KeyAction.cascade)();
  TextColumn get role => text()();
  TextColumn get content => text()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  TextColumn get status => text().withDefault(const Constant('sent'))();
  TextColumn get metadataJson => text().withDefault(const Constant('{}'))();
}

class AppSettings extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();

  @override
  Set<Column<Object>> get primaryKey => {key};
}

@DriftDatabase(
  tables: [
    TrainingSessions,
    ErrorRecords,
    DailyReviews,
    WeeklyReviews,
    ChatConversations,
    ChatMessages,
    AppSettings,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(driftDatabase(name: 'mindloop.sqlite'));

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onUpgrade: (migrator, from, to) async {
          if (from < 2) {
            await migrator.createTable(chatConversations);
            await migrator.createTable(chatMessages);
          }
        },
      );
}
