
class QParallaxAnimation {
  final String? animationType;
  final String? duration;
  final String? durationUnit;
  final String? delay;
  final String? delayUnit;

  const QParallaxAnimation({
    this.animationType,
    this.duration,
    this.durationUnit,
    this.delay,
    this.delayUnit,
  });

  factory QParallaxAnimation.fromJson(Map<String, dynamic> json) {
    return QParallaxAnimation(
      animationType: json['animationType']?.toString(),
      duration: json['duration']?.toString(),
      durationUnit: json['durationUnit']?.toString(),
      delay: json['delay']?.toString(),
      delayUnit: json['delayUnit']?.toString(),
    );
  }
}
