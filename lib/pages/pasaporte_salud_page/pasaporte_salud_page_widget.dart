import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'pasaporte_salud_page_model.dart';
export 'pasaporte_salud_page_model.dart';
import '../mis_mascotas_page/mis_mascotas_page_widget.dart' show _BottomNav;

class PasaporteSaludPageWidget extends StatefulWidget {
  const PasaporteSaludPageWidget({super.key});
  static String routeName = 'PasaporteSaludPage';
  static String routePath = '/pasaporteSalud';
  @override State<PasaporteSaludPageWidget> createState() => _PasaporteSaludPageWidgetState();
}

class _PasaporteSaludPageWidgetState extends State<PasaporteSaludPageWidget> {
  late PasaporteSaludPageModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();
  @override void initState() { super.initState(); _model = createModel(context, () => PasaporteSaludPageModel()); }
  @override void dispose() { _model.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);
    return Scaffold(
      key: scaffoldKey,
      backgroundColor: theme.primaryBackground,
      appBar: AppBar(
        backgroundColor: theme.primary, elevation: 0,
        leading: IconButton(icon: const Icon(Icons.arrow_back, color: Colors.white), onPressed: () => context.pop()),
        title: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Pasaporte de Salud', style: theme.titleLarge.override(fontFamily: 'Poppins', color: Colors.white)),
          Text('Historial de vacunas y tratamientos', style: theme.bodySmall.override(fontFamily: 'Poppins', color: Colors.white70)),
        ]),
      ),
      body: _model.buildBody(context, theme, () => setState(() {})),
      bottomNavigationBar: -1 >= 0 ? _BottomNav(currentIndex: -1, theme: theme) : null,
    );
  }
}
