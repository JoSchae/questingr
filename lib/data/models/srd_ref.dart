import 'package:freezed_annotation/freezed_annotation.dart';

part 'srd_ref.freezed.dart';
part 'srd_ref.g.dart';

/// A denormalized pointer into the bundled SRD content
/// (e.g. category "classes", index "wizard", name "Wizard").
@freezed
abstract class SrdRef with _$SrdRef {
  const factory SrdRef({
    required String category,
    required String index,
    required String name,
  }) = _SrdRef;

  factory SrdRef.fromJson(Map<String, dynamic> json) => _$SrdRefFromJson(json);
}
