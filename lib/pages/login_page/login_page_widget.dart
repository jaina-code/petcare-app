import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'login_page_model.dart';
export 'login_page_model.dart';

class LoginPageWidget extends StatefulWidget {
  const LoginPageWidget({super.key});
  static String routeName = 'LoginPage';
  static String routePath = '/loginPage';

  @override
  State<LoginPageWidget> createState() => _LoginPageWidgetState();
}

class _LoginPageWidgetState extends State<LoginPageWidget> {
  late LoginPageModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => LoginPageModel());
    _model.emailController = TextEditingController();
    _model.passwordController = TextEditingController();
    _model.emailFocus = FocusNode();
    _model.passwordFocus = FocusNode();
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: Colors.white,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 40),

                // ── Logo ──────────────────────────────────────────────────
                Container(
                  width: 88,
                  height: 88,
                  decoration: BoxDecoration(
                    color: FlutterFlowTheme.of(context).primary,
                    borderRadius: BorderRadius.circular(22),
                    boxShadow: [
                      BoxShadow(
                        color: FlutterFlowTheme.of(context).primary.withOpacity(0.35),
                        blurRadius: 16,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: const Center(
                    child: Text('🐾', style: TextStyle(fontSize: 44)),
                  ),
                ),
                const SizedBox(height: 20),

                // ── Títulos ───────────────────────────────────────────────
                Text(
                  'PetCare',
                  style: FlutterFlowTheme.of(context).displaySmall,
                ),
                const SizedBox(height: 6),
                Text(
                  _model.isRegister ? 'Crea tu cuenta' : 'Cuida a tus mascotas',
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        fontFamily: 'Poppins',
                        color: FlutterFlowTheme.of(context).secondaryText,
                      ),
                ),
                const SizedBox(height: 36),

                // ── Botón Google ─────────────────────────────────────────
                _GoogleSignInButton(
                  onPressed: () => _model.signInWithGoogle(context),
                ),
                const SizedBox(height: 16),

                // ── Divider ───────────────────────────────────────────────
                Row(children: [
                  Expanded(child: Divider(color: FlutterFlowTheme.of(context).alternate)),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Text('o', style: FlutterFlowTheme.of(context).bodySmall),
                  ),
                  Expanded(child: Divider(color: FlutterFlowTheme.of(context).alternate)),
                ]),
                const SizedBox(height: 16),

                // ── Campo nombre (solo registro) ──────────────────────────
                if (_model.isRegister) ...[
                  _buildTextField(
                    context,
                    controller: _model.nameController,
                    focusNode: _model.nameFocus,
                    label: 'Nombre completo',
                    icon: Icons.person_outline,
                  ),
                  const SizedBox(height: 14),
                ],

                // ── Campo email ───────────────────────────────────────────
                _buildTextField(
                  context,
                  controller: _model.emailController,
                  focusNode: _model.emailFocus,
                  label: 'Correo electrónico',
                  icon: Icons.mail_outline,
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 14),

                // ── Campo contraseña ──────────────────────────────────────
                _buildTextField(
                  context,
                  controller: _model.passwordController,
                  focusNode: _model.passwordFocus,
                  label: 'Contraseña',
                  icon: Icons.lock_outline,
                  obscureText: _model.passwordVisible == false,
                  suffixIcon: IconButton(
                    icon: Icon(
                      _model.passwordVisible
                          ? Icons.visibility
                          : Icons.visibility_off,
                      color: FlutterFlowTheme.of(context).secondaryText,
                      size: 20,
                    ),
                    onPressed: () => setState(
                        () => _model.passwordVisible = !_model.passwordVisible),
                  ),
                ),

                // ── Error message ─────────────────────────────────────────
                if (_model.errorMessage != null) ...[
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: FlutterFlowTheme.of(context).error.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                          color: FlutterFlowTheme.of(context).error.withOpacity(0.3)),
                    ),
                    child: Row(children: [
                      Icon(Icons.error_outline,
                          color: FlutterFlowTheme.of(context).error, size: 18),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          _model.errorMessage!,
                          style: FlutterFlowTheme.of(context).bodySmall.override(
                                fontFamily: 'Poppins',
                                color: FlutterFlowTheme.of(context).error,
                              ),
                        ),
                      ),
                    ]),
                  ),
                ],
                const SizedBox(height: 22),

                // ── Botón principal ───────────────────────────────────────
                FFButtonWidget(
                  onPressed: _model.isLoading
                      ? null
                      : () => _model.submit(context, () => setState(() {})),
                  text: _model.isRegister ? 'Crear cuenta' : 'Ingresar',
                  options: FFButtonOptions(
                    width: double.infinity,
                    height: 52,
                    color: FlutterFlowTheme.of(context).primary,
                    textStyle: FlutterFlowTheme.of(context).titleSmall,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  showLoadingIndicator: _model.isLoading,
                ),
                const SizedBox(height: 12),

                // ── Biometría (solo login) ────────────────────────────────
                if (!_model.isRegister)
                  OutlinedButton.icon(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 52),
                      side: BorderSide(
                          color: FlutterFlowTheme.of(context).primary),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                    icon: Icon(Icons.fingerprint,
                        color: FlutterFlowTheme.of(context).primary),
                    label: Text(
                      'Ingresar con Biometría (Huella)',
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            fontFamily: 'Poppins',
                            color: FlutterFlowTheme.of(context).primary,
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                  ),
                const SizedBox(height: 14),

                // ── Toggle login/registro ─────────────────────────────────
                Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  Text(
                    _model.isRegister
                        ? '¿Ya tienes cuenta?'
                        : '¿No tienes cuenta?',
                    style: FlutterFlowTheme.of(context).bodySmall,
                  ),
                  TextButton(
                    onPressed: () => setState(() {
                      _model.isRegister = !_model.isRegister;
                      _model.errorMessage = null;
                    }),
                    child: Text(
                      _model.isRegister ? 'Iniciar sesión' : 'Regístrate',
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            fontFamily: 'Poppins',
                            color: FlutterFlowTheme.of(context).primary,
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                  ),
                ]),

                // ── Olvidé contraseña ─────────────────────────────────────
                if (!_model.isRegister)
                  TextButton(
                    onPressed: () => _model.resetPassword(context),
                    child: Text(
                      '¿Olvidaste tu contraseña?',
                      style: FlutterFlowTheme.of(context).bodySmall,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(
    BuildContext context, {
    required TextEditingController? controller,
    required FocusNode? focusNode,
    required String label,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    bool obscureText = false,
    Widget? suffixIcon,
  }) {
    return TextFormField(
      controller: controller,
      focusNode: focusNode,
      keyboardType: keyboardType,
      obscureText: obscureText,
      style: FlutterFlowTheme.of(context).bodyMedium,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: FlutterFlowTheme.of(context).bodyMedium.override(
              fontFamily: 'Poppins',
              color: FlutterFlowTheme.of(context).secondaryText,
            ),
        prefixIcon:
            Icon(icon, color: FlutterFlowTheme.of(context).secondaryText),
        suffixIcon: suffixIcon,
        filled: true,
        fillColor: Colors.white,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
              color: FlutterFlowTheme.of(context).alternate),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
              color: FlutterFlowTheme.of(context).primary, width: 2),
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
    );
  }
}

// ── Google Sign-In Button ─────────────────────────────────────────────────────
class _GoogleSignInButton extends StatelessWidget {
  final VoidCallback? onPressed;
  const _GoogleSignInButton({this.onPressed});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: double.infinity,
        height: 52,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: FlutterFlowTheme.of(context).alternate),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 4,
                offset: const Offset(0, 2))
          ],
        ),
        child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          Container(
            width: 24, height: 24,
            decoration: const BoxDecoration(
                color: Color(0xFF4285F4), shape: BoxShape.circle),
            child: const Center(
              child: Text('G',
                  style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Colors.white)),
            ),
          ),
          const SizedBox(width: 10),
          Text('Continuar con Google',
              style: FlutterFlowTheme.of(context).bodyMedium.override(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w600,
                  )),
        ]),
      ),
    );
  }
}
