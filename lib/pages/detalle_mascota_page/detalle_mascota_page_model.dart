import '/flutter_flow/flutter_flow_model.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'detalle_mascota_page_widget.dart' show DetalleMascotaPageWidget;

class DetalleMascotaPageModel extends FlutterFlowModel<DetalleMascotaPageWidget> {
  @override void initState(BuildContext context) {}
  @override void dispose() {}
  Widget buildBody(BuildContext context, FlutterFlowTheme theme, VoidCallback refresh) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Text('Detalle de Mascota', style: theme.headlineMedium),
          const SizedBox(height: 12),
          Text('Edita los datos de tu mascota', style: theme.bodyMedium.override(fontFamily: 'Poppins', color: theme.secondaryText), textAlign: TextAlign.center),
          const SizedBox(height: 24),
          FFButtonWidget(
            onPressed: () => context.pop(),
            text: 'Regresar',
            options: FFButtonOptions(
              width: 160, height: 48,
              color: theme.primary,
              textStyle: theme.titleSmall,
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ]),
      ),
    );
  }
}
