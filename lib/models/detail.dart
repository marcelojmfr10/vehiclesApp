import 'package:vehicles_app/models/procedure.dart';

class Detail {
  int id = 0;
  Procedure procedure = Procedure(id: 0, description: '', price: 0);
  double laborPrice = 0;
  double sparePartsPrice = 0;
  double totalPrice = 0;
  String? remarks = '';

  Detail({
    required this.id,
    required this.procedure,
    required this.laborPrice,
    required this.sparePartsPrice,
    required this.totalPrice,
    required this.remarks,
  });

  Detail.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    procedure = Procedure.fromJson(json['procedure']);
    laborPrice = json['laborPrice'] + .0;
    sparePartsPrice = json['sparePartsPrice'] + .0;
    totalPrice = json['totalPrice'] + .0;
    remarks = json['remarks'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['procedure'] = procedure.toJson();
    data['laborPrice'] = laborPrice;
    data['sparePartsPrice'] = sparePartsPrice;
    data['totalPrice'] = totalPrice;
    data['remarks'] = remarks;
    return data;
  }
}
