import 'package:carcirus_ui_test/controllers/pick_car_dialog_controller.dart';
import 'package:carcirus_ui_test/views/pick_car_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../controllers/pickup_controller.dart';

class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    // Ubah warna status bar agar senada dengan header
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Color(0xFF123C88),
        statusBarIconBrightness: Brightness.light,
      ),
    );
    final PickupController pickupController = Get.put(PickupController());

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                Container(color: Color(0xFF123C88), height: 300),
                // ===== BAGIAN BIRU (HEADER + CARD PICKUP) =====
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 28,
                  ),
                  decoration: const BoxDecoration(
                    color: Colors.transparent,
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(24),
                      bottomRight: Radius.circular(24),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Image.asset(
                        'assets/images/logo_carcirus.png',
                        height: 36,
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'Looking for a car rental?',
                        style: TextStyle(
                          fontSize: 22,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        "Book now and enjoy 10% off your first week's rental!",
                        style: TextStyle(color: Colors.white, fontSize: 14),
                      ),
                      const SizedBox(height: 20),

                      // ==== CARD PICKUP ====
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 8,
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Pick-up Date
                            const Text(
                              'Pick-up date',
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 8),
                            TextField(
                              readOnly: true,
                              controller: pickupController.dateController,
                              decoration: InputDecoration(
                                hintText: 'Select pickup date',
                                suffixIcon: const Icon(Icons.calendar_today),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              onTap: () => pickupController.selectDate(context),
                            ),

                            const SizedBox(height: 16),

                            // Pick-up Time
                            const Text(
                              'Pick-up time',
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 8),
                            TextField(
                              readOnly: true,
                              controller: pickupController.timeController,
                              decoration: InputDecoration(
                                hintText: 'Select pickup time',
                                suffixIcon: const Icon(Icons.access_time),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              onTap: () => pickupController.selectTime(context),
                            ),
                            const SizedBox(height: 20),
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF3DBC81),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 14,
                                  ),
                                ),
                                onPressed: () {
                                  Get.dialog(
                                    const PickCarPageDialog(),
                                    barrierDismissible: false,
                                    // tidak bisa tutup klik luar
                                    transitionDuration: const Duration(
                                      milliseconds: 400,
                                    ),
                                    transitionCurve: Curves.easeInOut,
                                  );
                                },

                                child: const Text(
                                  'Select My Car',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            // ===== WHY CARCIRUS =====
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text.rich(
                    TextSpan(
                      text: 'Why ',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                      children: [
                        TextSpan(
                          text: 'CarCirus',
                          style: TextStyle(color: Color(0xFF3DBC81)),
                        ),
                      ],
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),

                  // CENTERED GRID FITUR
                  Center(
                    child: Wrap(
                      alignment: WrapAlignment.center,
                      spacing: 40,
                      runSpacing: 24,
                      children: [
                        _featureItem(
                          'assets/icons/money.png',
                          'Start with \$300/\nweek',
                        ),
                        _featureItem(
                          'assets/icons/price.png',
                          'Reasonable price',
                        ),
                        _featureItem(
                          'assets/icons/car.png',
                          'Well maintained\ncars',
                        ),
                        _featureItem(
                          'assets/icons/mileage.png',
                          'Drive with\nunlimited mileage',
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),

            // ===== HOW TO RENT CAR =====
            Padding(
              padding: const EdgeInsets.only(left: 20, bottom: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'How to rent car',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 16),

                  // ===== HORIZONTAL SCROLL VIEW =====
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _rentStep(
                          '1',
                          'Find your ride',
                          "Set your pick-up date & time. Tap ‘Book Now’ to make a reservation for available car.",
                        ),
                        _rentStep(
                          '2',
                          'Fill the submission form',
                          "You can fill the form submission and we are going to make sure you are provided by our services.",
                        ),
                        _rentStep(
                          '3',
                          'Sign your digital contract',
                          "Adjust your budget and start to sign the contract. Pickup your car (Available location at San Francisco).",
                        ),
                        _rentStep(
                          '4',
                          'Drive free with happiness',
                          "CarCirus will help you to experience the best rent services.",
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _rentStep(String number, String title, String description) {
    return ConstrainedBox(
      constraints: const BoxConstraints(
        minHeight: 170, // tinggi minimal biar sejajar
      ),
      child: Container(
        width: 220,
        margin: const EdgeInsets.only(right: 16),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade300),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Circle number
            Container(
              width: 30,
              height: 30,
              decoration: const BoxDecoration(
                color: Color(0xFF3DBC81),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  number,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 15,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              description,
              style: const TextStyle(
                fontSize: 13,
                color: Colors.black54,
                height: 1.3,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _featureItem(String iconPath, String title) {
    return SizedBox(
      width: 140,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(iconPath, width: 36, height: 36),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(fontSize: 14, color: Colors.black87),
            ),
          ),
        ],
      ),
    );
  }
}
