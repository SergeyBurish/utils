import 'package:json_annotation/json_annotation.dart';

import 'create_tariffs_strings.dart';

part 'create_output_strings.g.dart';

@JsonSerializable()
class CreateOutputStrings extends CreateTariffsStrings {
  final String from;
  final String bid;
  final String day;
  final String night;
  final String basicTariffs;
  final String employeeDetails;
  final String penalties;
  final String penaltiesFromComp;
  final String advances;
  final String expenses;
  final String notFilledIn;

  CreateOutputStrings({
    required this.from,
    required this.bid,
    required this.day,
    required this.night,
    required this.basicTariffs,
    required this.employeeDetails,
    required this.penalties,
    required this.penaltiesFromComp,
    required this.advances,
    required this.expenses,
    required this.notFilledIn,
    required super.tariffs,
    required super.coeffWages,
    required super.coeffWages2months,
    required super.tariffStartDate,
    required super.processEng,
    required super.cost1service,
    required super.tariffWages,
    required super.tariffWages2months,
    required super.shouldBeDateHere,
  });

  factory CreateOutputStrings.fromJson(Map<String, dynamic> json) => _$CreateOutputStringsFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$CreateOutputStringsToJson(this);
}