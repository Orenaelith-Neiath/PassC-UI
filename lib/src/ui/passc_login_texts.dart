class PassCLoginTexts {
  const PassCLoginTexts({
    this.emailLabel = 'Correo electrónico',
    this.passwordLabel = 'Contraseña',
    this.submitLabel = 'Iniciar sesión',
    this.requiredField = 'Campo obligatorio',
    this.unexpectedError = 'No se pudo iniciar sesión. Inténtalo de nuevo.',
    this.showPasswordTooltip = 'Mostrar contraseña',
    this.hidePasswordTooltip = 'Ocultar contraseña',
  });

  final String emailLabel;
  final String passwordLabel;
  final String submitLabel;
  final String requiredField;
  final String unexpectedError;
  final String showPasswordTooltip;
  final String hidePasswordTooltip;
}