class UrlHelper {
  /// Retorna `true` se [input] representa uma URL válida para ser encurtada.
  ///
  /// Regras usadas:
  /// - não nula/nem vazia;
  /// - pode ser parseada por `Uri.tryParse`;
  /// - é absoluta (`uri.isAbsolute`) e possui host;
  /// - esquema permitido: `http` ou `https`.
  static bool isValidShortenableUrl(String? input) {
    if (input == null) return false;

    final trimmed = input.trim();
    if (trimmed.isEmpty) return false;

    final uri = Uri.tryParse(trimmed);
    if (uri == null) return false;

    // Deve ser absoluto (por exemplo: https://example.com)
    if (!uri.isAbsolute) return false;

    // Host obrigatório (evita strings como "http://")
    if (uri.host.isEmpty) return false;

    final scheme = uri.scheme.toLowerCase();
    if (scheme != 'http' && scheme != 'https') return false;

    return true;
  }
}
