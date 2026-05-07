class UserModel {
  final String id;
  final String nom;
  final String prenom;
  final String email;
  final String telephone;
  final String avatar;
  final double solde;
  final int totalParis;
  final int parisGagnes;
  final int parisPerds;
  final DateTime dateInscription;

  UserModel({
    required this.id,
    required this.nom,
    required this.prenom,
    required this.email,
    required this.telephone,
    this.avatar = '',
    this.solde = 10000.0,
    this.totalParis = 0,
    this.parisGagnes = 0,
    this.parisPerds = 0,
    DateTime? dateInscription,
  }) : dateInscription = dateInscription ?? DateTime.now();

  String get nomComplet => '$prenom $nom';

  double get tauxReussite =>
      totalParis > 0 ? (parisGagnes / totalParis) * 100 : 0.0;

  UserModel copyWith({
    String? id,
    String? nom,
    String? prenom,
    String? email,
    String? telephone,
    String? avatar,
    double? solde,
    int? totalParis,
    int? parisGagnes,
    int? parisPerds,
    DateTime? dateInscription,
  }) {
    return UserModel(
      id: id ?? this.id,
      nom: nom ?? this.nom,
      prenom: prenom ?? this.prenom,
      email: email ?? this.email,
      telephone: telephone ?? this.telephone,
      avatar: avatar ?? this.avatar,
      solde: solde ?? this.solde,
      totalParis: totalParis ?? this.totalParis,
      parisGagnes: parisGagnes ?? this.parisGagnes,
      parisPerds: parisPerds ?? this.parisPerds,
      dateInscription: dateInscription ?? this.dateInscription,
    );
  }
}
