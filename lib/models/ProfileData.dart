import 'package:flutter/material.dart';

class Profiledata {
  final String name;
  final String email;
  final String phone;
  final bool isEditable;

  Profiledata({
    required this.name,
    required this.email,
    this.isEditable = false,
    required this.phone,
  });
}
