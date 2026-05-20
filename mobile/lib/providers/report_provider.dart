import 'package:flutter/material.dart';
import 'dart:io';

class Report {
  final String id;
  final String type;
  final String address;
  final String description;
  final File? image;
  final DateTime date;
  final String status;
  final Color statusColor;

  Report({
    required this.id,
    required this.type,
    required this.address,
    required this.description,
    this.image,
    required this.date,
    this.status = 'En attente',
    this.statusColor = Colors.orange,
  });
}

class ReportProvider with ChangeNotifier {
  final List<Report> _reports = [];

  List<Report> get reports => [..._reports];

  void addReport(Report report) {
    _reports.insert(0, report);
    notifyListeners();
  }
}
