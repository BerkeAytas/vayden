import 'package:isar/isar.dart';
import 'package:flutter/material.dart';

part 'medication.g.dart';

@collection
class Medication {
  Id isarId = Isar.autoIncrement;

  @Index()
  final String id;
  final String name;
  final String? dosage;
  final String time;
  final bool isTakenToday;
  final bool repeatDaily;
  final DateTime createdAt;

  Medication({
    required this.id,
    required this.name,
    this.dosage,
    required this.time,
    this.isTakenToday = false,
    this.repeatDaily = true,
    required this.createdAt,
  });

  Medication copyWith({
    String? id,
    String? name,
    String? dosage,
    String? time,
    bool? isTakenToday,
    bool? repeatDaily,
    DateTime? createdAt,
  }) {
    return Medication(
      id: id ?? this.id,
      name: name ?? this.name,
      dosage: dosage ?? this.dosage,
      time: time ?? this.time,
      isTakenToday: isTakenToday ?? this.isTakenToday,
      repeatDaily: repeatDaily ?? this.repeatDaily,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
