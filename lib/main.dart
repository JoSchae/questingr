import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'data/local/app_database.dart';
import 'data/local/asset_content_repository.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Seed the bundled SRD content into the local DB on first run.
  final db = AppDatabase();
  final seed = await AssetContentRepository(db).seedIfEmpty();
  seed.fold(
    (_) {},
    (err) => debugPrint('questingr: SRD seed failed: ${err.message}'),
  );
  await db.close();

  runApp(const ProviderScope(child: QuestingrApp()));
}
