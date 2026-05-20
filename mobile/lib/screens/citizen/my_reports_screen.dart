import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart' hide TextDirection;
import '../../providers/report_provider.dart';
import '../../providers/language_provider.dart';

class MyReportsScreen extends StatelessWidget {
  const MyReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final reportProvider = context.watch<ReportProvider>();
    final lang = context.watch<LanguageProvider>();
    final reports = reportProvider.reports;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.chevron_left, color: Color(0xFF1F2937), size: 30),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(lang.translate('my_reports').toUpperCase(), style: const TextStyle(color: Color(0xFF1F2937), fontWeight: FontWeight.w900)),
      ),
      body: Directionality(
        textDirection: lang.isRTL ? TextDirection.rtl : TextDirection.ltr,
        child: reports.isEmpty 
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.camera_enhance_outlined, size: 80, color: Colors.grey[300]),
                  const SizedBox(height: 20),
                  Text("Aucun signalement pour le moment", style: TextStyle(color: Colors.grey[500], fontSize: 16, fontWeight: FontWeight.bold)),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: reports.length,
              itemBuilder: (context, index) {
                final report = reports[index];
                return GestureDetector(
                  onTap: () => _showReportDetails(context, report),
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 20),
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(25),
                      border: Border.all(color: Colors.grey[100]!),
                      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10)],
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 65,
                          height: 65,
                          decoration: BoxDecoration(
                            color: report.statusColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(20),
                            image: report.image != null 
                              ? DecorationImage(image: FileImage(report.image!), fit: BoxFit.cover)
                              : null,
                          ),
                          child: report.image == null ? Icon(Icons.camera_alt, color: report.statusColor) : null,
                        ),
                        const SizedBox(width: 15),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(report.type, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
                              const SizedBox(height: 4),
                              Text(report.address, style: TextStyle(color: Colors.grey[600], fontSize: 12), maxLines: 1, overflow: TextOverflow.ellipsis),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  Text(
                                    DateFormat('dd MMM yyyy').format(report.date), 
                                    style: const TextStyle(color: Colors.grey, fontSize: 11)
                                  ),
                                  const Spacer(),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: report.statusColor.withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Text(
                                      report.status,
                                      style: TextStyle(color: report.statusColor, fontSize: 10, fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      ),
    );
  }

  void _showReportDetails(BuildContext context, Report report) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.85,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
        ),
        child: Column(
          children: [
            const SizedBox(height: 15),
            Container(width: 50, height: 5, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(10))),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(30),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(report.type, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900)),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 6),
                          decoration: BoxDecoration(color: report.statusColor.withOpacity(0.1), borderRadius: BorderRadius.circular(15)),
                          child: Text(report.status, style: TextStyle(color: report.statusColor, fontWeight: FontWeight.bold)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        const Icon(Icons.access_time, size: 16, color: Colors.grey),
                        const SizedBox(width: 5),
                        Text(DateFormat('dd MMMM yyyy à HH:mm').format(report.date), style: const TextStyle(color: Colors.grey)),
                      ],
                    ),
                    const SizedBox(height: 30),
                    if (report.image != null)
                      ClipRRect(
                        borderRadius: BorderRadius.circular(30),
                        child: Image.file(report.image!, width: double.infinity, height: 250, fit: BoxFit.cover),
                      ),
                    const SizedBox(height: 30),
                    const Text('Localisation', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.all(15),
                      decoration: BoxDecoration(color: Colors.grey[50], borderRadius: BorderRadius.circular(20)),
                      child: Row(
                        children: [
                          const Icon(Icons.location_on, color: Color(0xFF1D9E75)),
                          const SizedBox(width: 10),
                          Expanded(child: Text(report.address, style: const TextStyle(fontSize: 14))),
                        ],
                      ),
                    ),
                    const SizedBox(height: 30),
                    const Text('Description', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 10),
                    Text(
                      report.description.isEmpty ? "Aucune description fournie." : report.description,
                      style: TextStyle(color: Colors.grey[700], height: 1.5),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
