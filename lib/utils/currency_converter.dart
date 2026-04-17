class CurrencyConverter {
  static const double exchangeRate = 1.35; // 1 USD = 1.35 CAD

  static double usdToCad(double usd) {
    return usd * exchangeRate;
  }

  static double cadToUsd(double cad) {
    return cad / exchangeRate;
  }
}