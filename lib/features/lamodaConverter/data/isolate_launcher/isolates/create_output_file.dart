import 'dart:convert';

import 'package:excel_plus/excel_plus.dart';
import 'package:intl/intl.dart';
import 'package:isolate_manager/isolate_manager.dart';

import '../../../domain/entity/amount_price.dart';
import '../../../domain/entity/lamoda_entity.dart';
import '../../../domain/entity/shift.dart';
import '../../../domain/entity/shift_time.dart';
import '../../../domain/entity/typedefs.dart';
import '../../dto/create_output_dto.dart';
import '../../dto/create_output_strings.dart';
import '../../dto/lamoda_entity_dto.dart';
import '../../dto/lm_column.dart';
import '../../tablesData/consts.dart';
import '../common/isol_utils.dart';
import '../common/sheet_employee_details.dart';
import '../common/sheet_tariffs.dart';

@pragma('vm:entry-point')
@isolateManagerWorker
String isolCreateOutputFile(String createOutputJson) {

  final CreateOutputDto createOutputDto = CreateOutputDto.fromJson(jsonDecode(createOutputJson));

  final LamodaEntityDto lamodaEntityDto = createOutputDto.lamodaEntityDto;
  final LamodaTariffs lamodaTariffs = createOutputDto.lamodaTariffs;
  final Map<int, LmColumn> columnsFD1 = createOutputDto.columnsFD1;
  final Map<int, LmColumn> columnsFD2 = createOutputDto.columnsFD2;
  final Map<int, LmColumn> columnsED = createOutputDto.columnsED;
  final Map<int, LmColumn> columnsPN = createOutputDto.columnsPN;
  final Map<int, LmColumn> columnsPFC = createOutputDto.columnsPFC;
  final Map<int, LmColumn> columnsAD = createOutputDto.columnsAD;
  final Map<int, LmColumn> columnsEX = createOutputDto.columnsEX;
  final CreateOutputStrings strings = createOutputDto.createOutputStrings;

  final LamodaEntity lamodaEntity = lamodaEntityDto.toLamodaEntity();

  final Set<ShiftTime> datesSet = lamodaEntity.shifts.keys.toSet();
  datesSet.addAll(lamodaEntity.nttShifts.keys);
  final List<ShiftTime> dates = datesSet.toList();

  final List<String> workNames = lamodaEntity.worksSet.toList();
  final List<String> nttWorkNames = lamodaEntity.nttWorksSet.toList();
  final LamodaEmployees lamodaEmployees = lamodaEntity.lamodaEmployees;
  final List<String> logins = lamodaEmployees.keys.toList();
  final List<DateTime> tariffsDates = lamodaTariffs.keys.toList();

  if (dates.isEmpty || workNames.isEmpty) {
    return outputJson(error: 'no_data');
  }

  dates.sort();
  workNames.sort();
  nttWorkNames.sort();
  logins.sort();
  tariffsDates.sort();

  if (tariffsDates.isEmpty) {
    tariffsDates.add(DateTime(0));
  }

  final String fromDate = strings.from + DateFormat('dd.MM.yy').format(dates[0].date);

  try {
    final Excel excel = Excel.createExcel(); // a new workbook with one default sheet Sheet1
    final Sheet sheetBT = getFirstNamedSheet(excel, strings.basicTariffs);
    final Sheet sheetFD = excel[fromDate];
    final Sheet sheetED = excel[strings.employeeDetails];
    final Sheet sheetPN = excel[strings.penalties];
    final Sheet sheetPFC = excel[strings.penaltiesFromComp];
    final Sheet sheetAD = excel[strings.advances];
    final Sheet sheetEX = excel[strings.expenses];

    fillOutTariffsSheet(
      sheet: sheetBT,
      lamodaTariffs: lamodaTariffs,
      works: workNames,
      nttWorks: nttWorkNames,
      strings: strings,
    );
    _fillOutSheetFromDate(
      sheet: sheetFD,
      lamodaEntity: lamodaEntity,
      workNames: workNames,
      nttWorkNames: nttWorkNames,
      logins: logins,
      dates: dates,
      tariffsDates: tariffsDates,
      strings: strings,
      columns1: columnsFD1,
      columns2: columnsFD2,
    );

    fillOutSheetEmployeeDetails(
      sheetED,
      lamodaEmployees,
      columnsED,
      strings.notFilledIn,
    );

    _fillOutSheetPenalties(
      sheet: sheetPN, 
      lamodaPenalties: lamodaEntity.lamodaPenalties,
      columns: columnsPN,
    );

    _fillOutSheetPenaltiesFC(sheet: sheetPFC, columns: columnsPFC);
    _fillOutSheetAdvances(sheet: sheetAD, columns: columnsAD);
    _fillOutSheetExpenses(sheet: sheetEX, columns: columnsEX);

    final List<int>? bytes = excel.encode();

    if (bytes != null) {
      return outputJson(bytes: bytes, fromDate: fromDate);
    } else {
      return outputJson(error: 'fail_create_excel_spreadsheet');
    }
  } on Exception catch (e) {
    return outputJson(error: 'fail_download_excel_file', errorArgs: <String>['$e']);
  }
}

