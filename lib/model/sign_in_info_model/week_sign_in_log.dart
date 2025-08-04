import 'package:freezed_annotation/freezed_annotation.dart';

part 'week_sign_in_log.freezed.dart';
part 'week_sign_in_log.g.dart';

@freezed
class WeekSignInLog with _$WeekSignInLog {
  factory WeekSignInLog({
    int? dayNo,
    int? status,
    bool? today,
    int? rewardIntegral,
  }) = _WeekSignInLog;

  factory WeekSignInLog.fromJson(Map<String, dynamic> json) =>
      _$WeekSignInLogFromJson(json);
}
