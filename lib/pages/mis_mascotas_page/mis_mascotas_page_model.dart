import '/flutter_flow/flutter_flow_model.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'mis_mascotas_page_widget.dart' show MisMascotasPageWidget;

class PetItem {
  final String id, name, breed, type, statusColor;
  PetItem({required this.id, required this.name, required this.breed, required this.type, required this.statusColor});
}

class MisMascotasPageModel extends FlutterFlowModel<MisMascotasPageWidget> {
  TextEditingController? searchController;
  String searchQuery = '';

  final List<PetItem> _allPets = [
    PetItem(id: '1', name: 'Max', breed: 'Golden Retriever', type: 'dog', statusColor: 'green'),
    PetItem(id: '2', name: 'Luna', breed: 'Gato Persa', type: 'cat', statusColor: 'yellow'),
    PetItem(id: '3', name: 'Rocky', breed: 'Beagle', type: 'dog', statusColor: 'green'),
    PetItem(id: '4', name: 'Mío', breed: 'Gato Siamés', type: 'cat', statusColor: 'red'),
  ];

  List<PetItem> get filteredPets {
    if (searchQuery.isEmpty) return _allPets;
    return _allPets.where((p) =>
      p.name.toLowerCase().contains(searchQuery.toLowerCase()) ||
      p.breed.toLowerCase().contains(searchQuery.toLowerCase())).toList();
  }

  void showSOSDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('🚨 Emergencia SOS'),
        content: const Text('¿Confirmas una emergencia veterinaria?\nSe contactará a servicios de urgencia.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancelar')),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFD32F2F)),
            child: const Text('Confirmar'),
          ),
        ],
      ),
    );
  }

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    searchController?.dispose();
  }
}
