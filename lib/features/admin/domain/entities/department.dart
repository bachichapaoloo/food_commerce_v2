import 'package:equatable/equatable.dart';

class Department extends Equatable {
  final int id;
  final String deptName;
  final String? deptDesc;
  final String? deptImage;
  final int seqNum;
  final bool isVatable;
  final bool status; // Keeping status for compatibility or removing if redundant? default to true
  // final DateTime? createdAt;
  // final DateTime? updatedAt;

  const Department({
    required this.id,
    required this.deptName,
    this.deptDesc,
    this.deptImage,
    this.seqNum = 0,
    this.isVatable = true,
    this.status = true,
  });

  @override
  List<Object?> get props => [id, deptName, deptDesc, deptImage, seqNum, isVatable, status];
}
