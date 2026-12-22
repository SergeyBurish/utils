import 'package:easy_localization/easy_localization.dart';

import '../dto/lm_column.dart';
import 'consts.dart';

// SheetFromDate
// колонки до работ
final Map<int, LmColumn> columnsFD1 = <int, LmColumn>{
  fDate: LmColumn(
    name: 'date'.tr(),
    bgColor: blue01,
  ),
  fShift: LmColumn(
    name: 'shift'.tr(),
    bgColor: blue01,
  ),
  fFullName: LmColumn(
    name: 'full_name'.tr(),
    bgColor: blue03,
  ),
  fLogin: LmColumn(
    name: 'login'.tr(),
    bgColor: blue03,
  ),
  fStatus: LmColumn(
    name: 'status'.tr(),
    rotation: 90,
  ),
  fStartDateColumn: LmColumn(
    name: 'start_date_of_work'.tr(),
    rotation: 90,
  ),
  fSmzOrGph: LmColumn(
    name: 'smz_or_gph'.tr(),
    rotation: 90,
    bgColor: pink,
  ),
  fFixed4000Until: LmColumn(
    name: 'fixed_at_4000_until'.tr(),
    rotation: 90,
    bgColor: blue01,
  ),
  fIncreasedRate: LmColumn(
    name: 'increased_rate_for_working_2_months'.tr(),
    rotation: 90,
    bgColor: yellow01,
  ),
};

// колонки после работ
final Map<int, LmColumn> columnsFD2 = <int, LmColumn>{
  fTotalNumberPeeps: LmColumn(
    name: 'total_number_of_peeps'.tr(),
    rotation: 90,
    bgColor: yellow02,
  ),
  fPeepsWithoutNtt: LmColumn(
    name: 'peeps_without_ntt'.tr(),
    rotation: 90,
    bgColor: yellow02,
  ),
  fAccruedForTraining: LmColumn(
    name: 'accrued_for_training'.tr(),
    rotation: 90,
    bgColor: blue01,
  ),
  fAccruedPerShiftBasedOnNumberOfPeeps: LmColumn(
    name: 'accrued_per_shift_based_on_number_of_peeps'.tr(),
    rotation: 90,
    bgColor: pink,
  ),
  fAccruedForeman: LmColumn(
    name: 'accrued_foreman'.tr(),
    rotation: 90,
    bgColor: lilac01,
  ),
  fNumberOfPeopleAdditionally: LmColumn(
    name: 'number_of_people_additionally'.tr(),
    rotation: 90,
    bgColor: lilac01,
  ),
  fAmountOfAdditionalPayment: LmColumn(
    name: 'amount_of_additional_payment'.tr(),
    rotation: 90,
    bgColor: lilac01,
  ),
  fPercentageOfProductivity: LmColumn(
    name: 'percentage_of_productivity_per_shift'.tr(),
    rotation: 90,
    bgColor: lilac01,
  ),
  fBonusPayment: LmColumn(
    name: 'bonus_payment_for_production'.tr(),
    rotation: 90,
    bgColor: lilac01,
  ),
  fFixed4000For5Days: LmColumn(
    name: 'fixed_at_4000_5_days'.tr(),
    rotation: 90,
    bgColor: blue01,
  ),
  fTotalAccrued: LmColumn(
    name: 'total_accrued'.tr(),
    rotation: 90,
    bgColor: blue03,
  ),
  fFinesDeducted: LmColumn(
    name: 'fines_deducted'.tr(),
    rotation: 90,
    bgColor: yellow04,
  ),
  fAccommodationDeducted: LmColumn(
    name: 'accommodation_deducted'.tr(),
    rotation: 90,
    bgColor: blue01,
  ),
  fFootwearClothingDeducted: LmColumn(
    name: 'footwear_clothing_deducted'.tr(),
    rotation: 90,
    bgColor: blue01,
  ),
  fAdvances: LmColumn(
    name: 'advances'.tr(),
    rotation: 90,
    bgColor: blue01,
  ),
  fVermeAccrued: LmColumn(
    name: 'verme_accrued'.tr(),
    rotation: 90,
    bgColor: blue01,
  ),
  fAdditionalPayments: LmColumn(
    name: 'additional_payments'.tr(),
    rotation: 90,
    bgColor: blue01,
  ),
  fTotalPayable: LmColumn(
    name: 'total_payable'.tr(),
    rotation: 90,
    bgColor: green01,
  ),
  fTotalPayableIncludingTax: LmColumn(
    name: 'total_payable_including_tax'.tr(),
    rotation: 90,
    bgColor: green01,
  ),
  fRecipient: LmColumn(
    name: 'recipient'.tr(),
    rotation: 90,
    bgColor: blue01,
  ),
  fRegistry: LmColumn(
    name: 'registry'.tr(),
    rotation: 90,
    bgColor: blue01,
  ),
  fPaymentDate: LmColumn(
    name: 'payment_date'.tr(),
    rotation: 90,
    bgColor: blue01,
  ),
};

