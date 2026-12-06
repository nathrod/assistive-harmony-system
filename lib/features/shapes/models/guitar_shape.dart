class GuitarShape {
  final String id;
  final String chordName;
  final String name;
  final String positionLabel;
  final String? ownerId;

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
    this.ownerId,
  });

  bool get isCustom => ownerId != null;

  Map<String, dynamic> toMap() {
    return {
      'chordName': chordName,
      'name': name,
      'positionLabel': positionLabel,
      'frets': frets,
      'baseFret': baseFret,
    };
  }

  factory GuitarShape.fromMap({
    required String id,
    required Map<String, dynamic> data,
    String? ownerId,
  }) {
    return GuitarShape(
      id: id,
      chordName: data['chordName'] as String,
      name: data['name'] as String,
      positionLabel: data['positionLabel'] as String,
      frets: List<int?>.from(data['frets'] as List),
      baseFret: data['baseFret'] as int,
      ownerId: ownerId,
    );
  }
}