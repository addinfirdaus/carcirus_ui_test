import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/pick_car_controller.dart';
import '../controllers/booking_dialog_controller.dart';

class PickCarPageDialog extends StatelessWidget {
  const PickCarPageDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final PickCarController controller = Get.put(PickCarController());

    final List<Map<String, dynamic>> cars = [
      {
        'name': 'Economic',
        'model': 'Nissan Sentra Or Similar',
        'price': 300,
        'image': 'assets/images/nissan.png',
      },
      {
        'name': 'Hybrid',
        'model': 'Toyota Prius Or Similar',
        'price': 350,
        'image': 'assets/images/toyota.png',
      },
      {
        'name': 'SUV',
        'model': 'Nissan Pathfinder Or Similar',
        'price': 400,
        'image': 'assets/images/pathfinder.png',
      },
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                itemCount: cars.length + 1, // +1 untuk header
                itemBuilder: (context, index) {
                  // === Bagian HEADER (AppBar scrollable) ===
                  if (index == 0) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.arrow_back),
                            onPressed: () {
                              Get.back();
                            },
                          ),
                          const Expanded(
                            child: Center(
                              child: Text(
                                'Pick a Car',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 48),
                          // supaya seimbang dgn tombol kiri
                        ],
                      ),
                    );
                  }

                  // === List Item Mobil ===
                  final car = cars[index - 1];
                  return Obx(() {
                    final isSelected =
                        controller.selectedIndex.value == index - 1;
                    return GestureDetector(
                      onTap: () => controller.selectCar(index - 1),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        margin: const EdgeInsets.only(bottom: 16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border.all(
                            color: isSelected
                                ? const Color(0xFF3DBC81)
                                : Colors.grey.shade300,
                            width: isSelected ? 2.5 : 1.0,
                          ),
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            children: [
                              Stack(
                                alignment: Alignment.topRight,
                                children: [
                                  Image.asset(
                                    car['image']!,
                                    height: 120,
                                    fit: BoxFit.contain,
                                  ),
                                  if (isSelected)
                                    Container(
                                      margin: const EdgeInsets.all(4),
                                      decoration: const BoxDecoration(
                                        color: Color(0xFF3DBC81),
                                        shape: BoxShape.circle,
                                      ),
                                      padding: const EdgeInsets.all(4),
                                      child: const Icon(
                                        Icons.check,
                                        color: Colors.white,
                                        size: 16,
                                      ),
                                    ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        car['name']!,
                                        style: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        car['model']!,
                                        style: const TextStyle(
                                          color: Colors.grey,
                                          fontSize: 13,
                                        ),
                                      ),
                                    ],
                                  ),
                                  RichText(
                                    text: TextSpan(
                                      text: '\$${car['price']}',
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black,
                                      ),
                                      children: const [
                                        TextSpan(
                                          text: '/week',
                                          style: TextStyle(
                                            color: Colors.grey,
                                            fontWeight: FontWeight.normal,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  });
                },
              ),
            ),

            // === BOOK NOW BUTTON ===
            Container(
              width: double.infinity,
              margin: const EdgeInsets.all(16),
              child: Obx(() {
                final isEnabled = controller.selectedIndex.value != -1;
                return ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isEnabled
                        ? const Color(0xFF3DBC81)
                        : Colors.grey.shade400,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  onPressed: isEnabled
                      ? () {
                    Get.back(); // Tutup dialog PickCar
                    showBookingDialog(context);
                  }
                      : null, // disable kalau belum pilih
                  child: const Text(
                    'Book Now',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
