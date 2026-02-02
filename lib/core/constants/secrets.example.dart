// API Keys and Secrets Template
//
// SETUP INSTRUCTIONS:
// 1. Copy this file to 'secrets.dart' in the same directory
// 2. Replace the placeholder values with your actual API keys
// 3. Never commit secrets.dart to version control (it's gitignored)
//
// Get your keys from:
// - Supabase: https://supabase.com/dashboard (Project Settings > API)
// - Strava: https://www.strava.com/settings/api
// - OpenAI: https://platform.openai.com/api-keys
// - RevenueCat: https://app.revenuecat.com (if using subscriptions)

class Secrets {
  Secrets._();

  // Supabase
  static const String supabaseUrl = 'https://your-project.supabase.co';
  static const String supabaseAnonKey = 'your-supabase-anon-key';

  // Strava OAuth
  static const String stravaClientId = 'your-strava-client-id';
  static const String stravaClientSecret = 'your-strava-client-secret';

  // OpenAI
  static const String openaiApiKey = 'sk-your-openai-api-key';

  // RevenueCat (optional - for subscriptions)
  static const String revenueCatApiKey = 'your-revenuecat-api-key';
}
