class ClientData {
  ClientData({
    required this.codesPostaux,
    required this.formesJuridiques,
    required this.civilites,
  });
  late final List<CodesPostaux> codesPostaux;
  late final List<FormesJuridiques> formesJuridiques;
  late final List<Civilites> civilites;
  
  ClientData.fromJson(Map<String, dynamic> json){
    codesPostaux = List.from(json['codes_postaux']).map((e)=>CodesPostaux.fromJson(e)).toList();
    formesJuridiques = List.from(json['formes_juridiques']).map((e)=>FormesJuridiques.fromJson(e)).toList();
    civilites = List.from(json['civilites']).map((e)=>Civilites.fromJson(e)).toList();
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['codes_postaux'] = codesPostaux.map((e)=>e.toJson()).toList();
    _data['formes_juridiques'] = formesJuridiques.map((e)=>e.toJson()).toList();
    _data['civilites'] = civilites.map((e)=>e.toJson()).toList();
    return _data;
  }
}

class CodesPostaux {
  CodesPostaux({
    required this.id,
    required this.codePostal,
    required this.localite,
  });
  late final int id;
  late final String codePostal;
  late final String localite;
  
  CodesPostaux.fromJson(Map<String, dynamic> json){
    id = json['id'];
    codePostal = json['code_postal'];
    localite = json['localite'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['id'] = id;
    _data['code_postal'] = codePostal;
    _data['localite'] = localite;
    return _data;
  }
}

class FormesJuridiques {
  FormesJuridiques({
    required this.id,
    required this.nom,
    required this.affichage,
  });
  late final int id;
  late final String nom;
  late final String affichage;
  
  FormesJuridiques.fromJson(Map<String, dynamic> json){
    id = json['id'];
    nom = json['nom'];
    affichage = json['affichage'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['id'] = id;
    _data['nom'] = nom;
    _data['affichage'] = affichage;
    return _data;
  }
}

class Civilites {
  Civilites({
    required this.id,
    required this.nom,
    required this.affichage,
  });
  late final int id;
  late final String nom;
  late final String affichage;
  
  Civilites.fromJson(Map<String, dynamic> json){
    id = json['id'];
    nom = json['nom'];
    affichage = json['affichage'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['id'] = id;
    _data['nom'] = nom;
    _data['affichage'] = affichage;
    return _data;
  }
}