class AppConstants {
  AppConstants._();

  static const String appName = 'RutManager';
  static const String appTagline = 'Tu negocio en orden';
  static const String appVersion = '1.0.0';

  // Supabase - TODO: Replace with actual values
  static const String supabaseUrl = 'YOUR_SUPABASE_URL';
  static const String supabaseAnonKey = 'YOUR_SUPABASE_ANON_KEY';

  // Defaults
  static const int defaultMinStock = 5;
  static const int maxProductsFreePlan = 999999; // Sin limite por ahora

  // Payment methods
  static const List<String> paymentMethods = [
    'Efectivo',
    'Transferencia',
    'Debito',
    'Credito',
  ];

  // Expense categories
  static const List<String> expenseCategories = [
    'Arriendo',
    'Servicios',
    'Sueldos',
    'Insumos',
    'Transporte',
    'Marketing',
    'Otro',
  ];
}
