import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'mapa_vets_page_model.dart';
export 'mapa_vets_page_model.dart';
import '../mis_mascotas_page/mis_mascotas_page_widget.dart' show _BottomNav;

class MapaVetsPageWidget extends StatefulWidget {
  const MapaVetsPageWidget({super.key});
  static String routeName = 'MapaVetsPage';
  static String routePath = '/mapaVets';
  @override State<MapaVetsPageWidget> createState() => _MapaVetsPageWidgetState();
}

class _MapaVetsPageWidgetState extends State<MapaVetsPageWidget> {
  late MapaVetsPageModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();
  @override void initState() { super.initState(); _model = createModel(context, () => MapaVetsPageModel()); }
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
          Text('Veterinarias Cercanas', style: theme.titleLarge.override(fontFamily: 'Poppins', color: Colors.white)),
          Text('Encuentra ayuda para tu mascota', style: theme.bodySmall.override(fontFamily: 'Poppins', color: Colors.white70)),
        ]),
      ),
      body: _model.buildBody(context, theme, () => setState(() {})),
      bottomNavigationBar: 3 >= 0 ? _BottomNav(currentIndex: 3, theme: theme) : null,
    );
  }
}