// ------------------------- SheetFromDate -------------------------
void _fillOutSheetFromDate({
  required Sheet sheet,
  required LamodaEntity lamodaEntity,
  required List<String> workNames,
  required List<String> nttWorkNames,
  required List<String> logins,
  required List<ShiftTime> dates,
  required List<DateTime> tariffsDates,
  required CreateOutputStrings strings,
  required Map<int, LmColumn> columns1,
  required Map<int, LmColumn> columns2,
}){
  sheet.setRowHeight(fHeaderRow, 130.0); // примерно
  // заголовок: столбцы до работ
  for(final MapEntry<int, LmColumn> el in columns1.entries){
    sheet.updateCell(CellIndex.indexByColumnRow(
        columnIndex: el.key,
        rowIndex: fHeaderRow), 
      TextCellValue(el.value.name),
      cellStyle: CellStyle(
        rotation: el.value.rotation,
        backgroundColorHex: el.value.bgColor != null 
          ? ExcelColor.fromHexString(el.value.bgColor!) 
          : ExcelColor.none,
        bold: true,
        rightBorder: Border(borderStyle: BorderStyle.Thin),
        textWrapping: TextWrapping.WrapText,
      ),
    );
  }
  for (int i = 0; i < workNames.length; i++) {
    // заголовок: столбцы работ
    sheet.updateCell(CellIndex.indexByColumnRow(
        columnIndex: i + fStartWorks,
        rowIndex: fHeaderRow), 
      TextCellValue(workNames[i]),
      cellStyle: CellStyle(
        rotation: 90,
        textWrapping: TextWrapping.WrapText,
      ),
    );
  }

  final int nttStartWorks = fStartWorks + workNames.length;
  for (int i = 0; i < nttWorkNames.length; i++) {
    // заголовок: столбцы ntt работ
    sheet.updateCell(CellIndex.indexByColumnRow(
        columnIndex: i + nttStartWorks,
        rowIndex: fHeaderRow), 
      TextCellValue(nttWorkNames[i]),
      cellStyle: CellStyle(
        rotation: 90,
        textWrapping: TextWrapping.WrapText,
      ),
    );
  }

  // заголовок: столбцы после работ
  for(final MapEntry<int, LmColumn> el in columns2.entries){
    sheet.updateCell(CellIndex.indexByColumnRow(
        columnIndex: el.key + nttStartWorks + nttWorkNames.length,
        rowIndex: fHeaderRow), 
      TextCellValue(el.value.name),
      cellStyle: CellStyle(
        rotation: el.value.rotation,
        backgroundColorHex: el.value.bgColor != null 
          ? ExcelColor.fromHexString(el.value.bgColor!) 
          : ExcelColor.none,
        bold: true,
        rightBorder: Border(borderStyle: BorderStyle.Thin),
        textWrapping: TextWrapping.WrapText,
      ),
    );
  }

  final CellStyle bidStyle = CellStyle(
    backgroundColorHex: ExcelColor.fromHexString(blue02),
    rightBorder: Border(borderStyle: BorderStyle.Thin),
    topBorder: Border(borderStyle: BorderStyle.Thin),
  );

  // ставки
  for (int dateInd = 0; dateInd < tariffsDates.length; dateInd++) {
    final int row = fStartBidRow + dateInd;

    // "Ставка"
    sheet.updateCell(CellIndex.indexByColumnRow(
        columnIndex: fDate,
        rowIndex: row), 
      TextCellValue(strings.bid),
      cellStyle: bidStyle,
    );

    // с "дата"
    sheet.updateCell(CellIndex.indexByColumnRow(
        columnIndex: fShift,
        rowIndex: row), 
      TextCellValue(strings.from + DateFormat('dd.MM.yy').format(tariffsDates[dateInd])),
      cellStyle: bidStyle,
    );

    // ряд ставок - ссылки на лист "Базовые тарифы"
    for (int workInd = 0; workInd < workNames.length; workInd++) {

      final String bidIndexOnBasicTariffs = stringIndex(
        colInd: trStartColumn + dateInd * 3 + 1, // 1 - смещение "Тариф для расчета ЗП" от "Стоимость 1 услуги"
        rowInd: trStartRow + workInd);

      sheet.updateCell(CellIndex.indexByColumnRow(
          columnIndex: workInd + fStartWorks,
          rowIndex: row), 
        FormulaCellValue('\'${strings.basicTariffs}\'!$bidIndexOnBasicTariffs'),
        cellStyle: bidStyle,
      );
    }

    // ряд ставок - продолжение для ntt
    final int nttTarifsStartRow = trStartRow + workNames.length + trNttOffset;
    final int nttBidStartCol = fStartWorks + workNames.length;
    for (int workInd = 0; workInd < nttWorkNames.length; workInd++) {

      final String bidIndexOnBasicTariffs = stringIndex(
        colInd: trStartColumn + dateInd * 3, // для ntt тариф берём из "Стоимость 1 услуги"
        rowInd: nttTarifsStartRow + workInd);

      sheet.updateCell(CellIndex.indexByColumnRow(
          columnIndex: workInd + nttBidStartCol,
          rowIndex: row), 
        FormulaCellValue('\'${strings.basicTariffs}\'!$bidIndexOnBasicTariffs'),
        cellStyle: bidStyle,
      );
    }
  }

  final int startPeepsRow = fStartBidRow + tariffsDates.length;
  int row = startPeepsRow;

  // строки: дата, смена, логин, пики, формулы, итд
  for (final ShiftTime shiftTime in dates) {

    final WorkerShifts? workerShifts = _mergeWorkerShifts(
      lamodaEntity.shifts[shiftTime],
      lamodaEntity.nttShifts[shiftTime],
    );

    if (workerShifts != null) {
      for (final MapEntry<String, Shift> workerShift in workerShifts.entries) {
        final String login = workerShift.key;
        final int indexOflogin = logins.indexOf(login);

        _fillOutPeepsRow(
          sheet: sheet,
          row: row++,
          shiftTime: shiftTime,
          login: login,
          works: workerShift.value.works,
          workNames: workNames,
          nttWorkNames: nttWorkNames,
          day: strings.day,
          night: strings.night,
          employeeDetails: strings.employeeDetails,
          indexOflogin: indexOflogin,
          tariffsDates: tariffsDates,
          penalty: workerShift.value.penalty,
        );
      }
    }
  }

  sheet.setColumnAutoFit(fLogin);
  sheet.freezePanes(rows: startPeepsRow, columns: fIncreasedRate + 1);
}

