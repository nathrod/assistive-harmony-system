class GuitarShape {
  final String id;
  final String chordName;
  final String name;
  final String positionLabel;

  /// Casas das 6 cordas na ordem:
  /// E, A, D, G, B, e
  ///
  /// null = corda abafada (X)
  /// 0 = corda solta
  /// > 0 = casa pressionada
  final List<int?> frets;

  /// Primeira casa mostrada no diagrama.
  final int baseFret;

  const GuitarShape({
    required this.id,
    required this.chordName,
    required this.name,
    required this.positionLabel,
    required this.frets,
    this.baseFret = 1,
  });
}