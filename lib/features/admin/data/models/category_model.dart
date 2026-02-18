import '../../domain/entities/category.dart';

class CategoryModel extends Category {
  const CategoryModel({
    required super.id,
    required super.catName,
    super.catDesc,
    super.catImage,
    super.seqNum,
    super.deptId,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'] as int,
      catName: json['cat_name'] as String,
      catDesc: json['cat_desc'] as String?,
      catImage: json['cat_image'] as String?,
      seqNum: json['seq_num'] as int? ?? 0,
      deptId: json['dept_id'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {'cat_name': catName, 'cat_desc': catDesc, 'cat_image': catImage, 'seq_num': seqNum, 'dept_id': deptId};
  }
}
