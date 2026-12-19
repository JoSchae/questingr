import 'package:freezed_annotation/freezed_annotation.dart';

part 'srd_entry.freezed.dart';
part 'srd_entry.g.dart';

/// One bundled SRD reference entry (race, class, spell, …).
/// [payload] keeps the verbatim upstream JSON so the future remote content
/// table can serve byte-identical data.
@freezed
abstract class SrdEntry with _$SrdEntry {
  const factory SrdEntry({
    required String category,
    required String srdIndex,
    required String name,
    @Default(<String, dynamic>{}) Map<String, dynamic> payload,
    @Default('5.1') String srdVersion,
  }) = _SrdEntry;

  factory SrdEntry.fromJson(Map<String, dynamic> json) =>
      _$SrdEntryFromJson(json);
}