void _fillOutPeepsRow({
  required Sheet sheet,
  required int row,
  required ShiftTime shiftTime,
  required String login,
  required Works works,
  required List<String> workNames,
  required List<String> nttWorkNames,
  required String day,
  required String night,
  required String employeeDetails,
  required int indexOflogin,
  required List<DateTime> tariffsDates,
  double? penalty,
}){
  // дата
  sheet.updateCell(CellIndex.indexByColumnRow(
      columnIndex: fDate,
      rowIndex: row), 
    DateCellValue.fromDateTime(shiftTime.date),
    cellStyle: CellStyle(numberFormat: NumFormat.custom(formatCode: dateFormat)),
  );
  // смена
  sheet.updateCell(
    CellIndex.indexByColumnRow(
      columnIndex: fShift,
      rowIndex: row), 
    TextCellValue(shiftTime.day ? day : night),
  );
  // логин
  sheet.updateCell(CellIndex.indexByColumnRow(
      columnIndex: fLogin,
      rowIndex: row),
    TextCellValue(login),
  );
  if (indexOflogin > -1) {
    final String fullNameIndexOnEmployeeDetails = stringIndex(
      colInd: edFullName, 
      rowInd: indexOflogin + edStartRow);

    final String statusIndexOnEmployeeDetails = stringIndex(
      colInd: edStatus, 
      rowInd: indexOflogin + edStartRow);

    final String startDateOfWorkIndexOnEmployeeDetails = stringIndex(
      colInd: edStartDateOfWork, 
      rowInd: indexOflogin + edStartRow);

    final String smzOrGphIndexOnEmployeeDetails = stringIndex(
      colInd: edSmzOrGph, 
      rowInd: indexOflogin + edStartRow);

    // формула: Ф.И.О.
    sheet.updateCell(CellIndex.indexByColumnRow(
        columnIndex: fFullName,
        rowIndex: row),
        FormulaCellValue('\'$employeeDetails\'!$fullNameIndexOnEmployeeDetails'),
    );
    // формула: статус.
    sheet.updateCell(CellIndex.indexByColumnRow(
        columnIndex: fStatus,
        rowIndex: row),
        FormulaCellValue('\'$employeeDetails\'!$statusIndexOnEmployeeDetails'),
    );
    // формула: дата начала работы.
    sheet.updateCell(CellIndex.indexByColumnRow(
        columnIndex: fStartDateColumn,
        rowIndex: row),
        FormulaCellValue('\'$employeeDetails\'!$startDateOfWorkIndexOnEmployeeDetails'),
        cellStyle: CellStyle(numberFormat: NumFormat.custom(formatCode: dateFormat)),
    );
    // формула: СМЗ или ГПХ.
    sheet.updateCell(CellIndex.indexByColumnRow(
        columnIndex: fSmzOrGph,
        rowIndex: row),
        FormulaCellValue('\'$employeeDetails\'!$smzOrGphIndexOnEmployeeDetails'),
        cellStyle: CellStyle(
          backgroundColorHex: ExcelColor.fromHexString(pink),
        ),
    );
  }  

  final String startDateIndex = stringIndex(colInd: fStartDateColumn, rowInd: row);

  // формула: фикс 4000 до
  sheet.updateCell(CellIndex.indexByColumnRow(
      columnIndex: fFixed4000Until,
      rowIndex: row), 
    FormulaCellValue('$startDateIndex+5'),
    cellStyle: CellStyle(numberFormat: NumFormat.custom(formatCode: dateFormat)),
  );

  // пики
  for (final MapEntry<String, int> work in works.entries) {
    final int workNameInd = workNames.indexOf(work.key);
    if (workNameInd > -1) {
      sheet.updateCell(CellIndex.indexByColumnRow(
        columnIndex: workNameInd + fStartWorks,
        rowIndex: row), 
      IntCellValue(work.value));
    } else {
      final int nttWorkNameInd = nttWorkNames.indexOf(work.key);
      if (nttWorkNameInd > -1) {
        sheet.updateCell(CellIndex.indexByColumnRow(
          columnIndex: nttWorkNameInd + fStartWorks + workNames.length,
          rowIndex: row), 
        IntCellValue(work.value));
      }
    }
  }

  final int startFormulaColumn = fStartWorks + workNames.length + nttWorkNames.length;

  // штраф
  if (penalty != null) {
    sheet.updateCell(CellIndex.indexByColumnRow(
      columnIndex: fFinesDeducted + startFormulaColumn,
      rowIndex: row), 
    DoubleCellValue(penalty));
  }

  final String startIndex = stringIndex(colInd: fStartWorks, rowInd: row);
  final String endIndex = stringIndex(
    colInd: startFormulaColumn - 1,
    rowInd: row,
  );
  final String dataIndex = stringIndex(colInd: fDate, rowInd: row);
  final String fixed4000UntilIndex = stringIndex(colInd: fFixed4000Until, rowInd: row);
  final String fixed4000For5DaysIndex = stringIndex(
    colInd: fFixed4000For5Days + startFormulaColumn, 
    rowInd: row,
  );
  final String basedOnPeepsIndex = stringIndex(
    colInd: fAccruedPerShiftBasedOnNumberOfPeeps + startFormulaColumn, 
    rowInd: row,
  );
  final String forTrainingIndex = stringIndex(
    colInd: fAccruedForTraining + startFormulaColumn, 
    rowInd: row,
  );
  final String foremanIndex = stringIndex(
    colInd: fAccruedForeman + startFormulaColumn, 
    rowInd: row,
  );

  final String totalAccruedIndex = stringIndex(
    colInd: fTotalAccrued + startFormulaColumn, 
    rowInd: row,
  );

  final String finesDeductedIndex = stringIndex(
    colInd: fFinesDeducted + startFormulaColumn, 
    rowInd: row,
  );

  final String accommodationDeductedIndex = stringIndex(
    colInd: fAccommodationDeducted + startFormulaColumn, 
    rowInd: row,
  );

  final String footwearClothingDeductedIndex = stringIndex(
    colInd: fFootwearClothingDeducted + startFormulaColumn, 
    rowInd: row,
  );

  final String advancesIndex = stringIndex(
    colInd: fAdvances + startFormulaColumn, 
    rowInd: row,
  );

  final String vermeAccruedIndex = stringIndex(
    colInd: fVermeAccrued + startFormulaColumn, 
    rowInd: row,
  );

  final String additionalPaymentsIndex = stringIndex(
    colInd: fAdditionalPayments + startFormulaColumn, 
    rowInd: row,
  );

  final String smzIndex = stringIndex(colInd: fSmzOrGph, rowInd: row);

  final String totalPayableIndex = stringIndex(
    colInd: fTotalPayable + startFormulaColumn, 
    rowInd: row,
  );

  // формула: Всего количество пиков
  sheet.updateCell(CellIndex.indexByColumnRow(
      columnIndex: fTotalNumberPeeps + startFormulaColumn,
      rowIndex: row),
    FormulaCellValue('SUM($startIndex:$endIndex)'),
  );

  if (nttWorkNames.isNotEmpty) {
    // формула: Пики без NTT
    final String wholePeepsIndex = stringIndex(
      colInd: fTotalNumberPeeps + startFormulaColumn, 
      rowInd: row,
    );
    // TODO: list of indexes of ntt works
    final String nttPeepsIndex = stringIndex(
      colInd: fStartWorks + workNames.length, 
      rowInd: row,
    );

    sheet.updateCell(CellIndex.indexByColumnRow(
        columnIndex: fPeepsWithoutNtt + startFormulaColumn,
        rowIndex: row),
      FormulaCellValue('$wholePeepsIndex-$nttPeepsIndex'),
    );
  }

  final String statusIndex = stringIndex(colInd: fStatus, rowInd: row);

  // формула: Начислено за обучение
  sheet.updateCell(CellIndex.indexByColumnRow(
      columnIndex: fAccruedForTraining + startFormulaColumn,
      rowIndex: row),
    FormulaCellValue('IF($statusIndex="ученик",4000,0)'),
  );
  // формула: Начислено за смену по количеству пиков
  final String formula = _accruedPerShiftFormula(
    sheet: sheet, 
    row: row, 
    startFormulaColumn: startFormulaColumn, 
    shiftDate: shiftTime.date,
    tariffsDates: tariffsDates,
  );
  sheet.updateCell(CellIndex.indexByColumnRow(
      columnIndex: fAccruedPerShiftBasedOnNumberOfPeeps + startFormulaColumn,
      rowIndex: row),
    FormulaCellValue(formula),
  );
  // формула: Начислено БРИГАДИРСКИЕ
  sheet.updateCell(CellIndex.indexByColumnRow(
      columnIndex: fAccruedForeman + startFormulaColumn,
      rowIndex: row),
    FormulaCellValue('IF($statusIndex="бригадир",5000,0)'),
  );
  // формула: фикс 4000 - 5 дней
  sheet.updateCell(CellIndex.indexByColumnRow(
      columnIndex: fFixed4000For5Days + startFormulaColumn,
      rowIndex: row),
    FormulaCellValue('IF($dataIndex<=$fixed4000UntilIndex,4000,0)'),
  );
  // формула: Начислено всего 
  // ("фикс 4000 - 5 дней" или "за смену по количеству пиков") + "за обучение" + "БРИГАДИРСКИЕ"
  sheet.updateCell(CellIndex.indexByColumnRow(
      columnIndex: fTotalAccrued + startFormulaColumn,
      rowIndex: row),
    FormulaCellValue('IF($fixed4000For5DaysIndex>$basedOnPeepsIndex,$fixed4000For5DaysIndex,$basedOnPeepsIndex)+$forTrainingIndex+$foremanIndex'),
  );

  // формула: Итого к выплате ВСЕГО
  // Начислено всего - Удержано штрафов - Удержано проживание - Удержано обувь/одежда - Авансы + Начислено Verme + Доплаты
  sheet.updateCell(CellIndex.indexByColumnRow(
      columnIndex: fTotalPayable + startFormulaColumn,
      rowIndex: row),
    FormulaCellValue('$totalAccruedIndex-$finesDeductedIndex-$accommodationDeductedIndex-$footwearClothingDeductedIndex-$advancesIndex+$vermeAccruedIndex+$additionalPaymentsIndex'),
  );

  // формула: Итого к выплате с учётом налога
  // если СМЗ то "Итого к выплате ВСЕГО"/0.94 иначе "Итого к выплате ВСЕГО"
  sheet.updateCell(CellIndex.indexByColumnRow(
      columnIndex: fTotalPayableIncludingTax + startFormulaColumn,
      rowIndex: row),
    FormulaCellValue('IF($smzIndex="СМЗ",$totalPayableIndex/0.94,$totalPayableIndex)'),
  );
}

