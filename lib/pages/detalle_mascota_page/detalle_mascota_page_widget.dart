import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'detalle_mascota_page_model.dart';
export 'detalle_mascota_page_model.dart';
import '../mis_mascotas_page/mis_mascotas_page_widget.dart' show _BottomNav;

class DetalleMascotaPageWidget extends StatefulWidget {
  const DetalleMascotaPageWidget({super.key});
  static String routeName = 'DetalleMascotaPage';
  static String routePath = '/detalleMascota';
  @override State<DetalleMascotaPageWidget> createState() => _DetalleMascotaPageWidgetState();
}

class _DetalleMascotaPageWidgetState extends State<DetalleMascotaPageWidget> {
  late DetalleMascotaPageModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();
  @override void initState() { super.initState(); _model = createModel(context, () => DetalleMascotaPageModel()); }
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
          Text('Detalle de Mascota', style: theme.titleLarge.override(fontFamily: 'Poppins', color: Colors.white)),
          Text('Edita los datos de tu mascota', style: theme.bodySmall.override(fontFamily: 'Poppins', color: Colors.white70)),
        ]),
      ),
      body: _model.buildBody(context, theme, () => setState(() {})),
      bottomNavigationBar: -1 >= 0 ? _BottomNav(currentIndex: -1, theme: theme) : null,
    );
  }
}
