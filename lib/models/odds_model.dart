class OddsModel {
  final double domicile;
  final double nul;
  final double exterieur;
  final double? plus1_5;
  final double? plus2_5;
  final double? plus3_5;
  final double? moins1_5;
  final double? moins2_5;
  final double? moins3_5;
  final double? btsOui;
  final double? btsNon;

  OddsModel({
    required this.domicile,
    required this.nul,
    required this.exterieur,
    this.plus1_5,
    this.plus2_5,
    this.plus3_5,
    this.moins1_5,
    this.moins2_5,
    this.moins3_5,
    this.btsOui,
    this.btsNon,
  });

  OddsModel copyWith({
    double? domicile,
    double? nul,
    double? exterieur,
  }) {
    return OddsModel(
      domicile: domicile ?? this.domicile,
      nul: nul ?? this.nul,
      exterieur: exterieur ?? this.exterieur,
      plus1_5: plus1_5,
      plus2_5: plus2_5,
      plus3_5: plus3_5,
      moins1_5: moins1_5,
      moins2_5: moins2_5,
      moins3_5: moins3_5,
      btsOui: btsOui,
      btsNon: btsNon,
    );
  }
}
