class Env {
  // Sur ÉMULATEUR Android on utilise 10.0.2.2
  static const apiBaseUrl = String.fromEnvironment('API_BASE_URL', defaultValue: 'http://10.0.2.2:3000');
}
