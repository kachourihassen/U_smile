class RegionalRankingModel {
  int? userId;
  String? firstName;
  String? lastName;
  int? total;
  int? position;
  String? image;

  RegionalRankingModel(
      {this.userId,
      this.firstName,
      this.lastName,
      this.total,
      this.position,
      this.image});

  RegionalRankingModel.fromJson(Map<String, dynamic> json) {
    userId = json['user_id'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    total = json['total'];
    position = json['position'];
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['user_id'] = this.userId;
    data['first_name'] = this.firstName;
    data['last_name'] = this.lastName;
    data['total'] = this.total;
    data['position'] = this.position;
    data['image'] = this.image;
    return data;
  }
}
