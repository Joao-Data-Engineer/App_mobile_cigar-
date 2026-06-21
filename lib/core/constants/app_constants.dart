class AppConstants {
  // Colecciones Firestore
  static const String productsCollection = 'products';
  static const String categoriasCollection = 'categorias';

  // Mensajes de error en español
  static const String errorGenerico = 'Ocurrió un error. Intenta de nuevo.';
  static const String errorRed = 'Sin conexión. Verifica tu internet.';
  static const String errorCredenciales = 'Correo o contraseña incorrectos.';
  static const String errorCorreoEnUso = 'Este correo ya está registrado.';
  static const String errorCorreoInvalido = 'Ingresa un correo válido.';
  static const String errorContrasenaCorta =
      'La contraseña debe tener al menos 6 caracteres.';
  static const String errorCamposVacios = 'Completa todos los campos.';
  static const String errorContrasenaNoCoincide =
      'Las contraseñas no coinciden.';

  // Textos UI
  static const String appName = 'Cigar Store';
  static const String disponible = 'Disponible';
  static const String agotado = 'Agotado';
}
