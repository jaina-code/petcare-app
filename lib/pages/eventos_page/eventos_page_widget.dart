import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'eventos_page_model.dart';
export 'eventos_page_model.dart';
import '../mis_mascotas_page/mis_mascotas_page_widget.dart' show _BottomNav;

class EventosPageWidget extends StatefulWidget {
  const EventosPageWidget({super.key});
  static String routeName = 'EventosPage';
  static String routePath = '/eventos';
  @override
  State<EventosPageWidget> createState() => _EventosPageWidgetState();
}

class _EventosPageWidgetState extends State<EventosPageWidget> {
  late EventosPageModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();
  DateTime _focusedMonth = DateTime.now();
  DateTime? _selectedDay;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => EventosPageModel());
  }

  @override
  void dispose() { _model.dispose(); super.dispose(); }

  void _prev() => setState(() => _focusedMonth = DateTime(_focusedMonth.year, _focusedMonth.month - 1));
  void _next() => setState(() => _focusedMonth = DateTime(_focusedMonth.year, _focusedMonth.month + 1));

  static const _months = ['','Enero','Febrero','Marzo','Abril','Mayo','Junio','Julio','Agosto','Septiembre','Octubre','Noviembre','Diciembre'];

  @override
  Widget build(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);
    return Scaffold(
      key: scaffoldKey,
      backgroundColor: theme.primaryBackground,
      appBar: AppBar(
        backgroundColor: theme.primary, elevation: 0,
        title: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Eventos', style: theme.titleLarge.override(fontFamily: 'Poppins', color: Colors.white)),
          Text('Calendario de cuidados', style: theme.bodySmall.override(fontFamily: 'Poppins', color: Colors.white70)),
        ]),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: theme.primary,
        onPressed: () => context.go('/crearEvento'),
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: Column(children: [
        // Calendar
        Container(
          margin: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0,2))]),
          child: Column(children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(children: [
                IconButton(icon: const Icon(Icons.chevron_left), onPressed: _prev, padding: EdgeInsets.zero, constraints: const BoxConstraints()),
                Expanded(child: Text('${_months[_focusedMonth.month]} ${_focusedMonth.year}',
                  textAlign: TextAlign.center, style: theme.titleMedium.override(fontFamily: 'Poppins', color: theme.primaryText, fontWeight: FontWeight.w700))),
                IconButton(icon: const Icon(Icons.chevron_right), onPressed: _next, padding: EdgeInsets.zero, constraints: const BoxConstraints()),
              ]),
            ),
            Padding(padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Row(children: ['D','L','M','M','J','V','S'].map((d) => Expanded(
                child: Center(child: Text(d, style: theme.bodySmall.override(fontFamily: 'Poppins', fontWeight: FontWeight.w600))))).toList())),
            const SizedBox(height: 4),
            _buildGrid(theme),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 6, 12, 12),
              child: Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
                _typeChip('💉 Vacuna', const Color(0xFF6A1B9A)),
                _typeChip('🚶 Paseo', const Color(0xFF1B5E20)),
                _typeChip('🛁 Baño', const Color(0xFF0D47A1)),
                _typeChip('🏥 Vet', const Color(0xFFE65100)),
              ]),
            ),
          ]),
        ),
        // Events list
        Expanded(
          child: _selectedDay == null
            ? Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                const Text('📅', style: TextStyle(fontSize: 40)),
                const SizedBox(height: 8),
                Text('Selecciona un día', style: theme.bodyMedium.override(fontFamily: 'Poppins', color: theme.secondaryText)),
              ]))
            : ListView(padding: const EdgeInsets.symmetric(horizontal: 16), children: [
                _EventCard(emoji: '💉', title: 'Vacuna Antirrábica', pet: 'Max', theme: theme, hasReminder: true),
                _EventCard(emoji: '🛁', title: 'Baño y grooming', pet: 'Rocky', theme: theme, hasReminder: false),
              ]),
        ),
      ]),
      bottomNavigationBar: _BottomNav(currentIndex: 1, theme: theme),
    );
  }

  Widget _buildGrid(FlutterFlowTheme theme) {
    final first = DateTime(_focusedMonth.year, _focusedMonth.month, 1);
    final last = DateTime(_focusedMonth.year, _focusedMonth.month + 1, 0);
    final offset = first.weekday % 7;
    final cells = <Widget>[];
    for (int i = 0; i < offset; i++) cells.add(const SizedBox());
    for (int d = 1; d <= last.day; d++) {
      final date = DateTime(_focusedMonth.year, _focusedMonth.month, d);
      final isSelected = _selectedDay?.day == d && _selectedDay?.month == date.month;
      final isToday = date.day == DateTime.now().day && date.month == DateTime.now().month && date.year == DateTime.now().year;
      cells.add(GestureDetector(
        onTap: () => setState(() => _selectedDay = date),
        child: Container(
          margin: const EdgeInsets.all(2),
          decoration: BoxDecoration(
            color: isSelected ? theme.primary : isToday ? theme.primary.withOpacity(0.1) : null,
            shape: BoxShape.circle,
          ),
          child: Center(child: Text('$d', style: TextStyle(
            fontSize: 12, fontWeight: isSelected || isToday ? FontWeight.w700 : FontWeight.w400,
            color: isSelected ? Colors.white : isToday ? theme.primary : theme.primaryText,
          ))),
        ),
      ));
    }
    return Padding(padding: const EdgeInsets.symmetric(horizontal: 8),
      child: GridView.count(crossAxisCount: 7, shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), childAspectRatio: 1, children: cells));
  }

  Widget _typeChip(String label, Color color) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    decoration: BoxDecoration(color: color.withOpacity(0.08), borderRadius: BorderRadius.circular(20)),
    child: Text(label, style: TextStyle(fontSize: 10, color: color, fontWeight: FontWeight.w600)),
  );
}

class _EventCard extends StatelessWidget {
  final String emoji, title, pet;
  final FlutterFlowTheme theme;
  final bool hasReminder;
  const _EventCard({required this.emoji, required this.title, required this.pet, required this.theme, required this.hasReminder});
  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 10),
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: theme.alternate.withOpacity(0.5))),
    child: Row(children: [
      Text(emoji, style: const TextStyle(fontSize: 24)),
      const SizedBox(width: 12),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: theme.titleSmall.override(fontFamily: 'Poppins', color: theme.primaryText, fontWeight: FontWeight.w600)),
        Text(pet, style: theme.bodySmall.override(fontFamily: 'Poppins', color: theme.secondaryText)),
      ])),
      if (hasReminder) Icon(Icons.notifications_active, size: 18, color: theme.primary),
    ]),
  );
}
