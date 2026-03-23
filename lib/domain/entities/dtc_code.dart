class DtcCode {
  final String code;
  final String description;
  final List<String> possibleCauses;
  final List<String> suggestedSolutions;

  DtcCode({
    required this.code,
    required this.description,
    this.possibleCauses = const [],
    this.suggestedSolutions = const [],
  });
}
