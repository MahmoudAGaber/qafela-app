class RegexManager {
  static final intRegex = RegExp(r'^\d+$');
  static final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
  static final priceRegex = RegExp(r'^\d+(\.\d{1,2})?$');
  static final phoneRegex = RegExp(r'^[0-9]+$');
}
