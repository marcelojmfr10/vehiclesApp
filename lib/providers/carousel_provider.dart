import 'package:carousel_slider/carousel_slider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'carousel_provider.g.dart';

@riverpod
CarouselSliderController carouselController(Ref ref, int vehicleId) =>
    CarouselSliderController();

@riverpod
class CarouselIndex extends _$CarouselIndex {
  @override
  int build(int vehicleId) => 0;

  void set(int index) => state = index;
}
