import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'historial_medico_page_model.dart';
export 'historial_medico_page_model.dart';
import '../mis_mascotas_page/mis_mascotas_page_widget.dart' show _BottomNav;

class HistorialMedicoPageWidget extends StatefulWidget {
  const HistorialMedicoPageWidget({super.key});
  static String routeName = 'HistorialMedicoPage';
  static String routePath = '/historialMedico';
  @override State<HistorialMedicoPageWidget> createState() => _HistorialMedicoPageWidgetState();
}

class _HistorialMedicoPageWidgetState extends State<HistorialMedicoPageWidget> {
  late HistorialMedicoPageModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();
  @override void initState() { super.initState(); _model = createModel(context, () => HistorialMedicoPageModel()); }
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
          Text('Historial Médico', style: theme.titleLarge.override(fontFamily: 'Poppins', color: Colors.white)),
          Text('Timeline de consultas y diagnósticos', style: theme.bodySmall.override(fontFamily: 'Poppins', color: Colors.white70)),
        ]),
      ),
      body: _model.buildBody(context, theme, () => setState(() {})),
      bottomNavigationBar: -1 >= 0 ? _BottomNav(currentIndex: -1, theme: theme) : null,
    );
  }
}