WorkerShifts? _mergeWorkerShifts(WorkerShifts? wShiftsA, WorkerShifts? wShiftsB) {
  if (wShiftsA == null) return wShiftsB;
  if (wShiftsB == null) return wShiftsA;

  for (final MapEntry<String, Shift> wShiftA in wShiftsA.entries) {
    final Shift? shiftB = wShiftsB[wShiftA.key];
    if (shiftB != null) {
      final Works worksA = wShiftA.value.works;
      worksA.addAll(shiftB.works);
      final Shift newShiftA = Shift(
        works: worksA,
        penalty: wShiftA.value.penalty + shiftB.penalty,
      );
      wShiftsA[wShiftA.key] = newShiftA;
    }
  }

  for (final MapEntry<String, Shift> wShiftB in wShiftsB.entries) {
    wShiftsA.putIfAbsent(wShiftB.key, ()=>wShiftB.value);
  }

  return wShiftsA;
}

String _accruedPerShiftFormula({
  required Sheet sheet,
  required int row,
  required int startFormulaColumn,
  required DateTime shiftDate,
  required List<DateTime> tariffsDates,
}){
  final List<String> list = <String>[];

  for (int col = fStartWorks; col < startFormulaColumn; col++) {
    int bidInd = tariffsDates.length -1;
    for (int i = bidInd; i >= 0; i--) {
      final DateTime tariffsDate = tariffsDates[i];
      if (shiftDate.isAfter(tariffsDate) || _isSameDay(shiftDate, tariffsDate)) {
        break;
      }
      bidInd--;
    }
    final int bidRow = fStartBidRow + bidInd;
    final String work = stringIndex(colInd: col, rowInd: row);
    final String bid = stringIndexFixed(colInd: col, rowInd: bidRow);
    list.add('$bid*$work');
  }
  return list.join('+');
}

