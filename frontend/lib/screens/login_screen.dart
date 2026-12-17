import '../services/auth_service.dart';

import 'package:flutter/material.dart';

import '../widgets/left_branding_panel.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  String _selectedRole = 'Estudiante';
  bool _rememberMe = false;
  bool _isLoading = false;

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _iniciarSesion() async {
    if (_isLoading) return;

    final correo = _emailController.text.trim();
    final password = _passwordController.text;
    final auth = AuthService.instance;

    final rolSeleccionado = _selectedRole == 'Tutor profesor'
        ? 'Tutor'
        : _selectedRole;

    if (correo.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Ingresa tu correo y contraseña.')),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      final sesion = await auth.login(correo: correo, password: password);

      if (!mounted) {
        auth.logout();
        return;
      }

      if (sesion.rol != rolSeleccionado) {
        auth.logout();

        throw const AuthException(
          'Tu cuenta no corresponde al tipo de acceso seleccionado.',
        );
      }

      final rutas = {
        'Estudiante': '/student-dashboard',
        'Tutor': '/tutor-dashboard',
        'Administrador': '/admin-dashboard',
      };

      final destino = rutas[sesion.rol];

      if (destino == null) {
        auth.logout();
        throw const AuthException('Rol no autorizado.');
      }

      _passwordController.clear();

      Navigator.pushNamedAndRemoveUntil(context, destino, (route) => false);
    } on AuthException catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.mensaje),
          backgroundColor: const Color(0xFF800020),
        ),
      );
    } catch (_) {
      auth.logout();

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Ocurrió un error al iniciar sesión.'),
          backgroundColor: Color(0xFF800020),
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E1E1E),
      body: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 1050, maxHeight: 680),
          margin: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Row(
            children: [
              // Panel Izquierdo reutilizado
              const Expanded(
                flex: 11,
                child: LeftBrandingPanel(badgeText: 'ESPACIO DE APRENDIZAJE'),
              ),

              // Panel Derecho (Login)
              Expanded(
                flex: 10,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 48,
                    vertical: 32,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'Portal de ATI',
                        style: TextStyle(
                          color: Color(0xFF265C42),
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Bienvenido de\nnuevo',
                        style: TextStyle(
                          color: Color(0xFF1E4D36),
                          fontWeight: FontWeight.bold,
                          fontSize: 32,
                          height: 1.15,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Ingresa tus datos para continuar con tus consultas.',
                        style: TextStyle(
                          color: Color(0xFF64748B),
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'Selecciona tu tipo de cuenta',
                        style: TextStyle(
                          color: Color(0xFF265C42),
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          _buildRoleButton('Estudiante', Icons.school_outlined),
                          const SizedBox(width: 8),
                          _buildRoleButton(
                            'Tutor profesor',
                            Icons.person_outline,
                          ),
                          const SizedBox(width: 8),
                          _buildRoleButton(
                            'Administrador',
                            Icons.shield_outlined,
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'Correo electrónico',
                        style: TextStyle(fontSize: 13),
                      ),
                      const SizedBox(height: 6),
                      TextField(
                        controller: _emailController,
                        decoration: InputDecoration(
                          hintText: 'alumno.123@umb.com',
                          isDense: true,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Contraseña',
                            style: TextStyle(fontSize: 13),
                          ),
                          // CONEXIÓN A LA PANTALLA DE RECUPERAR CONTRASEÑA
                          InkWell(
                            onTap: () {
                              Navigator.pushNamed(context, '/forgot-password');
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFF265C42),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: const Text(
                                '¿La olvidaste?',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontStyle: FontStyle.italic,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      TextField(
                        controller: _passwordController,
                        obscureText: true,
                        decoration: InputDecoration(
                          hintText: 'Ingresa tu contraseña',
                          isDense: true,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Checkbox(
                            value: _rememberMe,
                            activeColor: const Color(0xFF265C42),
                            onChanged: null,
                          ),
                          const Text(
                            'Mantener mi sesión iniciada',
                            style: TextStyle(
                              fontSize: 12,
                              color: Color(0xFF64748B),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      SizedBox(
                        width: double.infinity,
                        height: 44,
                        child: ElevatedButton(
                          onPressed: _isLoading ? null : _iniciarSesion,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF265C42),
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: Text(
                            _isLoading
                                ? 'Iniciando sesión...'
                                : 'Iniciar sesión',
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      // CONEXIÓN A SOLICITA TU ACCESO
                      Center(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text(
                              '¿Todavía no tienes una cuenta? ',
                              style: TextStyle(
                                fontSize: 12,
                                color: Color(0xFF64748B),
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                            InkWell(
                              onTap: () {
                                Navigator.pushNamed(
                                  context,
                                  '/request-account',
                                );
                              },
                              child: const Text(
                                'Solicita tu acceso',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Color(0xFF265C42),
                                  decoration: TextDecoration.underline,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRoleButton(String label, IconData icon) {
    final isSelected = _selectedRole == label;
    return Expanded(
      child: InkWell(
        onTap: _isLoading ? null : () => setState(() => _selectedRole = label),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: isSelected
                ? const Color(0xFF265C42).withOpacity(0.08)
                : Colors.white,
            border: Border.all(
              color: isSelected
                  ? const Color(0xFF265C42)
                  : const Color(0xFFCBD5E1),
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            children: [
              Icon(icon, size: 18, color: const Color(0xFF265C42)),
              const SizedBox(height: 4),
              Text(
                label,
                style: const TextStyle(fontSize: 11, color: Color(0xFF1E4D36)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
