/// Small helpers shared by the JSON models.
library;

typedef JsonMap = Map<String, dynamic>;

/// Reads `json[key]` as a list of objects and maps each one with [fromJson].
/// A missing key is treated as an empty list.
List<T> parseList<T>(
  JsonMap json,
  String key,
  T Function(JsonMap item) fromJson,
) {
  final raw = json[key] as List<dynamic>? ?? const [];
  return raw.map((item) => fromJson(item as JsonMap)).toList();
}

/// JSON numbers may arrive as `int` (e.g. `45`) or `double` (`45.0`).
double parseDouble(Object? value, [double fallback = 0]) =>
    (value as num?)?.toDouble() ?? fallback;
