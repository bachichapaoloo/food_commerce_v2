import 'package:equatable/equatable.dart';

class OptionGroupPreset extends Equatable {
  final int id;
  final String name;
  final DateTime? createdAt;

  const OptionGroupPreset({required this.id, required this.name, this.createdAt});

  @override
  List<Object?> get props => [id, name, createdAt];
}
