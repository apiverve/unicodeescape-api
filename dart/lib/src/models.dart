/// Response models for the Unicode Escape/Unescape API.

/// API Response wrapper.
class UnicodeescapeResponse {
  final String status;
  final dynamic error;
  final UnicodeescapeData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  UnicodeescapeResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory UnicodeescapeResponse.fromJson(Map<String, dynamic> json) => UnicodeescapeResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? UnicodeescapeData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the Unicode Escape/Unescape API.

class UnicodeescapeData {
  String? action;
  String? original;
  String? escaped;
  num? characterCount;
  List<UnicodeescapeDataUnicodePointsItem>? unicodePoints;

  UnicodeescapeData({
    this.action,
    this.original,
    this.escaped,
    this.characterCount,
    this.unicodePoints,
  });

  factory UnicodeescapeData.fromJson(Map<String, dynamic> json) => UnicodeescapeData(
      action: json['action'],
      original: json['original'],
      escaped: json['escaped'],
      characterCount: json['character_count'],
      unicodePoints: (json['unicode_points'] as List?)?.map((e) => UnicodeescapeDataUnicodePointsItem.fromJson(e)).toList(),
    );
}

class UnicodeescapeDataUnicodePointsItem {
  String? char;
  String? unicode;
  String? codepoint;

  UnicodeescapeDataUnicodePointsItem({
    this.char,
    this.unicode,
    this.codepoint,
  });

  factory UnicodeescapeDataUnicodePointsItem.fromJson(Map<String, dynamic> json) => UnicodeescapeDataUnicodePointsItem(
      char: json['char'],
      unicode: json['unicode'],
      codepoint: json['codepoint'],
    );
}

class UnicodeescapeRequest {
  String text;
  String? action;

  UnicodeescapeRequest({
    required this.text,
    this.action,
  });

  Map<String, dynamic> toJson() => {
      'text': text,
      if (action != null) 'action': action,
    };
}
