// --- input file
// -- Salary sheet
const String salarySheet = 'Salary';
// - columns
const int saProcess = 0;
const int saLogin = 1;
const int saStartColumn = 3;
// - rows
const int saHeaderRow = 0;
const int saStartRow = 1;
// -- NTT sheet
const String nttSheet = 'NTT';
const String nttHeader = 'NTT';
const String nttOperations = 'NTT operations';
// - columns
const int ntLogin = 2;
const int ntStartColumn = 3;
// - rows
const int ntHeaderRow = 0;
const int ntStartRow = 1;

const String fc2Prefix = 'FC2_';


// --- output file
// -- from sheet
// - columns
const int fDate = 0;
const int fShift = 1;
const int fFullName = 2;
const int fLogin = 3;
const int fStatus = 4;
const int fStartDateColumn = 5;
const int fSmzOrGph = 6;
const int fFixed4000Until = 7;
const int fIncreasedRate = 8;
const int fStartWorks = 9;
// offsets after workNames
const int fTotalNumberPeeps = 0;
const int fPeepsWithoutNtt = 1;
const int fAccruedForTraining = 2;
const int fAccruedPerShiftBasedOnNumberOfPeeps = 3;
const int fAccruedForeman = 4;
const int fNumberOfPeopleAdditionally = 5;
const int fAmountOfAdditionalPayment = 6;
const int fPercentageOfProductivity = 7;
const int fBonusPayment = 8;
const int fFixed4000For5Days = 9;
const int fTotalAccrued = 10;
const int fFinesDeducted = 11;
const int fAccommodationDeducted = 12;
const int fFootwearClothingDeducted = 13;
const int fAdvances = 14;
const int fVermeAccrued = 15;
const int fAdditionalPayments = 16;
const int fTotalPayable = 17;
const int fTotalPayableIncludingTax = 18;
const int fRecipient = 19;
const int fRegistry = 20;
const int fPaymentDate = 21;
// - rows
const int fHeaderRow = 0;
const int fStartBidRow = 1;


// -- employee details sheet
// - columns
const int edLogin = 0;
const int edFullName = 1;
const int edStatus = 2;
const int edStartDateOfWork = 3;
const int edSmzOrGph = 4;
const int edNotFilledIn = 5;
// - rows
const int edHeaderRow = 0;
const int edStartRow = 1;


// --- tariffs file && basic tariffs sheet
// - columns
const int trCoeffName = 0;
const int trCoeffVal = 1;
const int trWorks = 0;
const int trStartColumn = 2;
// - rows
const int trCoeffWages = 0;
const int trCoeffWages2months = 1;
const int trDateRow = 2;
const int trHeaderRow = 3;
const int trStartRow = 4;
// - rows offsets
const int trNttOffset = 2; // не меньше двух чтоб влез NTT заголовок 


// -- mistakes sheet
const String mistakesSheet = 'Mistakes';
const String mistDay = 'День';
// - columns
const int mistData = 1;
const int mistDayNight = 3;
const int mistLogin = 5;
const int mistDescr = 8;
const int mistAamount = 12;
// - rows
const int mistStartRow = 1;


// -- (in) penalties sheet
// - columns
const int iPnDescription = 1;
const int iPnPrice = 2;
// - rows
const int iPnStartRow = 0;


// -- (out) penalties sheet
// - columns
const int oPnDate = 0;
const int oPnLogin = 1;
const int oPnType = 2;
const int oPnQuantity = 3;
const int oPnCost = 4;
const int oPnTotal = 5;
const int oPnWithheld = 6;
// - rows
const int oPnHeaderRow = 0;
const int oPnStartRow = 1;


// -- penalties from company sheet
// - columns
const int pfcDate = 0;
const int pfcSurname = 1;
const int pfcAmount = 2;
const int pfcNote = 3;
const int pfcDateOfRemoval = 4;
// - rows
const int pfcHeaderRow = 0;


// -- advances sheet
// - columns
const int adDate = 0;
const int adSurname = 1;
const int adAmount = 2;
const int adRecipient = 3;
const int adRemainder = 4;
const int adWithdrawn = 5;
const int adRegistry = 6;
// - rows
const int adHeaderRow = 0;


// -- expenses sheet
// - columns
const int exTypeOfExpense = 0;
const int exAmount = 1;
const int exPaymentMethod = 2;
// - rows
const int exMonthRow = 0;
const int exHeaderRow = 1;


const String dateFormat = 'dd/MM/yy';
const String dateFormat2 = 'dd.MM.yyyy';

// colors
const String blue01 =   '#E1F8FC';
const String blue02 =   '#C2F2FB';
const String blue03 =   '#006AFF';
const String green01 =  '#BAD8AE';
const String green02 =  '#DCEBD6';
const String lilac01 =  '#DCD6EB';
const String lilac02 =  '#B9AFD9';
const String orange =   '#FFC200';
const String pink =     '#FEA7BF';
const String yellow01 = '#F9DF9B';
const String yellow02 = '#FFDB61';
const String yellow03 = '#FFFB00';
const String yellow04 = '#FDE7D1';

const String picksFilePrefix = 'picksLamoda';
const String tariffsFilePrefix = 'tariffsLamoda';
const String employeesFilePrefix = 'employeesLamoda';