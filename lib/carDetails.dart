import 'package:flutter/material.dart';
import 'offerride.dart';

class CarDetailsPage extends StatefulWidget {
  const CarDetailsPage({super.key});

  @override
  State<CarDetailsPage> createState() => _CarDetailsPageState();
}

class _CarDetailsPageState extends State<CarDetailsPage> {
  String? selectedTransport;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/doodles 1.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Back Button
                        Align(
                          alignment: Alignment.topLeft,
                          child: IconButton(
                            icon: const Icon(
                              Icons.arrow_back_ios_new,
                              color: Colors.teal,
                            ),
                            onPressed: () => Navigator.pop(context),
                          ),
                        ),
                        const SizedBox(height: 5),

                        // Title
                        const Center(
                          child: Text(
                            "Car Details",
                            style: TextStyle(
                              color: Colors.teal,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),

                        // Upload License
                        const Text(
                          "Upload Licence",
                          style: TextStyle(color: Colors.black),
                        ),
                        const SizedBox(height: 5),
                        const DottedBorderContainer(),
                        const SizedBox(height: 10),

                        // Car Model
                        _buildCarField(
                          Icons.directions_car_filled_outlined,
                          'Car Model',
                        ),
                        const SizedBox(height: 10),

                        // Car Color
                        _buildCarField(
                          Icons.color_lens_outlined,
                          'Car Color',
                        ),
                        const SizedBox(height: 10),

                        // Car Number (Reg No)
                        _buildCarField(
                          Icons.confirmation_number_outlined,
                          'Car Number / Reg No',
                        ),
                        const SizedBox(height: 10),

                        // Mode of Transport
                        Container(
                          decoration: BoxDecoration(
                            color: const Color(0xFFF6F8FA),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: DropdownButtonFormField<String>(
                            decoration: const InputDecoration(
                              border: InputBorder.none,
                              prefixIcon: Icon(
                                Icons.commute_outlined,
                                color: Colors.grey,
                              ),
                            ),
                            value: selectedTransport,
                            hint: const Text("Mode Of Transport"),
                            items: const [
                              DropdownMenuItem(
                                value: "Car",
                                child: Text("Car"),
                              ),
                              DropdownMenuItem(
                                value: "Bike",
                                child: Text("Bike"),
                              ),
                            ],
                            onChanged: (value) {
                              setState(() {
                                selectedTransport = value;
                              });
                            },
                          ),
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),

                // REGISTER button (final)
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                      elevation: 3,
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const OfferRidePage(),
                        ),
                      );
                    },
                    child: const Text(
                      'Register',
                      style: TextStyle(fontSize: 18, color: Colors.white),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCarField(
      IconData icon,
      String hintText, {
        TextInputType? keyboardType,
      }) {
    return TextField(
      keyboardType: keyboardType,
      decoration: InputDecoration(
        prefixIcon: Icon(icon),
        hintText: hintText,
        filled: true,
        fillColor: const Color(0xFFF6F8FA),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}

// Custom upload box widget
class DottedBorderContainer extends StatelessWidget {
  const DottedBorderContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 110,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: Colors.black,
          width: 1.5,
        ),
        color: const Color(0xFFF6F8FA),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Icon(Icons.upload_file_outlined, color: Colors.black, size: 36),
          SizedBox(height: 5),
          Text(
            "Browse Files",
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            "JPG, PNG, or PDF up to 5MB",
            style: TextStyle(color: Colors.grey, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
