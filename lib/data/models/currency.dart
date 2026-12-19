import 'package:freezed_annotation/freezed_annotation.dart';

part 'currency.freezed.dart';
part 'currency.g.dart';

@freezed
abstract class Currency with _$Currency {
  const factory Currency({
    @Default(0) int cp,
    @Default(0) int sp,
    @Default(0) int ep,
    @Default(0) int gp,
    @Default(0) int pp,
  }) = _Currency;

  factory Currency.fromJson(Map<String, dynamic> json) =>
      _$CurrencyFromJson(json);

  const Currency._();

  /// Total value expressed in gold pieces (5e conversion rates).
  double get inGoldPieces =>
      cp / 100 + sp / 10 + ep / 2 + gp + pp * 10;
}
