/// App-wide constants.
library;

/// Version of the character schema — bump on breaking model changes so a
/// migration path (JSON export/import fallback) can be added later.
const int characterSchemaVersion = 1;

/// SRD edition bundled in assets (SRD 5.1 = 2014 rules).
const String srdVersion = '5.1';

const String srdLicense = 'CC BY 4.0';

/// SRD categories vendored into `assets/content/srd/<category>.json`.
const List<String> srdCategories = [
  'ability-scores',
  'alignments',
  'backgrounds',
  'classes',
  'conditions',
  'equipment',
  'feats',
  'levels',
  'races',
  'skills',
  'spells',
  'subclasses',
  'subraces',
];

/// Standard array for ability-score assignment during character creation.
const List<int> standardArray = [15, 14, 13, 12, 10, 8];
