import 'dart:convert';
import 'dart:io';

const String _source =
    '5e SRD 5.1 (2014 rules), via github.com/5e-bits/5e-srd-api';

const Map<String, String> _categories = <String, String>{
  'Ability-Scores': 'ability-scores',
  'Alignments': 'alignments',
  'Backgrounds': 'backgrounds',
  'Classes': 'classes',
  'Conditions': 'conditions',
  'Equipment': 'equipment',
  'Feats': 'feats',
  'Levels': 'levels',
  'Races': 'races',
  'Skills': 'skills',
  'Spells': 'spells',
  'Subclasses': 'subclasses',
  'Subraces': 'subraces',
};

Future<void> main() async {
  final Directory repositoryRoot = File.fromUri(Platform.script).parent.parent;
  final Directory sourceDirectory =
      Directory('${repositoryRoot.path}/tool/srd-src');
  final Directory outputDirectory =
      Directory('${repositoryRoot.path}/assets/content/srd');
  await outputDirectory.create(recursive: true);

  for (final MapEntry<String, String> category in _categories.entries) {
    final File sourceFile = File(
      '${sourceDirectory.path}/5e-SRD-${category.key}.json',
    );
    final Object? decoded = jsonDecode(await sourceFile.readAsString());
    if (decoded is! List<dynamic>) {
      throw StateError('${sourceFile.path} must contain a top-level array.');
    }

    final Map<String, Object?> envelope = <String, Object?>{
      'srdVersion': '5.1',
      'license': 'CC BY 4.0',
      'source': _source,
      'category': category.value,
      'entries': decoded,
    };
    final File outputFile =
        File('${outputDirectory.path}/${category.value}.json');
    await outputFile.writeAsString('${jsonEncode(envelope)}\n');
    stdout.writeln('Wrote ${outputFile.path} (${decoded.length} entries).');
  }
}
