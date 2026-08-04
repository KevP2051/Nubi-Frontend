class Validators {
  const Validators._();

  static final _email = RegExp(r'^[\w.+-]+@[\w-]+\.[\w.-]+$');

  static String? email(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'El correo es obligatorio';
    if (!_email.hasMatch(v)) return 'Ese correo no parece válido';
    if (v.length > 255) return 'El correo es demasiado largo';
    return null;
  }

  static String? loginPassword(String? value) {
    if ((value ?? '').isEmpty) return 'La contraseña es obligatoria';
    return null;
  }

  static String? newPassword(String? value) {
    final v = value ?? '';
    if (v.isEmpty) return 'La contraseña es obligatoria';
    if (v.length < 8) return 'Debe tener al menos 8 caracteres';
    if (v.length > 72) return 'La contraseña es demasiado larga';
    return null;
  }

  static String? confirmPassword(String? value, String other) {
    if ((value ?? '').isEmpty) return 'Confirma tu contraseña';
    if (value != other) return 'Las contraseñas no coinciden';
    return null;
  }

  static String? fullName(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'El nombre es obligatorio';
    if (v.length > 120) return 'El nombre es demasiado largo';
    return null;
  }

  static String? required(String? value, {String message = 'Campo obligatorio'}) {
    if ((value ?? '').trim().isEmpty) return message;
    return null;
  }
}