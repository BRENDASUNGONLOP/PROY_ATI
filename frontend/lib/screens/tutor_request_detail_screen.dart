import 'tutor_attended_screen.dart';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../widgets/ati_header.dart';

class TutorRequestDetailScreen extends StatefulWidget {
  final String nombre;
  final String motivo;
  final String estado;
  final String fecha;

  const TutorRequestDetailScreen({
    super.key,
    required this.nombre,
    required this.motivo,
    required this.estado,
    required this.fecha,
  });

  @override
  State<TutorRequestDetailScreen> createState() =>
      _TutorRequestDetailScreenState();
}

class _TutorRequestDetailScreenState extends State<TutorRequestDetailScreen> {
  static const Color verde = Color(0xFF004B36);
  static const Color texto = Color(0xFF192F27);
  static const Color borde = Color(0xFFE1E9E4);
  static const Color secundario = Color(0xFF526459);

  final TextEditingController _respuesta = TextEditingController();

  @override
  void dispose() {
    _respuesta.dispose();
    super.dispose();
  }

  Widget _titulo(String contenido) {
    return Text(
      contenido,
      style: GoogleFonts.inter(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: texto,
      ),
    );
  }

  Widget _texto(String contenido, {double size = 16}) {
    return Text(
      contenido,
      style: GoogleFonts.inter(fontSize: size, color: texto),
    );
  }

  Widget _panel(Widget contenido) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(23),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: borde),
        borderRadius: BorderRadius.circular(12),
      ),
      child: contenido,
    );
  }

  String get _iniciales {
    return widget.nombre
        .trim()
        .split(RegExp(r'\s+'))
        .where((parte) => parte.isNotEmpty)
        .take(2)
        .map((parte) => parte[0].toUpperCase())
        .join();
  }

  bool get _esMaria => widget.nombre == 'María López';

  Widget _informacionEstudiante() {
    return _panel(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _titulo('Información del estudiante'),
          const SizedBox(height: 18),
          Row(
            children: [
              Container(
                width: 56,
                height: 56,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: const Color(0xFFEAF4EE),
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0xFFB8D0C3)),
                ),
                child: Text(
                  _iniciales,
                  style: GoogleFonts.inter(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: verde,
                  ),
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _titulo(widget.nombre),
                    const SizedBox(height: 8),
                    Text(
                      _esMaria
                          ? 'Matrícula: 20232045  |  Facultad: Ingeniería'
                          : 'Matrícula y facultad no disponibles',
                      style: GoogleFonts.inter(fontSize: 14, color: secundario),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _estado() {
    final nueva = widget.estado == 'Nueva';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
      decoration: BoxDecoration(
        color: nueva ? const Color(0xFFFFDBDF) : const Color(0xFFFFF4D9),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        widget.estado,
        style: GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: nueva ? const Color(0xFF990019) : const Color(0xFF875006),
        ),
      ),
    );
  }

  Widget _etiqueta(String contenido) {
    return Text(
      contenido,
      style: GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: texto,
      ),
    );
  }

  Widget _informacionSolicitud() {
    return _panel(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _etiqueta('Motivo:'),
              const SizedBox(width: 12),
              Expanded(child: _texto(widget.motivo)),
            ],
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 64,
            runSpacing: 16,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _etiqueta('Fecha:'),
                  const SizedBox(width: 12),
                  _texto(widget.fecha),
                ],
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _etiqueta('Estado:'),
                  const SizedBox(width: 12),
                  _estado(),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _campoRespuesta() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFFEAF4EE),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Tu respuesta',
            style: GoogleFonts.inter(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: verde,
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _respuesta,
            minLines: 2,
            maxLines: 5,
            maxLength: 2000,
            style: GoogleFonts.inter(fontSize: 16, color: texto),
            decoration: InputDecoration(
              hintText: 'Escribe tu respuesta o comentarios...',
              hintStyle: GoogleFonts.inter(color: secundario, fontSize: 16),
              filled: true,
              fillColor: Colors.white,
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: Color(0xFFB8D8C8)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: verde),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _guardarRespuesta() {
    if (_respuesta.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Escribe una respuesta antes de continuar.'),
        ),
      );
      return;
    }

    FocusScope.of(context).unfocus();

    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const TutorAttendedScreen()),
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Modo demostracion: respuesta no almacenada.'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          const AtiHeader(),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 36, 24, 40),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1120),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Detalle de solicitud',
                        style: GoogleFonts.inter(
                          fontSize: 30,
                          fontWeight: FontWeight.w700,
                          color: verde,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Datos de demostración',
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          color: secundario,
                        ),
                      ),
                      const SizedBox(height: 18),
                      OutlinedButton(
                        onPressed: () => Navigator.maybePop(context),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: verde,
                          minimumSize: const Size(180, 48),
                          side: const BorderSide(color: borde),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: const Text('←  Volver'),
                      ),
                      const SizedBox(height: 24),
                      _informacionEstudiante(),
                      const SizedBox(height: 28),
                      _titulo('Información de la solicitud'),
                      const SizedBox(height: 16),
                      _informacionSolicitud(),
                      const SizedBox(height: 28),
                      _titulo('Notas del estudiante'),
                      const SizedBox(height: 16),
                      _panel(
                        _texto(
                          _esMaria
                              ? 'Me gustaría recibir apoyo en el tema de cálculo.'
                              : 'No hay notas disponibles para esta solicitud.',
                        ),
                      ),
                      const SizedBox(height: 24),
                      _campoRespuesta(),
                      const SizedBox(height: 24),
                      Align(
                        alignment: Alignment.centerRight,
                        child: ElevatedButton(
                          onPressed: _guardarRespuesta,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: verde,
                            foregroundColor: Colors.white,
                            minimumSize: const Size(180, 48),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: Text(
                            'Guardar respuesta',
                            style: GoogleFonts.inter(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