bool _isSameDay(DateTime a, DateTime b) => 
  a.year == b.year && a.month == b.month && a.day == b.day;


// ------------------------- SheetPenalties -------------------------

void _fillOutSheetPenalties({
  required Sheet sheet,
  required LamodaPenalties lamodaPenalties,
  required Map<int, LmColumn> columns,
}){
  // ширина столбцов примерно
  sheet.setColumnWidth(oPnDate, 35);
  sheet.setColumnWidth(oPnLogin, 25);
  sheet.setColumnWidth(oPnType, 50);
  sheet.setColumnWidth(oPnCost, 25);
  sheet.setColumnWidth(oPnTotal, 20);
  sheet.setColumnWidth(oPnWithheld, 20);

  // заголовок
  for(final MapEntry<int, LmColumn> el in columns.entries){
    sheet.updateCell(CellIndex.indexByColumnRow(
        columnIndex: el.key,
        rowIndex: oPnHeaderRow), 
      TextCellValue(el.value.name),
      cellStyle: CellStyle(
        textWrapping: TextWrapping.WrapText,
      ),
    );
  }

  final List<ShiftTime> dates = lamodaPenalties.keys.toList();
  dates.sort();

  int row = oPnStartRow;

  // строки штрафов (дата, логин, вид итд)
  for (final ShiftTime shiftTime in dates) {
    final WorkerPenalties? workerPenalties = lamodaPenalties[shiftTime];
    if (workerPenalties != null) {
      final List<String> logins = workerPenalties.keys.toList();
      logins.sort();

      for (final String login in logins) {
        final Penalties? penalties = workerPenalties[login];
        if (penalties != null) {
          final List<String> types = penalties.keys.toList();
          types.sort();

          for (final String type in types) {
            final AmountPrice? amountPrice = penalties[type];
            if (amountPrice != null) {
              _fillOutPenaltiesRow(
                sheet: sheet,
                row: row++,
                shiftTime: shiftTime,
                login: login,
                type: type,
                amountPrice: amountPrice,
              );
            }
          }
        }
      }
    }
  }
}

