import '/flutter_flow/flutter_flow_model.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'login_page_widget.dart' show LoginPageWidget;

class LoginPageModel extends FlutterFlowModel<LoginPageWidget> {
  // Controllers
  TextEditingController? emailController;
  TextEditingController? passwordController;
  TextEditingController? nameController;
  FocusNode? emailFocus;
  FocusNode? passwordFocus;
  FocusNode? nameFocus;

  // State
  bool passwordVisible = false;
  bool isRegister = false;
  bool isLoading = false;
  String? errorMessage;

  @override
  void initState(BuildContext context) {
    nameController = TextEditingController();
    nameFocus = FocusNode();
  }

  @override
  void dispose() {
    emailController?.dispose();
    passwordController?.dispose();
    nameController?.dispose();
    emailFocus?.dispose();
    passwordFocus?.dispose();
    nameFocus?.dispose();
  }

  String _authError(String code) {
    switch (code) {
      case 'user-not-found': return 'No existe cuenta con ese correo.';
      case 'wrong-password': return 'Contraseña incorrecta.';
      case 'email-already-in-use': return 'Ese correo ya está registrado.';
      case 'weak-password': return 'La contraseña debe tener al menos 6 caracteres.';
      case 'invalid-email': return 'El correo electrónico no es válido.';
      default: return 'Error al iniciar sesión. Intenta de nuevo.';
    }
  }

  Future<void> submit(BuildContext context, VoidCallback refresh) async {
    isLoading = true;
    errorMessage = null;
    refresh();
    // Simulación — conectar con Firebase Auth aquí
    await Future.delayed(const Duration(milliseconds: 800));
    isLoading = false;
    refresh();
    if (context.mounted) {
      context.go('/misMascotas');
    }
  }

  Future<void> signInWithGoogle(BuildContext context) async {
    isLoading = true;
    await Future.delayed(const Duration(milliseconds: 600));
    isLoading = false;
    if (context.mounted) context.go('/misMascotas');
  }

  Future<void> resetPassword(BuildContext context) async {
    if (emailController?.text.isEmpty ?? true) {
      errorMessage = 'Ingresa tu correo primero.';
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('📧 Correo de recuperación enviado')),
    );
  }
}
