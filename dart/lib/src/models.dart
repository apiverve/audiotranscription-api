/// Response models for the Audio Transcription API.

/// API Response wrapper.
class AudiotranscriptionResponse {
  final String status;
  final dynamic error;
  final AudiotranscriptionData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  AudiotranscriptionResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory AudiotranscriptionResponse.fromJson(Map<String, dynamic> json) => AudiotranscriptionResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? AudiotranscriptionData.fromJson(json['data']) : null,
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

/// Response data for the Audio Transcription API.

class AudiotranscriptionData {
  String? text;
  String? language;
  num? languageProbability;
  num? duration;
  num? offset;
  num? processedSeconds;
  num? speechSeconds;
  bool? truncated;
  dynamic nextOffset;
  num? wordCount;
  num? segmentCount;
  List<AudiotranscriptionDataSegmentsItem>? segments;
  num? billedMinutes;
  String? model;

  AudiotranscriptionData({
    this.text,
    this.language,
    this.languageProbability,
    this.duration,
    this.offset,
    this.processedSeconds,
    this.speechSeconds,
    this.truncated,
    this.nextOffset,
    this.wordCount,
    this.segmentCount,
    this.segments,
    this.billedMinutes,
    this.model,
  });

  factory AudiotranscriptionData.fromJson(Map<String, dynamic> json) => AudiotranscriptionData(
      text: json['text'],
      language: json['language'],
      languageProbability: json['languageProbability'],
      duration: json['duration'],
      offset: json['offset'],
      processedSeconds: json['processedSeconds'],
      speechSeconds: json['speechSeconds'],
      truncated: json['truncated'],
      nextOffset: json['nextOffset'],
      wordCount: json['wordCount'],
      segmentCount: json['segmentCount'],
      segments: (json['segments'] as List?)?.map((e) => AudiotranscriptionDataSegmentsItem.fromJson(e)).toList(),
      billedMinutes: json['billedMinutes'],
      model: json['model'],
    );
}

class AudiotranscriptionDataSegmentsItem {
  num? start;
  num? end;
  String? text;
  num? confidence;

  AudiotranscriptionDataSegmentsItem({
    this.start,
    this.end,
    this.text,
    this.confidence,
  });

  factory AudiotranscriptionDataSegmentsItem.fromJson(Map<String, dynamic> json) => AudiotranscriptionDataSegmentsItem(
      start: json['start'],
      end: json['end'],
      text: json['text'],
      confidence: json['confidence'],
    );
}

class AudiotranscriptionRequest {
  String? audio;

  AudiotranscriptionRequest({
    this.audio,
  });

  Map<String, dynamic> toJson() => {
      if (audio != null) 'audio': audio,
    };
}
