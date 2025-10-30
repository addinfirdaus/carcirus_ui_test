import 'package:carcirus_ui_test/views/home_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/booking_dialog_controller.dart';
import '../controllers/pick_car_controller.dart';
import 'home_content.dart';

class PickCarPage extends StatelessWidget {
  const PickCarPage({super.key});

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

    return WillPopScope(
      // Mencegat tombol back di device
      onWillPop: () async {
        // Arahkan ke halaman HomeContent
        // Get.off(() => const HomePage());
        Get.back();
        Get.offAllNamed('/homepage');

        return false; // cegah pop default
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Pick a Car',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              // Arahkan ke HomeContent juga
              // Get.off(() => const HomePage());
              Get.offAllNamed('/homepage');
            },
          ),
        ),
        backgroundColor: Colors.white,
        body: Column(
          children: [
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                itemCount: cars.length,
                itemBuilder: (context, index) {
                  final car = cars[index];

                  return Obx(() {
                    final isSelected = controller.selectedIndex.value == index;

                    return GestureDetector(
                      onTap: () => controller.selectCar(index),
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
              child: Obx(
                    () => ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: controller.selectedIndex.value == -1
                        ? Colors.grey
                        : const Color(0xFF3DBC81),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  onPressed: () {
                    showBookingDialog(context);
                  },

                  child: const Text(
                    'Book Now',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
