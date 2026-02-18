import 'package:equatable/equatable.dart';

class Category extends Equatable {
  final int id;
  final String catName;
  final String? catDesc;
  final String? catImage;
  final int seqNum;
  final int? deptId;
  final bool status;

  const Category({
    required this.id,
    required this.catName,
    this.catDesc,
    this.catImage,
    this.seqNum = 0,
    this.deptId,
    this.status = true,
  });

  @override
  List<Object?> get props => [id, catName, catDesc, catImage, seqNum, deptId, status];
}
