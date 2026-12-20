import 'package:vehicles_app/models/brand.dart';
import 'package:vehicles_app/models/history.dart';
import 'package:vehicles_app/models/vehicle_photo.dart';
import 'package:vehicles_app/models/vehicle_type.dart';

class Vehicle {
  int id = 0;
  VehicleType vehicleType = VehicleType(id: 0, description: '');
  Brand brand = Brand(id: 0, description: '');
  int model = 0;
  String plaque = '';
  String line = '';
  String color = '';
  String? remarks = '';
  List<VehiclePhoto> vehiclePhotos = [];
  int vehiclePhotosCount = 0;
  String imageFullPath = '';
  List<History> histories = [];
  int historiesCount = 0;

  Vehicle({
    required this.id,
    required this.vehicleType,
    required this.brand,
    required this.model,
    required this.plaque,
    required this.line,
    required this.color,
    required this.remarks,
    required this.vehiclePhotos,
    required this.vehiclePhotosCount,
    required this.imageFullPath,
    required this.histories,
    required this.historiesCount,
  });

  Vehicle.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    vehicleType = VehicleType.fromJson(json['vehicleType']);
    brand = Brand.fromJson(json['brand']);
    model = json['model'];
    plaque = json['plaque'];
    line = json['line'];
    color = json['color'];
    remarks = json['remarks'];
    if (json['vehiclePhotos'] != null) {
      vehiclePhotos = [];
      json['vehiclePhotos'].forEach((v) {
        vehiclePhotos.add(VehiclePhoto.fromJson(v));
      });
    }
    vehiclePhotosCount = json['vehiclePhotosCount'];
    imageFullPath = json['imageFullPath'];
    if (json['histories'] != null) {
      histories = [];
      json['histories'].forEach((v) {
        histories.add(History.fromJson(v));
      });
    }
    historiesCount = json['historiesCount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['vehicleType'] = vehicleType.toJson();
    data['brand'] = brand.toJson();
    data['model'] = model;
    data['plaque'] = plaque;
    data['line'] = line;
    data['color'] = color;
    data['remarks'] = remarks;
    data['vehiclePhotos'] = vehiclePhotos.map((v) => v.toJson()).toList();
    data['vehiclePhotosCount'] = vehiclePhotosCount;
    data['imageFullPath'] = imageFullPath;
    data['histories'] = histories.map((v) => v.toJson()).toList();
    data['historiesCount'] = historiesCount;
    return data;
  }
}
