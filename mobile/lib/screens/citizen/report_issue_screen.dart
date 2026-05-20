import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:provider/provider.dart';
import '../../providers/report_provider.dart';
import '../../providers/language_provider.dart';

class ReportIssueScreen extends StatefulWidget {
  const ReportIssueScreen({super.key});

  @override
  State<ReportIssueScreen> createState() => _ReportIssueScreenState();
}

class _ReportIssueScreenState extends State<ReportIssueScreen> {
  String _selectedType = '';
  final _addressController = TextEditingController();
  final _descriptionController = TextEditingController();
  bool _isLocating = false;
  File? _image;
  final _picker = ImagePicker();

  Future<void> _pickImage() async {
    final XFile? pickedFile = await _picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 70, // Compresser un peu pour le backend
    );

    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
    }
  }

  final List<Map<String, dynamic>> _issueTypes = [
    {'id': '1', 'label': 'Débordement', 'icon': Icons.delete_outline},
    {'id': '2', 'label': 'Décharge sauvage', 'icon': Icons.block},
    {'id': '3', 'label': 'Bac cassé', 'icon': Icons.build_outlined},
    {'id': '4', 'label': 'Odeurs', 'icon': Icons.air},
  ];

  void _handleSubmit() {
    final lang = context.read<LanguageProvider>();
    if (_image == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(lang.translate('mandatory'))),
      );
      return;
    }
    if (_selectedType.isEmpty || _addressController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Veuillez remplir tous les champs.')),
      );
      return;
    }

    // Créer le nouveau signalement
    final newReport = Report(
      id: DateTime.now().toString(),
      type: _selectedType,
      address: _addressController.text,
      description: _descriptionController.text,
      image: _image,
      date: DateTime.now(),
    );

    // Sauvegarder dans le provider
    context.read<ReportProvider>().addReport(newReport);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        title: const Text('Signalement Envoyé !', style: TextStyle(fontWeight: FontWeight.w900)),
        content: const Text(
          'Votre signalement est enregistré et visible dans "Mes Signalements".'
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context); // Close dialog
              Navigator.pop(context); // Go back
            },
            child: const Text('Super !', style: TextStyle(color: Color(0xFF1D9E75), fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Future<void> _handleGetLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    setState(() => _isLocating = true);

    try {
      // Vérifier si le service de localisation est activé
      serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Veuillez activer la localisation (GPS) sur votre téléphone.')),
          );
        }
        setState(() => _isLocating = false);
        return;
      }

      permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Permission de localisation refusée.')),
            );
          }
          setState(() => _isLocating = false);
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('La permission est refusée de façon permanente. Veuillez l\'activer dans les réglages.')),
          );
        }
        setState(() => _isLocating = false);
        return;
      }

      // Récupérer la position actuelle
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high
      );

      // Transformer les coordonnées en adresse (Reverse Geocoding)
      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      if (placemarks.isNotEmpty && mounted) {
        Placemark place = placemarks[0];
        setState(() {
          _addressController.text = "${place.street}, ${place.locality}, ${place.country}";
          _isLocating = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Localisation mise à jour !')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erreur : ${e.toString()}')),
        );
      }
      setState(() => _isLocating = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final lang = context.watch<LanguageProvider>();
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
        title: Text(lang.translate('report_title'), style: const TextStyle(color: Color(0xFF1F2937), fontWeight: FontWeight.w900)),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(color: Colors.grey[50], height: 1),
        ),
      ),
      body: Directionality(
        textDirection: lang.isRTL ? TextDirection.rtl : TextDirection.ltr,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(25),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(lang.translate('photo_proof'), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
              const SizedBox(height: 15),
              GestureDetector(
                onTap: _pickImage,
                child: Container(
                  width: double.infinity,
                  height: 200,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF0FDF4),
                    borderRadius: BorderRadius.circular(40),
                    border: Border.all(color: const Color(0xFF1D9E75).withOpacity(0.2), style: BorderStyle.solid),
                    image: _image != null 
                      ? DecorationImage(image: FileImage(_image!), fit: BoxFit.cover)
                      : null,
                  ),
                  child: _image == null ? Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(15),
                        decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                        child: const Icon(Icons.camera_alt, color: Color(0xFF1D9E75), size: 35),
                      ),
                      const SizedBox(height: 10),
                      Text(lang.translate('take_photo'), style: const TextStyle(color: Color(0xFF1D9E75), fontWeight: FontWeight.bold)),
                      Text(lang.translate('mandatory'), style: const TextStyle(color: Colors.grey, fontSize: 12)),
                    ],
                  ) : Align(
                    alignment: Alignment.topRight,
                    child: Padding(
                      padding: const EdgeInsets.all(15),
                      child: CircleAvatar(
                        backgroundColor: Colors.black54,
                        child: IconButton(
                          icon: const Icon(Icons.close, color: Colors.white),
                          onPressed: () => setState(() => _image = null),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 35),
              Text(lang.translate('issue_type'), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
              const SizedBox(height: 15),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: _issueTypes.map((type) => _buildTypeChip(type)).toList(),
              ),
              const SizedBox(height: 35),
              Text(lang.translate('location'), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
              const SizedBox(height: 15),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.grey[50],
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: Colors.grey[100]!),
                ),
                child: Column(
                  children: [
                    TextField(
                      controller: _addressController,
                      decoration: InputDecoration(
                        hintText: lang.translate('address_hint'),
                        prefixIcon: const Icon(Icons.location_on, color: Color(0xFF1D9E75)),
                        border: InputBorder.none,
                      ),
                    ),
                    const Divider(),
                    Row(
                      children: [
                        Expanded(
                          child: TextButton.icon(
                            onPressed: _handleGetLocation,
                            icon: _isLocating 
                              ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Color(0xFF1D9E75)))
                              : const Icon(Icons.my_location, size: 20),
                            label: Text(lang.translate('my_location'), style: const TextStyle(fontWeight: FontWeight.bold)),
                            style: TextButton.styleFrom(
                              foregroundColor: const Color(0xFF1D9E75),
                              backgroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15), side: BorderSide(color: Colors.grey[200]!)),
                            ),
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
              const SizedBox(height: 35),
              Text(lang.translate('description'), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
              const SizedBox(height: 15),
              TextField(
                controller: _descriptionController,
                maxLines: 4,
                decoration: InputDecoration(
                  hintText: lang.translate('desc_hint'),
                  filled: true,
                  fillColor: Colors.grey[50],
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(30), borderSide: BorderSide(color: Colors.grey[100]!)),
                  enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(30), borderSide: BorderSide(color: Colors.grey[100]!)),
                  contentPadding: const EdgeInsets.all(20),
                ),
              ),
              const SizedBox(height: 40),
              SizedBox(
                width: double.infinity,
                height: 65,
                child: ElevatedButton.icon(
                  onPressed: _handleSubmit,
                  icon: const Icon(Icons.send_rounded, color: Colors.white),
                  label: Text(lang.translate('send_report'), style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w900)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1D9E75),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    elevation: 5,
                    shadowColor: const Color(0xFF1D9E75).withOpacity(0.4),
                  ),
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTypeChip(Map<String, dynamic> type) {
    bool isSelected = _selectedType == type['label'];
    return GestureDetector(
      onTap: () => setState(() => _selectedType = type['label']),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF1D9E75) : Colors.grey[50],
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: isSelected ? const Color(0xFF1D9E75) : Colors.grey[100]!),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(type['icon'], color: isSelected ? Colors.white : const Color(0xFF1D9E75), size: 20),
            const SizedBox(width: 8),
            Text(
              type['label'],
              style: TextStyle(color: isSelected ? Colors.white : Colors.grey[600], fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
