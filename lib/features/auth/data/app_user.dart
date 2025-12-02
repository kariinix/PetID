import 'package:cloud_firestore/cloud_firestore.dart';

class AppUser {
  final String id;
  final String email;
  final String firstName;
  final String lastName;
  final int checksThisMonth;
  final DateTime createdAt;

  const AppUser({
    required this.id,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.checksThisMonth,
    required this.createdAt,
  });

  AppUser copyWith({
    String? email,
    String? firstName,
    String? lastName,
    int? checksThisMonth,
    DateTime? createdAt,
  }) {
    return AppUser(
      id: id,
      email: email ?? this.email,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      checksThisMonth: checksThisMonth ?? this.checksThisMonth,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'email': email,
      'firstName': firstName,
      'lastName': lastName,
      'checksThisMonth': checksThisMonth,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  factory AppUser.fromFirestore(
      String id,
      Map<String, dynamic> data,
      ) {
    return AppUser(
      id: id,
      email: data['email'] as String? ?? '',
      firstName: data['firstName'] as String? ?? '',
      lastName: data['lastName'] as String? ?? '',
      checksThisMonth:
      (data['checksThisMonth'] as num?)?.toInt() ?? 0,
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ??
          DateTime.fromMillisecondsSinceEpoch(0),
    );
  }
}
