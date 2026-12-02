class PassCRegisterTexts {
  const PassCRegisterTexts({
    this.emailLabel = 'Correo electrónico',
    this.passwordLabel = 'Contraseña',
    this.confirmPasswordLabel = 'Repite la contraseña',
    this.submitLabel = 'Crear cuenta',
    this.requiredField = 'Campo obligatorio',
    this.invalidEmail = 'Correo no válido',
    this.passwordLength = 'Entre 12 y 128 caracteres',
    this.passwordMismatch = 'Las contraseñas no coinciden',
    this.unexpectedError = 'No se pudo crear la cuenta. Inténtalo de nuevo.',
    this.showPasswordTooltip = 'Mostrar contraseña',
    this.hidePasswordTooltip = 'Ocultar contraseña',
  });

  final String emailLabel;
  final String passwordLabel;
  final String confirmPasswordLabel;
  final String submitLabel;
  final String requiredField;
  final String invalidEmail;
  final String passwordLength;
  final String passwordMismatch;
  final String unexpectedError;
  final String showPasswordTooltip;
  final String hidePasswordTooltip;
}