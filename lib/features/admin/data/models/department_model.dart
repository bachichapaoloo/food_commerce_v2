import '../../domain/entities/department.dart';

class DepartmentModel extends Department {
  const DepartmentModel({
    required super.id,
    required super.deptName,
    super.deptDesc,
    super.deptImage,
    super.seqNum,
    super.isVatable,
  });

  factory DepartmentModel.fromJson(Map<String, dynamic> json) {
    return DepartmentModel(
      id: json['id'] as int,
      deptName: json['dept_name'] as String,
      deptDesc: json['dept_desc'] as String?,
      deptImage: json['dept_image'] as String?,
      seqNum: json['seq_num'] as int? ?? 0,
      isVatable: json['is_vatable'] as bool? ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      // 'id': id, // Usually excluded for creation if auto-increment
      'dept_name': deptName,
      'dept_desc': deptDesc,
      'dept_image': deptImage,
      'seq_num': seqNum,
      'is_vatable': isVatable,
    };
  }
}
