class Zipcode {
  int? id;
  int? zipCode;
  String? name;
  String? region;
  Null deletedAt;
  Null createdAt;
  Null updatedAt;

  Zipcode(
      {this.id,
      this.zipCode,
      this.name,
      this.region,
      this.deletedAt,
      this.createdAt,
      this.updatedAt});

  Zipcode.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    zipCode = json['zip_code'];
    name = json['name'];
    region = json['region'];
    deletedAt = json['deleted_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['zip_code'] = this.zipCode;
    data['name'] = this.name;
    data['region'] = this.region;
    data['deleted_at'] = this.deletedAt;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}
