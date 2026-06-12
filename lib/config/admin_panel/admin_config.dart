// lib/features/utils/constant/admin_config.dart

class BAdminConfig {
  BAdminConfig._();

  static const List<String> adminEmails = [
    'm.sharjeelasif1435@gmail.com',
  ];

  static bool isAdmin(String? email) {
    if (email == null) return false;
    return adminEmails.contains(email.toLowerCase().trim());
  }
}