// SheetEmployeeDetails
final Map<int, LmColumn> columnsED = <int, LmColumn>{
  edLogin: LmColumn(
    name: 'login'.tr(),
    bgColor: blue01,
  ),
  edFullName: LmColumn(
    name: 'full_name'.tr(),
    bgColor: blue01,
  ),
  edStatus: LmColumn(
    name: 'status'.tr(),
    bgColor: blue01,
  ),
  edStartDateOfWork: LmColumn(
    name: 'start_date_of_work'.tr(),
    bgColor: blue01,
  ),
  edSmzOrGph: LmColumn(
    name: 'smz_or_gph'.tr(),
    bgColor: blue01,
  ),
};

// SheetPenalties (out)
final Map<int, LmColumn> columnsPN = <int, LmColumn>{
  oPnDate: LmColumn(
    name: 'date_of_violation'.tr(),
  ),
  oPnLogin: LmColumn(
    name: 'login_violator'.tr(),
  ),
  oPnType: LmColumn(
    name: 'type_of_violation'.tr(),
  ),
  oPnQuantity: LmColumn(
    name: 'quantity'.tr(),
  ),
  oPnCost: LmColumn(
    name: 'cost_of_violation'.tr(),
  ),
  oPnTotal: LmColumn(
    name: 'total_amount'.tr(),
  ),
  oPnWithheld: LmColumn(
    name: 'withheld'.tr(),
  ),
};

final Map<int, LmColumn> columnsPFC = <int, LmColumn>{
  pfcDate: LmColumn(
    name: 'date'.tr(),
  ),
  pfcSurname: LmColumn(
    name: 'surname'.tr(),
  ),
  pfcAmount: LmColumn(
    name: 'amount'.tr(),
  ),
  pfcNote: LmColumn(
    name: 'note'.tr(),
  ),
  pfcDateOfRemoval: LmColumn(
    name: 'date_of_removal'.tr(),
  ),
};

final Map<int, LmColumn> columnsAD = <int, LmColumn>{
  adDate: LmColumn(
    name: 'date'.tr(),
  ),
  adSurname: LmColumn(
    name: 'surname'.tr(),
  ),
  adAmount: LmColumn(
    name: 'amount'.tr(),
  ),
  adRecipient: LmColumn(
    name: 'recipient'.tr(),
  ),
  adRemainder: LmColumn(
    name: 'remainder'.tr(),
  ),
  adWithdrawn: LmColumn(
    name: 'withdrawn'.tr(),
  ),
  adRegistry: LmColumn(
    name: 'registry'.tr(),
  ),
};

final Map<int, LmColumn> columnsEX = <int, LmColumn>{
  exTypeOfExpense: LmColumn(
    name: 'type_of_expense'.tr(),
  ),
  exAmount: LmColumn(
    name: 'amount'.tr(),
  ),
  exPaymentMethod: LmColumn(
    name: 'payment_method'.tr(),
  ),
};
