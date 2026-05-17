import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'mis_mascotas_page_model.dart';
export 'mis_mascotas_page_model.dart';

class MisMascotasPageWidget extends StatefulWidget {
  const MisMascotasPageWidget({super.key});
  static String routeName = 'MisMascotasPage';
  static String routePath = '/misMascotas';

  @override
  State<MisMascotasPageWidget> createState() => _MisMascotasPageWidgetState();
}

class _MisMascotasPageWidgetState extends State<MisMascotasPageWidget> {
  late MisMascotasPageModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => MisMascotasPageModel());
    _model.searchController = TextEditingController();
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);
    final pets = _model.filteredPets;

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: theme.primaryBackground,
        appBar: AppBar(
          backgroundColor: theme.primary,
          elevation: 0,
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Mis Mascotas', style: theme.titleLarge.override(fontFamily: 'Poppins', color: Colors.white)),
              Text('Gestiona el cuidado de tus compañeros',
                  style: theme.bodySmall.override(fontFamily: 'Poppins', color: Colors.white70)),
            ],
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.notifications_outlined, color: Colors.white),
              onPressed: () => context.go('/notificaciones'),
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          backgroundColor: theme.primary,
          onPressed: () => context.go('/detalleMascota'),
          child: const Icon(Icons.add, color: Colors.white),
        ),
        body: Column(
          children: [
            // ── Búsqueda + SOS ────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // Search
                  TextFormField(
                    controller: _model.searchController,
                    onChanged: (v) => setState(() => _model.searchQuery = v),
                    style: theme.bodyMedium,
                    decoration: InputDecoration(
                      hintText: 'Buscar',
                      hintStyle: theme.bodyMedium.override(fontFamily: 'Poppins', color: theme.secondaryText),
                      prefixIcon: Icon(Icons.search, color: theme.secondaryText),
                      filled: true,
                      fillColor: Colors.white,
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: theme.alternate),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: theme.primary, width: 2),
                      ),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    ),
                  ),
                  const SizedBox(height: 12),
                  // SOS Button
                  _SOSButton(onTap: () => _model.showSOSDialog(context)),
                ],
              ),
            ),
            // ── Lista de mascotas ─────────────────────────────────────────
            Expanded(
              child: pets.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text('🐾', style: TextStyle(fontSize: 48)),
                          const SizedBox(height: 12),
                          Text('No se encontraron mascotas',
                              style: theme.bodyMedium.override(fontFamily: 'Poppins', color: theme.secondaryText)),
                        ],
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: pets.length,
                      itemBuilder: (_, i) => _PetCard(
                        pet: pets[i],
                        theme: theme,
                        onTap: () => context.go('/detalleMascota'),
                      ),
                    ),
            ),
          ],
        ),
        // ── Bottom Navigation ─────────────────────────────────────────────
        bottomNavigationBar: _BottomNav(currentIndex: 0, theme: theme),
      ),
    );
  }
}

// ── SOS Button ────────────────────────────────────────────────────────────────
class _SOSButton extends StatelessWidget {
  final VoidCallback onTap;
  const _SOSButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: const Color(0xFFD32F2F),
          borderRadius: BorderRadius.circular(12),
          boxShadow: [BoxShadow(color: const Color(0xFFD32F2F).withOpacity(0.35), blurRadius: 10, offset: const Offset(0, 4))],
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.warning_amber_rounded, color: Colors.white, size: 20),
            SizedBox(width: 8),
            Text('SOS EMERGENCIA', style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w700, letterSpacing: 1)),
          ],
        ),
      ),
    );
  }
}

// ── Pet Card ──────────────────────────────────────────────────────────────────
class _PetCard extends StatelessWidget {
  final PetItem pet;
  final FlutterFlowTheme theme;
  final VoidCallback onTap;
  const _PetCard({required this.pet, required this.theme, required this.onTap});

  Color get dotColor {
    switch (pet.statusColor) {
      case 'green': return const Color(0xFF22C55E);
      case 'yellow': return const Color(0xFFF59E0B);
      case 'red': return const Color(0xFFEF4444);
      default: return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: theme.alternate.withOpacity(0.5)),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8, offset: const Offset(0, 2))],
        ),
        child: Row(
          children: [
            Container(
              width: 50, height: 50,
              decoration: BoxDecoration(color: theme.primaryBackground, borderRadius: BorderRadius.circular(12), border: Border.all(color: theme.alternate)),
              child: Center(child: Text(pet.type == 'dog' ? '🐶' : '🐱', style: const TextStyle(fontSize: 26))),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(pet.name, style: theme.titleMedium.override(fontFamily: 'Poppins', color: theme.primaryText, fontWeight: FontWeight.w600)),
                  Text(pet.breed, style: theme.bodySmall.override(fontFamily: 'Poppins', color: theme.secondaryText)),
                ],
              ),
            ),
            Container(width: 10, height: 10, decoration: BoxDecoration(color: dotColor, shape: BoxShape.circle)),
          ],
        ),
      ),
    );
  }
}

// ── Bottom Navigation Bar ─────────────────────────────────────────────────────
class _BottomNav extends StatelessWidget {
  final int currentIndex;
  final FlutterFlowTheme theme;
  const _BottomNav({required this.currentIndex, required this.theme});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, -2))],
      ),
      child: BottomNavigationBar(
        currentIndex: currentIndex,
        selectedItemColor: theme.primary,
        unselectedItemColor: theme.secondaryText,
        backgroundColor: Colors.white,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
        onTap: (i) {
          switch (i) {
            case 0: context.go('/misMascotas'); break;
            case 1: context.go('/eventos'); break;
            case 2: context.go('/stats'); break;
            case 3: context.go('/mapaVets'); break;
            case 4: context.go('/perfil'); break;
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), activeIcon: Icon(Icons.home), label: 'Inicio'),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_month_outlined), activeIcon: Icon(Icons.calendar_month), label: 'Eventos'),
          BottomNavigationBarItem(icon: Icon(Icons.bar_chart_outlined), activeIcon: Icon(Icons.bar_chart), label: 'Stats'),
          BottomNavigationBarItem(icon: Icon(Icons.map_outlined), activeIcon: Icon(Icons.map), label: 'Vets'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), activeIcon: Icon(Icons.person), label: 'Perfil'),
        ],
      ),
    );
  }
}