void _fillOutPenaltiesRow({
  required Sheet sheet,
  required int row,
  required ShiftTime shiftTime,
  required String login,
  required String type,
  required AmountPrice amountPrice,
}) {
  // дата
  sheet.updateCell(CellIndex.indexByColumnRow(
      columnIndex: oPnDate,
      rowIndex: row), 
    DateCellValue.fromDateTime(shiftTime.date),
    cellStyle: CellStyle(numberFormat: NumFormat.custom(formatCode: dateFormat2)),
  );

  // логин
  sheet.updateCell(CellIndex.indexByColumnRow(
      columnIndex: oPnLogin,
      rowIndex: row), 
    TextCellValue(login),
  );

  // вид
  sheet.updateCell(CellIndex.indexByColumnRow(
      columnIndex: oPnType,
      rowIndex: row), 
    TextCellValue(type),
  );

  // кол-во
  sheet.updateCell(CellIndex.indexByColumnRow(
      columnIndex: oPnQuantity,
      rowIndex: row), 
    IntCellValue(amountPrice.amount),
  );

  // стоимость
  sheet.updateCell(CellIndex.indexByColumnRow(
      columnIndex: oPnCost,
      rowIndex: row), 
    DoubleCellValue(amountPrice.price ?? 0),
    cellStyle: CellStyle(
      backgroundColorHex: ExcelColor.fromHexString(green02),
    ),
  );

  final String amountIndex = stringIndex(
    colInd: oPnQuantity, 
    rowInd: row,
  );

  final String priceIndex = stringIndex(
    colInd: oPnCost, 
    rowInd: row,
  );

  // итого
  sheet.updateCell(CellIndex.indexByColumnRow(
      columnIndex: oPnTotal,
      rowIndex: row), 
    FormulaCellValue('$amountIndex*$priceIndex'),
    cellStyle: CellStyle(
      backgroundColorHex: ExcelColor.fromHexString(green02),
    ),
  );
}

