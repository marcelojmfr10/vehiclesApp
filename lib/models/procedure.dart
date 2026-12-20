class Procedure {
  int id = 0;
  String description = '';
  double price = 0;

  Procedure({required this.id, required this.description, required this.price});

  Procedure.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    description = json['description'];
    price = json['price'] + .0;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['description'] = description;
    data['price'] = price;
    return data;
  }
}
