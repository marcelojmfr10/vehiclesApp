import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vehicles_app/components/common.dart';
import 'package:vehicles_app/models/vehicle_photo.dart';
import 'package:vehicles_app/providers/carousel_provider.dart';

class PhotoCarousel extends ConsumerWidget {
  const PhotoCarousel({
    super.key,
    required this.vehicleId,
    required this.photos,
  });

  final int vehicleId;
  final List<VehiclePhoto> photos;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (photos.isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(10),
        child: Image.asset('assets/noimage.png', height: 160),
      );
    }
    final controller = ref.watch(carouselControllerProvider(vehicleId));
    final current = ref.watch(carouselIndexProvider(vehicleId));
    return Column(
      children: [
        const SizedBox(height: 10),
        CarouselSlider(
          carouselController: controller,
          options: CarouselOptions(
            height: 200,
            autoPlay: photos.length > 1,
            autoPlayInterval: const Duration(seconds: 3),
            enlargeCenterPage: true,
            onPageChanged: (index, _) =>
                ref.read(carouselIndexProvider(vehicleId).notifier).set(index),
          ),
          items: [
            for (final photo in photos)
              NetImage(photo.imageFullPath, size: 300, radius: 20),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            for (var i = 0; i < photos.length; i++)
              GestureDetector(
                onTap: () => controller.animateToPage(i),
                child: Container(
                  width: 12,
                  height: 12,
                  margin: const EdgeInsets.symmetric(
                    vertical: 8,
                    horizontal: 4,
                  ),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.black.withValues(
                      alpha: current == i ? 0.9 : 0.4,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}