// ------------------------- SheetPenaltiesFromComp -------------------------

void _fillOutSheetPenaltiesFC({
  required Sheet sheet,
  required Map<int, LmColumn> columns,
}) {
  // ширина столбцов примерно
  sheet.setColumnWidth(pfcSurname, 25);
  sheet.setColumnWidth(pfcNote, 35);
  sheet.setColumnWidth(pfcDateOfRemoval, 20);

  // заголовок
  for(final MapEntry<int, LmColumn> el in columns.entries){
    sheet.updateCell(CellIndex.indexByColumnRow(
        columnIndex: el.key,
        rowIndex: pfcHeaderRow), 
      TextCellValue(el.value.name),
    );
  }
}

// ------------------------- SheetAdvances -------------------------

void _fillOutSheetAdvances({
  required Sheet sheet,
  required Map<int, LmColumn> columns,
}) {
  // ширина столбцов примерно
  sheet.setColumnWidth(adSurname, 25);
  sheet.setColumnWidth(adRecipient, 25);

  // заголовок
  for(final MapEntry<int, LmColumn> el in columns.entries){
    sheet.updateCell(CellIndex.indexByColumnRow(
        columnIndex: el.key,
        rowIndex: adHeaderRow), 
      TextCellValue(el.value.name),
    );
  }
}

// ------------------------- SheetExpenses -------------------------

void _fillOutSheetExpenses({
  required Sheet sheet,
  required Map<int, LmColumn> columns,
}) {
  // ширина столбцов примерно
  sheet.setColumnWidth(exTypeOfExpense, 25);
  sheet.setColumnWidth(exPaymentMethod, 25);

  // заголовок
  for(final MapEntry<int, LmColumn> el in columns.entries){
    sheet.updateCell(CellIndex.indexByColumnRow(
        columnIndex: el.key,
        rowIndex: exHeaderRow), 
      TextCellValue(el.value.name),
    );
  }
}
