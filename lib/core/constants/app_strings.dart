class AppStrings {
  AppStrings._();

  // App
  static const String appName = 'Sénégal Express';
  static const String appSlogan = 'Votre transport porte-à-porte partout au Sénégal';

  // Authentification
  static const String welcome = 'Bienvenue';
  static const String login = 'Connexion';
  static const String register = 'Inscription';
  static const String logout = 'Déconnexion';
  static const String email = 'Email';
  static const String password = 'Mot de passe';
  static const String confirmPassword = 'Confirmer le mot de passe';
  static const String forgotPassword = 'Mot de passe oublié ?';
  static const String firstName = 'Prénom';
  static const String lastName = 'Nom';
  static const String phone = 'Téléphone';
  static const String loginButton = 'Se connecter';
  static const String registerButton = "S'inscrire";
  static const String noAccount = "Pas de compte ? S'inscrire";
  static const String hasAccount = 'Avez-vous déjà un compte ? Connexion';

  // Écran d'accueil
  static const String bookTrip = 'Réserver un trajet';
  static const String becomeDriver = 'Devenir chauffeur';

  // Messages
  static const String success = 'Succès';
  static const String error = 'Erreur';
  static const String loading = 'Chargement...';

  // Messages de validation
  static const String emailRequired = 'Veuillez renseigner votre email';
  static const String emailInvalid = 'Adresse email invalide';
  static const String passwordRequired = 'Veuillez saisir votre mot de passe';
  static const String passwordTooShort = 'Au moins 6 caractères requis';
  static const String firstNameRequired = 'Veuillez saisir votre prénom';
  static const String lastNameRequired = 'Veuillez saisir votre nom';
  static const String phoneRequired = 'Veuillez saisir votre numéro';
  static const String phoneInvalid = 'Numéro de téléphone invalide';
  static const String phoneInvalidFormat = 'Le numéro doit commencer par 77, 78, 70 ou 76';
  static const String passwordsDontMatch = 'Les mots de passe ne correspondent pas';

  // Régions du Sénégal
  static const List<String> regions = [
    'Dakar',
    'Thiès',
    'Saint-Louis',
    'Kaolack',
    'Ziguinchor',
    'Louga',
    'Fatick',
    'Kolda',
    'Matam',
    'Tambacounda',
  ];
}