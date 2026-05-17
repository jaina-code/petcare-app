import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'perfil_page_model.dart';
export 'perfil_page_model.dart';
import '../mis_mascotas_page/mis_mascotas_page_widget.dart' show _BottomNav;

class PerfilPageWidget extends StatefulWidget {
  const PerfilPageWidget({super.key});
  static String routeName = 'PerfilPage';
  static String routePath = '/perfil';
  @override
  State<PerfilPageWidget> createState() => _PerfilPageWidgetState();
}

class _PerfilPageWidgetState extends State<PerfilPageWidget> {
  late PerfilPageModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();
  @override
  void initState() { super.initState(); _model = createModel(context, () => PerfilPageModel()); }
  @override
  void dispose() { _model.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);
    return Scaffold(
      key: scaffoldKey,
      backgroundColor: theme.primaryBackground,
      appBar: AppBar(backgroundColor: theme.primary, elevation: 0,
        title: Text('Perfil', style: theme.titleLarge.override(fontFamily: 'Poppins', color: Colors.white))),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        // User card
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: theme.alternate.withOpacity(0.5))),
          child: Row(children: [
            Container(width: 64, height: 64,
              decoration: BoxDecoration(color: theme.primary.withOpacity(0.1), shape: BoxShape.circle, border: Border.all(color: theme.primary.withOpacity(0.3), width: 2)),
              child: const Center(child: Icon(Icons.person, size: 32, color: Color(0xFF1565C0)))),
            const SizedBox(width: 16),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Juan Pérez', style: theme.titleLarge.override(fontFamily: 'Poppins', color: theme.primaryText, fontWeight: FontWeight.w700)),
              Text('juan@pereas.com', style: theme.bodySmall.override(fontFamily: 'Poppins', color: theme.secondaryText)),
            ])),
          ]),
        ),
        const SizedBox(height: 16),
        // Stats
        Row(children: [
          _StatCard(value: '4', label: 'Mascotas', theme: theme),
          const SizedBox(width: 10),
          _StatCard(value: '12', label: 'Eventos', theme: theme),
          const SizedBox(width: 10),
          _StatCard(value: '3', label: 'Próximos', theme: theme),
        ]),
        const SizedBox(height: 16),
        // Care level
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: theme.alternate.withOpacity(0.5))),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Nivel de Cuidador', style: theme.labelLarge),
            const SizedBox(height: 10),
            ClipRRect(borderRadius: BorderRadius.circular(4),
              child: const LinearProgressIndicator(value: 0.78, minHeight: 10, backgroundColor: Color(0xFFE5E7EB), valueColor: AlwaysStoppedAnimation(Color(0xFF22C55E)))),
            const SizedBox(height: 6),
            Text('78% — ¡Excelente cuidador!', style: theme.bodySmall),
          ]),
        ),
        const SizedBox(height: 16),
        // Menu
        _MenuTile(icon: Icons.notifications_outlined, label: 'Notificaciones', theme: theme, onTap: () => context.go('/notificaciones')),
        _MenuTile(icon: Icons.shield_outlined, label: 'Privacidad y Seguridad', theme: theme, onTap: () {}),
        _MenuTile(icon: Icons.help_outline, label: 'Ayuda y Soporte', theme: theme, onTap: () {}),
        const SizedBox(height: 12),
        _MenuTile(icon: Icons.edit_outlined, label: 'Editar Perfil', theme: theme, color: theme.primary, onTap: () => context.go('/editarPerfil')),
        _MenuTile(icon: Icons.logout, label: 'Cerrar Sesión', theme: theme, color: theme.error, onTap: () => context.go('/loginPage')),
        const SizedBox(height: 20),
      ]),
      bottomNavigationBar: _BottomNav(currentIndex: 4, theme: theme),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String value, label;
  final FlutterFlowTheme theme;
  const _StatCard({required this.value, required this.label, required this.theme});
  @override
  Widget build(BuildContext context) => Expanded(child: Container(
    padding: const EdgeInsets.symmetric(vertical: 14),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: theme.alternate.withOpacity(0.5))),
    child: Column(children: [
      Text(value, style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: theme.primary)),
      Text(label, style: theme.bodySmall),
    ]),
  ));
}

class _MenuTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final FlutterFlowTheme theme;
  final Color? color;
  final VoidCallback onTap;
  const _MenuTile({required this.icon, required this.label, required this.theme, required this.onTap, this.color});
  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 4),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: theme.alternate.withOpacity(0.4))),
    child: ListTile(
      leading: Icon(icon, size: 20, color: color ?? theme.secondaryText),
      title: Text(label, style: theme.bodyMedium.override(fontFamily: 'Poppins', color: color ?? theme.primaryText, fontWeight: FontWeight.w500)),
      trailing: Icon(Icons.chevron_right, size: 18, color: color ?? theme.secondaryText),
      onTap: onTap,
    ),
  );
}
