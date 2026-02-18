import 'package:equatable/equatable.dart';

class Item extends Equatable {
  final int id;
  final String? barcode;
  final String itemCode;
  final String itemDesc;
  final String? itemDetails;
  final String? labelName;
  final bool isLabelSameWithReceipt;
  final bool itemStatus;
  final String printDesc;
  final int? categoryId;
  final int? deptId;
  final double costPrice;
  final double? markUp;
  final double price;
  final double? price1;
  final double? price2;
  final double? price3;
  final double? price4;
  final double? price5;
  final double? convQty;
  final DateTime? dTranDate;
  final DateTime? dateChange;
  final double? discAmt;
  final String? assignedPrinter;
  final bool discExempt;
  final bool nonVat;
  final bool isCombo;
  final String? dispImage;

  const Item({
    required this.id,
    this.barcode,
    required this.itemCode,
    required this.itemDesc,
    this.itemDetails,
    this.labelName,
    this.isLabelSameWithReceipt = true,
    this.itemStatus = true,
    required this.printDesc,
    this.categoryId,
    this.deptId,
    required this.costPrice,
    this.markUp,
    required this.price,
    this.price1,
    this.price2,
    this.price3,
    this.price4,
    this.price5,
    this.convQty = 1.0,
    this.dTranDate,
    this.dateChange,
    this.discAmt = 0.0,
    this.assignedPrinter,
    this.discExempt = false,
    this.nonVat = false,
    this.isCombo = false,
    this.dispImage,
  });

  @override
  List<Object?> get props => [
    id,
    barcode,
    itemCode,
    itemDesc,
    itemDetails,
    labelName,
    isLabelSameWithReceipt,
    itemStatus,
    printDesc,
    categoryId,
    deptId,
    costPrice,
    markUp,
    price,
    price1,
    price2,
    price3,
    price4,
    price5,
    convQty,
    dTranDate,
    dateChange,
    discAmt,
    assignedPrinter,
    discExempt,
    nonVat,
    isCombo,
    dispImage,
  ];
}
