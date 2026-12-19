import 'package:freezed_annotation/freezed_annotation.dart';

part 'hit_points.freezed.dart';
part 'hit_points.g.dart';

@freezed
abstract class HitPoints with _$HitPoints {
  const factory HitPoints({
    required int max,
    @Default(0) int current,
    @Default(0) int temporary,
  }) = _HitPoints;

  factory HitPoints.fromJson(Map<String, dynamic> json) =>
      _$HitPointsFromJson(json);

  const HitPoints._();

  factory HitPoints.full(int max) => HitPoints(max: max, current: max);
}
