class VehiclePhoto {
  int id = 0;
  String imageId = '';
  String imageFullPath = '';

  VehiclePhoto({
    required this.id,
    required this.imageId,
    required this.imageFullPath,
  });

  VehiclePhoto.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    imageId = json['imageId'];
    imageFullPath = json['imageFullPath'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['imageId'] = imageId;
    data['imageFullPath'] = imageFullPath;
    return data;
  }
}
