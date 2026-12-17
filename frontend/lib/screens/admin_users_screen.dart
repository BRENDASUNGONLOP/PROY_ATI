import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../widgets/ati_header.dart';
import '../services/admin_service.dart';
import '../services/auth_service.dart';

class AdminUsersScreen extends StatefulWidget {
  const AdminUsersScreen({super.key});

  @override
  State<AdminUsersScreen> createState() => _AdminUsersScreenState();
}

class _AdminUsersScreenState extends State<AdminUsersScreen> {
  static const verde = Color(0xFF245C43);
  static const titulo = Color(0xFF004D38);
  static const fondo = Color(0xFFFCFDFC);
  static const borde = Color(0xFFE5ECE8);
  static const texto = Color(0xFF263B35);
  static const guinda = Color(0xFF800020);

  final AdminService _adminService = AdminService();

  String busqueda = '';
  List<Map<String, String>> usuarios = [];

  bool cargando = true;
  String? error;

  @override
  void initState() {
    super.initState();
    cargarUsuarios();
  }

  // CONSULTAR USUARIOS REALES DESDE LA API
  Future<void> cargarUsuarios() async {
    setState(() {
      cargando = true;
      error = null;
    });

    try {
      final resultado = await _adminService.obtenerUsuarios();

      if (!mounted) return;

      setState(() {
        usuarios = resultado;
      });
    } on AdminException catch (e) {
      if (!mounted) return;

      if (!AuthService.instance.isAuthenticated) {
        Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
        return;
      }

      setState(() {
        usuarios = [];
        error = e.mensaje;
      });
    } catch (_) {
      if (!mounted) return;

      setState(() {
        usuarios = [];
        error = 'No fue posible cargar los usuarios.';
      });
    } finally {
      if (mounted) {
        setState(() {
          cargando = false;
        });
      }
    }
  }

  // FILTRAR USUARIOS
  List<Map<String, String>> get usuariosFiltrados {
    final consulta = busqueda.trim().toLowerCase();

    return usuarios.where((usuario) {
      return [
        usuario['nombre'] ?? '',
        usuario['correo'] ?? '',
        usuario['rol'] ?? '',
        usuario['estado'] ?? '',
      ].any((valor) => valor.toLowerCase().contains(consulta));
    }).toList();
  }

  void mostrarPendiente(String accion) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$accion: pendiente de conexión con la API.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            const AtiHeader(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 40,
                ),
                child: Center(
                  child: Container(
                    constraints: const BoxConstraints(maxWidth: 1200),
                    padding: const EdgeInsets.all(40),
                    color: fondo,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _encabezado(),
                        const SizedBox(height: 12),

                        Text(
                          'Administra las cuentas del sistema.',
                          style: GoogleFonts.inter(
                            fontSize: 16,
                            color: const Color(0xFF5D6E68),
                          ),
                        ),

                        const SizedBox(height: 12),

                        Text(
                          'Gestión de usuarios registrados',
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            color: Colors.grey.shade600,
                          ),
                        ),

                        const SizedBox(height: 32),

                        _buscador(),

                        const SizedBox(height: 32),

                        if (cargando)
                          _indicadorCarga()
                        else if (error != null)
                          _mensajeError()
                        else if (usuariosFiltrados.isEmpty)
                          _sinResultados()
                        else
                          _tablaUsuarios(),

                        const SizedBox(height: 16),

                        if (!cargando && error == null)
                          Text(
                            '${usuariosFiltrados.length} de '
                            '${usuarios.length} usuarios encontrados',
                            style: GoogleFonts.inter(
                              fontSize: 13,
                              color: const Color(0xFF5D6E68),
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
      ),
    );
  }

  // ENCABEZADO
  Widget _encabezado() {
    return Wrap(
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 24,
      runSpacing: 16,
      children: [
        Text(
          'Usuarios',
          style: GoogleFonts.inter(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: titulo,
          ),
        ),

        Wrap(
          spacing: 12,
          runSpacing: 12,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            OutlinedButton.icon(
              onPressed: cargando ? null : cargarUsuarios,
              icon: const Icon(Icons.refresh),
              label: const Text('Actualizar'),
              style: OutlinedButton.styleFrom(
                foregroundColor: verde,
                minimumSize: const Size(140, 48),
                side: const BorderSide(color: verde),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.maybePop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: verde,
                foregroundColor: Colors.white,
                minimumSize: const Size(180, 48),
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text(
                'Volver al inicio',
                style: GoogleFonts.inter(fontSize: 16),
              ),
            ),
          ],
        ),
      ],
    );
  }

