import 'package:freezed_annotation/freezed_annotation.dart';

part 'skill_entry.freezed.dart';
part 'skill_entry.g.dart';

enum Proficiency { none, proficient, expert }

/// A skill the character has (or hasn't) proficiency in.
@freezed
abstract class SkillEntry with _$SkillEntry {
  const factory SkillEntry({
    required String skillId,
    @Default(Proficiency.proficient) Proficiency proficiency,
  }) = _SkillEntry;

  factory SkillEntry.fromJson(Map<String, dynamic> json) =>
      _$SkillEntryFromJson(json);
}
