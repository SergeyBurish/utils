// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_output_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateOutputDto _$CreateOutputDtoFromJson(
  Map<String, dynamic> json,
) => CreateOutputDto(
  lamodaEntityDto: LamodaEntityDto.fromJson(
    json['lamodaEntityDto'] as Map<String, dynamic>,
  ),
  lamodaTariffs: (json['lamodaTariffs'] as Map<String, dynamic>).map(
    (k, e) => MapEntry(
      DateTime.parse(k),
      (e as Map<String, dynamic>).map(
        (k, e) => MapEntry(k, (e as num).toDouble()),
      ),
    ),
  ),
  columnsFD1: (json['columnsFD1'] as Map<String, dynamic>).map(
    (k, e) =>
        MapEntry(int.parse(k), LmColumn.fromJson(e as Map<String, dynamic>)),
  ),
  columnsFD2: (json['columnsFD2'] as Map<String, dynamic>).map(
    (k, e) =>
        MapEntry(int.parse(k), LmColumn.fromJson(e as Map<String, dynamic>)),
  ),
  columnsED: (json['columnsED'] as Map<String, dynamic>).map(
    (k, e) =>
        MapEntry(int.parse(k), LmColumn.fromJson(e as Map<String, dynamic>)),
  ),
  columnsPN: (json['columnsPN'] as Map<String, dynamic>).map(
    (k, e) =>
        MapEntry(int.parse(k), LmColumn.fromJson(e as Map<String, dynamic>)),
  ),
  columnsPFC: (json['columnsPFC'] as Map<String, dynamic>).map(
    (k, e) =>
        MapEntry(int.parse(k), LmColumn.fromJson(e as Map<String, dynamic>)),
  ),
  columnsAD: (json['columnsAD'] as Map<String, dynamic>).map(
    (k, e) =>
        MapEntry(int.parse(k), LmColumn.fromJson(e as Map<String, dynamic>)),
  ),
  columnsEX: (json['columnsEX'] as Map<String, dynamic>).map(
    (k, e) =>
        MapEntry(int.parse(k), LmColumn.fromJson(e as Map<String, dynamic>)),
  ),
  createOutputStrings: CreateOutputStrings.fromJson(
    json['createOutputStrings'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$CreateOutputDtoToJson(
  CreateOutputDto instance,
) => <String, dynamic>{
  'lamodaEntityDto': instance.lamodaEntityDto,
  'lamodaTariffs': instance.lamodaTariffs.map(
    (k, e) => MapEntry(k.toIso8601String(), e),
  ),
  'columnsFD1': instance.columnsFD1.map((k, e) => MapEntry(k.toString(), e)),
  'columnsFD2': instance.columnsFD2.map((k, e) => MapEntry(k.toString(), e)),
  'columnsED': instance.columnsED.map((k, e) => MapEntry(k.toString(), e)),
  'columnsPN': instance.columnsPN.map((k, e) => MapEntry(k.toString(), e)),
  'columnsPFC': instance.columnsPFC.map((k, e) => MapEntry(k.toString(), e)),
  'columnsAD': instance.columnsAD.map((k, e) => MapEntry(k.toString(), e)),
  'columnsEX': instance.columnsEX.map((k, e) => MapEntry(k.toString(), e)),
  'createOutputStrings': instance.createOutputStrings,
};