  // BUSCADOR
  Widget _buscador() {
    return TextField(
      enabled: !cargando && error == null,
      onChanged: (valor) {
        setState(() {
          busqueda = valor;
        });
      },
      style: GoogleFonts.inter(fontSize: 16, color: texto),
      decoration: InputDecoration(
        hintText: 'Buscar usuario…',
        prefixIcon: const Icon(Icons.search, color: Color(0xFF5D6E68)),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: borde),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: verde),
        ),
      ),
    );
  }

  // INDICADOR DE CARGA
  Widget _indicadorCarga() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          children: [
            const CircularProgressIndicator(color: verde),
            const SizedBox(height: 20),
            Text(
              'Cargando usuarios...',
              style: GoogleFonts.inter(fontSize: 15, color: texto),
            ),
          ],
        ),
      ),
    );
  }

  // MANEJO DE ERRORES
  Widget _mensajeError() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          children: [
            const Icon(Icons.error_outline, color: guinda, size: 48),

            const SizedBox(height: 16),

            Text(
              error ?? 'Ocurrió un error inesperado.',
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(fontSize: 16, color: texto),
            ),

            const SizedBox(height: 20),

            ElevatedButton.icon(
              onPressed: cargarUsuarios,
              icon: const Icon(Icons.refresh),
              label: const Text('Reintentar'),
              style: ElevatedButton.styleFrom(
                backgroundColor: verde,
                foregroundColor: Colors.white,
                minimumSize: const Size(160, 48),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // SIN RESULTADOS
  Widget _sinResultados() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          children: [
            const Icon(
              Icons.person_search_outlined,
              size: 56,
              color: Color(0xFF5D6E68),
            ),

            const SizedBox(height: 16),

            Text(
              usuarios.isEmpty
                  ? 'No hay usuarios registrados.'
                  : 'No se encontraron usuarios.',
              style: GoogleFonts.inter(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: titulo,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              usuarios.isEmpty
                  ? 'Los usuarios registrados aparecerán aquí.'
                  : 'Intenta realizar una búsqueda diferente.',
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(
                fontSize: 14,
                color: const Color(0xFF5D6E68),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // TABLA DE USUARIOS
  Widget _tablaUsuarios() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: borde),
        borderRadius: BorderRadius.circular(8),
      ),
      clipBehavior: Clip.antiAlias,
      child: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: ConstrainedBox(
              constraints: BoxConstraints(minWidth: constraints.maxWidth),
              child: DataTable(
                headingRowHeight: 60,
                dataRowMinHeight: 80,
                dataRowMaxHeight: 80,
                horizontalMargin: 24,
                columnSpacing: 40,
                dividerThickness: 1,
                headingRowColor: const WidgetStatePropertyAll(
                  Color(0xFFF5F8F6),
                ),
                headingTextStyle: GoogleFonts.inter(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: texto,
                ),
                dataTextStyle: GoogleFonts.inter(fontSize: 16, color: texto),

                columns: const [
                  DataColumn(label: Text('Nombre')),
                  DataColumn(label: Text('Correo')),
                  DataColumn(label: Text('Rol')),
                  DataColumn(label: Text('Estado')),
                  DataColumn(label: Text('Acciones')),
                ],

                rows: usuariosFiltrados.map((usuario) {
                  return DataRow(
                    cells: [
                      DataCell(Text(usuario['nombre'] ?? '')),

                      DataCell(Text(usuario['correo'] ?? '')),

                      DataCell(Text(usuario['rol'] ?? '')),

                      DataCell(_estado(usuario['estado'] ?? '')),

                      DataCell(
                        Row(
                          children: [
                            IconButton(
                              tooltip: 'Editar usuario',
                              icon: const Icon(
                                Icons.edit_outlined,
                                color: verde,
                              ),
                              onPressed: () {
                                mostrarPendiente('Editar ${usuario['nombre']}');
                              },
                            ),

                            IconButton(
                              tooltip: 'Eliminar usuario',
                              icon: const Icon(
                                Icons.delete_outline,
                                color: guinda,
                              ),
                              onPressed: () {
                                mostrarPendiente(
                                  'Eliminar ${usuario['nombre']}',
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                }).toList(),
              ),
            ),
          );
        },
      ),
    );
  }

  // ESTADO DE LA CUENTA
  Widget _estado(String estado) {
    final bloqueado = estado == 'Bloqueado';

    return Container(
      width: 110,
      padding: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        color: bloqueado ? const Color(0xFFFCE4E4) : const Color(0xFFDDF1E7),
        borderRadius: BorderRadius.circular(5),
      ),
      child: Text(
        estado,
        textAlign: TextAlign.center,
        style: GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: bloqueado ? guinda : titulo,
        ),
      ),
    );
  }
}
