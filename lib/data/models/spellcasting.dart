import 'package:freezed_annotation/freezed_annotation.dart';

part 'spellcasting.freezed.dart';
part 'spellcasting.g.dart';

@freezed
abstract class SpellSlotTrack with _$SpellSlotTrack {
  const factory SpellSlotTrack({
    required int level,
    @Default(0) int total,
    @Default(0) int used,
  }) = _SpellSlotTrack;

  factory SpellSlotTrack.fromJson(Map<String, dynamic> json) =>
      _$SpellSlotTrackFromJson(json);

  const SpellSlotTrack._();

  int get remaining => total - used;
}

@freezed
abstract class Spellcasting with _$Spellcasting {
  const factory Spellcasting({
    required String ability,
    @Default([]) List<SpellSlotTrack> slots,
    @Default([]) List<String> knownSpells,
    @Default([]) List<String> preparedSpells,
  }) = _Spellcasting;

  factory Spellcasting.fromJson(Map<String, dynamic> json) =>
      _$SpellcastingFromJson(json);
}
