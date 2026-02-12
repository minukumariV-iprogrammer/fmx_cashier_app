
class Country {
  final String name;
  final String isoCode;
  final String dialCode;
  final String flagEmoji;

  Country({
    required this.name,
    required this.isoCode,
    required this.dialCode,
    required this.flagEmoji,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          other is Country &&
              runtimeType == other.runtimeType &&
              isoCode == other.isoCode;

  @override
  int get hashCode => isoCode.hashCode;

  @override
  String toString() => '$flagEmoji $name ($dialCode)';
}
