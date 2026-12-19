// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'srd_entry.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SrdEntry _$SrdEntryFromJson(Map<String, dynamic> json) => _SrdEntry(
  category: json['category'] as String,
  srdIndex: json['srdIndex'] as String,
  name: json['name'] as String,
  payload:
      json['payload'] as Map<String, dynamic>? ?? const <String, dynamic>{},
  srdVersion: json['srdVersion'] as String? ?? '5.1',
);

Map<String, dynamic> _$SrdEntryToJson(_SrdEntry instance) => <String, dynamic>{
  'category': instance.category,
  'srdIndex': instance.srdIndex,
  'name': instance.name,
  'payload': instance.payload,
  'srdVersion': instance.srdVersion,
};
