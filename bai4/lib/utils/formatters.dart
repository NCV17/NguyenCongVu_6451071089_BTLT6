class Formatters {
  static String formatPrice(double price) {
    return '\$${price.toStringAsFixed(2)}';
  }
}
