import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

import '../widgets/ati_header.dart';

class AdminSettingsScreen extends StatefulWidget {
  const AdminSettingsScreen({super.key});

  @override
  State<AdminSettingsScreen> createState() => _AdminSettingsScreenState();
}

class _AdminSettingsScreenState extends State<AdminSettingsScreen> {
  static const Color verde = Color(0xFF245C43);
  static const Color titulo = Color(0xFF004D38);
  static const Color fondo = Color(0xFFF8FBFA);
  static const Color borde = Color(0xFFDFE6E3);
  static const Color texto = Color(0xFF1C2D27);
  static const Color secundario = Color(0xFF52616B);

  String idioma = 'Español';
  String zonaHoraria = '(GMT-06:00) México';
  String formatoFecha = 'DD/MM/AAAA';

  Widget _icono(String nombre) {
    return SvgPicture.asset('assets/icons/$nombre.svg');
  }

  Widget _tituloPanel(String icono, String nombre) {
    return Row(
      children: [
        _icono(icono),
        const SizedBox(width: 16),
        Expanded(
          child: Text(
            nombre,
            style: GoogleFonts.inter(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: titulo,
            ),
          ),
        ),
      ],
    );
  }

  Widget _panel({required Widget child, double altura = 308}) {
    return Container(
      constraints: BoxConstraints(minHeight: altura),
      padding: const EdgeInsets.all(23),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: borde),
        borderRadius: BorderRadius.circular(16),
      ),
      child: child,
    );
  }

  Widget _identidadAti() {
    return Container(
      width: 174,
      height: 188,
      padding: const EdgeInsets.all(26),
      decoration: BoxDecoration(
        color: const Color(0xFFE3F3EB),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'ATI',
            style: GoogleFonts.inter(
              fontSize: 64,
              fontWeight: FontWeight.w700,
              color: titulo,
              height: 1.2,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Agente Tutor\nInteligente',
            style: GoogleFonts.inter(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: titulo,
            ),
          ),
        ],
      ),
    );
  }

  Widget _informacionSistema() {
    return _panel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _tituloPanel('settings_info', 'Información del sistema'),
          const SizedBox(height: 38),
          Wrap(
            spacing: 24,
            runSpacing: 20,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              _identidadAti(),
              Container(width: 1, height: 188, color: const Color(0xFFD6DFDA)),
              SizedBox(
                width: 256,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Versión actual',
                      style: GoogleFonts.inter(fontSize: 17, color: texto),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 12,
                      runSpacing: 8,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          'v1.0.0',
                          style: GoogleFonts.inter(
                            fontSize: 30,
                            fontWeight: FontWeight.w600,
                            color: titulo,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 19,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFEDF9EF),
                            border: Border.all(color: const Color(0xFF77B884)),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Text(
                            'Actualizada',
                            style: GoogleFonts.inter(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: const Color(0xFF21703C),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 26),
                    Text(
                      'Última actualización:',
                      style: GoogleFonts.inter(fontSize: 14, color: secundario),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        _icono('settings_calendar'),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            '20/11/2026 · 14:30 h',
                            style: GoogleFonts.inter(
                              fontSize: 13,
                              color: texto,
                            ),
                          ),
                        ),
                      ],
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

  Widget _selector({
    required String etiqueta,
    required String icono,
    required String valor,
    required List<String> opciones,
    required ValueChanged<String> onChanged,
  }) {
    final campo = Container(
      height: 48,
      padding: const EdgeInsets.symmetric(horizontal: 13),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFD4DED9)),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          _icono(icono),
          const SizedBox(width: 12),
          Expanded(
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: valor,
                isExpanded: true,
                style: GoogleFonts.inter(fontSize: 15, color: texto),
                items: opciones.map((opcion) {
                  return DropdownMenuItem<String>(
                    value: opcion,
                    child: Text(opcion, overflow: TextOverflow.ellipsis),
                  );
                }).toList(),
                onChanged: (nuevoValor) {
                  if (nuevoValor != null) {
                    onChanged(nuevoValor);
                  }
                },
              ),
            ),
          ),
        ],
      ),
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        final label = Text(
          etiqueta,
          style: GoogleFonts.inter(fontSize: 16, color: texto),
        );

        if (constraints.maxWidth < 460) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [label, const SizedBox(height: 8), campo],
          );
        }

        return Row(
          children: [
            Expanded(child: label),
            const SizedBox(width: 12),
            SizedBox(width: 260, child: campo),
          ],
        );
      },
    );
  }

  Widget _configuracionGeneral() {
    return _panel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _tituloPanel('settings_database', 'Configuración general'),
          const SizedBox(height: 36),
          _selector(
            etiqueta: 'Idioma predeterminado',
            icono: 'settings_globe',
            valor: idioma,
            opciones: ['Español', 'Inglés'],
            onChanged: (valor) {
              setState(() => idioma = valor);
            },
          ),
          const SizedBox(height: 16),
          _selector(
            etiqueta: 'Zona horaria',
            icono: 'settings_clock',
            valor: zonaHoraria,
            opciones: ['(GMT-06:00) México', '(GMT-05:00)', '(GMT+00:00) UTC'],
            onChanged: (valor) {
              setState(() => zonaHoraria = valor);
            },
          ),
          const SizedBox(height: 16),
          _selector(
            etiqueta: 'Formato de fecha',
            icono: 'settings_date',
            valor: formatoFecha,
            opciones: ['DD/MM/AAAA', 'MM/DD/AAAA', 'AAAA-MM-DD'],
            onChanged: (valor) {
              setState(() => formatoFecha = valor);
            },
          ),
        ],
      ),
    );
  }

  Widget _boton(
    String etiqueta,
    VoidCallback accion, {
    double ancho = 180,
    double alto = 48,
  }) {
    return ElevatedButton(
      onPressed: accion,
      style: ElevatedButton.styleFrom(
        backgroundColor: verde,
        foregroundColor: Colors.white,
        minimumSize: Size(ancho, alto),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      child: Text(
        etiqueta,
        style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w500),
      ),
    );
  }

  Widget _volverInicio() {
    return _panel(
      altura: 304,
      child: SizedBox(
        height: 256,
        child: Align(
          alignment: Alignment.bottomLeft,
          child: _boton('Volver al inicio', () => Navigator.maybePop(context)),
        ),
      ),
    );
  }

  Widget _guardarCambios() {
    return _panel(
      altura: 304,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _tituloPanel('settings_save', 'Guardar cambios'),
          const SizedBox(height: 36),
          Text(
            'Aplica los cambios realizados en la configuración del sistema.',
            style: GoogleFonts.inter(fontSize: 16, color: secundario),
          ),
          const SizedBox(height: 36),
          Center(
            child: _boton(
              'Guardar configuración',
              () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Configuración de prueba. Los cambios aún no se guardan en el servidor.',
                    ),
                  ),
                );
              },
              ancho: 288,
              alto: 76.8,
            ),
          ),
        ],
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
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1192),
                child: Container(
                  color: fondo,
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(32, 36, 32, 48),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Configuración del sistema',
                          style: GoogleFonts.inter(
                            fontSize: 36,
                            fontWeight: FontWeight.w700,
                            color: titulo,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Personaliza los parámetros generales de ATI.',
                          style: GoogleFonts.inter(
                            fontSize: 18,
                            color: secundario,
                          ),
                        ),
                        const SizedBox(height: 80),
                        Container(
                          padding: const EdgeInsets.all(23),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(color: borde),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: LayoutBuilder(
                            builder: (context, constraints) {
                              final ancho = constraints.maxWidth >= 1060
                                  ? (constraints.maxWidth - 20) / 2
                                  : constraints.maxWidth;

                              return Wrap(
                                spacing: 20,
                                runSpacing: 20,
                                children: [
                                  SizedBox(
                                    width: ancho,
                                    child: _informacionSistema(),
                                  ),
                                  SizedBox(
                                    width: ancho,
                                    child: _configuracionGeneral(),
                                  ),
                                  SizedBox(
                                    width: ancho,
                                    child: _volverInicio(),
                                  ),
                                  SizedBox(
                                    width: ancho,
                                    child: _guardarCambios(),
                                  ),
                                ],
                              );
                            },
                          ),
                        ),
                      ],
                    ),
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
