import 'package:freezed_annotation/freezed_annotation.dart';

import 'srd_ref.dart';

part 'inventory_item.freezed.dart';
part 'inventory_item.g.dart';

/// One stack of an SRD item in a character's pack. Own table from day 1 so
/// the future inventory feature builds on it directly.
@freezed
abstract class InventoryItem with _$InventoryItem {
  const factory InventoryItem({
    required String id,
    required SrdRef ref,
    @Default(1) int quantity,
    @Default(false) bool equipped,
  }) = _InventoryItem;

  factory InventoryItem.fromJson(Map<String, dynamic> json) =>
      _$InventoryItemFromJson(json);
}
