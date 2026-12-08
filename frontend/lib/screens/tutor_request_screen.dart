
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TutorRequestScreen extends StatefulWidget {
  const TutorRequestScreen({super.key});

  @override
  State<TutorRequestScreen> createState() =>
      _TutorRequestScreenState();
}

class _TutorRequestScreenState
    extends State<TutorRequestScreen> {
  static const verde = Color(0xFF245C43);
  static const textoOscuro = Color(0xFF26332C);

  final _formKey = GlobalKey<FormState>();

  final _motivoController = TextEditingController();
  final _descripcionController = TextEditingController();

  @override
  void dispose() {
    _motivoController.dispose();
    _descripcionController.dispose();
    super.dispose();
  }

  void _enviarSolicitud() {
  if (!_formKey.currentState!.validate()) {
    return;
  }

  Navigator.pushReplacementNamed(
    context,
    '/solicitud-tutor-enviada',
  );
}

  @override
  Widget build(BuildContext context) {
    final ancho = MediaQuery.sizeOf(context).width;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Container(
            width: double.infinity,
            constraints: const BoxConstraints(minHeight: 80),
            padding: const EdgeInsets.symmetric(
              horizontal: 32,
              vertical: 20,
            ),
            alignment: Alignment.centerLeft,
            color: verde,
            child: Text(
              'ATI | Agente Tutor Inteligente',
              style: GoogleFonts.inter(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 58, 24, 40),
              child: Center(
                child: Container(
                  constraints: const BoxConstraints(
                    maxWidth: 1282,
                  ),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.center,
                      children: [
                        Text(
                          'Solicitar acompañamiento de tutor',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.inter(
                            fontSize: ancho >= 1200 ? 64 : 36,
                            fontWeight: FontWeight.w800,
                            color: verde,
                          ),
                        ),

                        const SizedBox(height: 30),

                        Text(
                          'Cuéntanos qué necesitas y un tutor '
                          'podrá ayudarte.',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.inter(
                            fontSize: ancho >= 900 ? 24 : 18,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF475569),
                          ),
                        ),

                        const SizedBox(height: 36),

                        Container(
                          constraints: const BoxConstraints(
                            maxWidth: 490,
                            minHeight: 52,
                          ),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF0F5F0),
                            borderRadius:
                                BorderRadius.circular(12),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            'Un tutor revisará la solicitud y '
                            'se pondrá en contacto contigo.',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.inter(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: verde,
                            ),
                          ),
                        ),

                        SizedBox(
                          height: ancho >= 900 ? 89 : 40,
                        ),

                        Container(
                          constraints: const BoxConstraints(
                            maxWidth: 1002,
                          ),
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                              _etiqueta(
                                'Motivo de la solicitud',
                              ),

                              const SizedBox(height: 28),

                              Container(
                                constraints:
                                    const BoxConstraints(
                                  maxWidth: 529,
                                ),
                                child: TextFormField(
                                  controller: _motivoController,
                                  maxLength: 150,
                                  style: GoogleFonts.inter(
                                    fontSize: 16,
                                  ),
                                  decoration: _decoracion(),
                                  validator: (value) {
                                    if (value == null ||
                                        value.trim().isEmpty) {
                                      return 'Escribe el motivo.';
                                    }
                                    return null;
                                  },
                                ),
                              ),

                              SizedBox(
                                height: ancho >= 900 ? 100 : 32,
                              ),

                              _etiqueta(
                                'Describe tu situación',
                              ),

                              const SizedBox(height: 25),

                              Container(
                                constraints:
                                    const BoxConstraints(
                                  maxWidth: 487,
                                ),
                                child: TextFormField(
                                  controller:
                                      _descripcionController,
                                  minLines: 5,
                                  maxLines: 8,
                                  maxLength: 2000,
                                  style: GoogleFonts.inter(
                                    fontSize: 16,
                                  ),
                                  decoration: _decoracion(),
                                  validator: (value) {
                                    if (value == null ||
                                        value.trim().isEmpty) {
                                      return 'Describe tu situación.';
                                    }
                                    return null;
                                  },
                                ),
                              ),

                              const SizedBox(height: 64),

                              Wrap(
                                alignment: WrapAlignment.end,
                                spacing: 16,
                                runSpacing: 12,
                                children: [
                                  TextButton(
                                    onPressed: () {
                                      Navigator.pop(context);
                                    },
                                    child: Text(
                                      'Volver al inicio',
                                      style: GoogleFonts.inter(
                                        color: verde,
                                        fontSize: 16,
                                      ),
                                    ),
                                  ),

                                  SizedBox(
                                    width: 180,
                                    height: 48,
                                    child: ElevatedButton(
                                      style:
                                          ElevatedButton.styleFrom(
                                        backgroundColor: verde,
                                        foregroundColor:
                                            Colors.white,
                                        elevation: 0,
                                        shape:
                                            RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(
                                            8,
                                          ),
                                        ),
                                      ),
                                      onPressed: _enviarSolicitud,
                                      child: Text(
                                        'Enviar solicitud',
                                        style: GoogleFonts.inter(
                                          fontSize: 16,
                                          fontWeight:
                                              FontWeight.w500,
                                        ),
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
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _etiqueta(String texto) {
    return Text(
      texto,
      style: GoogleFonts.inter(
        fontSize: 18,
        fontWeight: FontWeight.w700,
        color: textoOscuro,
      ),
    );
  }

  InputDecoration _decoracion() {
    return InputDecoration(
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.all(14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(
          color: Colors.black,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(
          color: verde,
          width: 2,
        ),
      ),
    );
  }
}
