/// Response models for the Text to Color API.

/// API Response wrapper.
class TexttocolorResponse {
  final String status;
  final dynamic error;
  final TexttocolorData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  TexttocolorResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory TexttocolorResponse.fromJson(Map<String, dynamic> json) => TexttocolorResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? TexttocolorData.fromJson(json['data']) : null,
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

/// Response data for the Text to Color API.

class TexttocolorData {
  String? color;
  String? hex;
  String? rgb;
  String? hsl;
  String? cmyk;
  num? ansi16;
  String? matchType;
  TexttocolorDataChannels? channels;

  TexttocolorData({
    this.color,
    this.hex,
    this.rgb,
    this.hsl,
    this.cmyk,
    this.ansi16,
    this.matchType,
    this.channels,
  });

  factory TexttocolorData.fromJson(Map<String, dynamic> json) => TexttocolorData(
      color: json['color'],
      hex: json['hex'],
      rgb: json['rgb'],
      hsl: json['hsl'],
      cmyk: json['cmyk'],
      ansi16: json['ansi16'],
      matchType: json['matchType'],
      channels: json['channels'] != null ? TexttocolorDataChannels.fromJson(json['channels']) : null,
    );
}

class TexttocolorDataChannels {
  num? rgbChannels;
  num? cmykChannels;
  num? ansiChannels;
  num? hexChannels;
  num? hslChannels;

  TexttocolorDataChannels({
    this.rgbChannels,
    this.cmykChannels,
    this.ansiChannels,
    this.hexChannels,
    this.hslChannels,
  });

  factory TexttocolorDataChannels.fromJson(Map<String, dynamic> json) => TexttocolorDataChannels(
      rgbChannels: json['rgbChannels'],
      cmykChannels: json['cmykChannels'],
      ansiChannels: json['ansiChannels'],
      hexChannels: json['hexChannels'],
      hslChannels: json['hslChannels'],
    );
}

class TexttocolorRequest {
  String color;

  TexttocolorRequest({
    required this.color,
  });

  Map<String, dynamic> toJson() => {
      'color': color,
    };
}
