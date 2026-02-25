import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:path_provider/path_provider.dart';

part 'post_local_db.g.dart';


class PostsLocal extends Table{
  IntColumn get id => integer().autoIncrement()();

  TextColumn get name => text()();
  TextColumn get profilePicture => text()();
  TextColumn get postPicture => text()();
  TextColumn get description => text()();

  // 0 = synced, 1 = insert pending, 2 = update pending, 3 = delete pending
  IntColumn get syncStatus => integer().withDefault(const Constant(0))();
}

@DriftDatabase(tables: [PostsLocal])
class PostDatabase extends _$PostDatabase {
  PostDatabase([QueryExecutor? executor])
    : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 2; // Incremented to 2

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        // Automatically add the syncStatus column if the user is upgrading from version 1
        await m.addColumn(postsLocal, postsLocal.syncStatus);
      }
    },
  );

  static QueryExecutor _openConnection() {
    return driftDatabase(
      name: 'post_db',
      native: const DriftNativeOptions(
        databaseDirectory: getApplicationSupportDirectory,
      ),
    );
  }
}