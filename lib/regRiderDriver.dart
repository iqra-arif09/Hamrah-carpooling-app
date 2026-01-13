import 'package:flutter/material.dart';
import 'carDetails.dart';

class DriverRiderRegisterPage extends StatefulWidget {
  const DriverRiderRegisterPage({super.key});

  @override
  State<DriverRiderRegisterPage> createState() =>
      _DriverRiderRegisterPageState();
}

class _DriverRiderRegisterPageState extends State<DriverRiderRegisterPage> {
  bool _obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/doodles 1.png'), // 🖼️ Background image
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
                            icon: const Icon(Icons.arrow_back_ios_new,
                                color: Colors.teal),
                            onPressed: () => Navigator.pop(context),
                          ),
                        ),

                        const SizedBox(height: 5),

                        // Title
                        const Center(
                          child: Text(
                            "Register As Driver/Rider",
                            style: TextStyle(
                              color: Colors.teal,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),

                        // First Name
                        _buildTextField(Icons.person_outline, 'First Name'),
                        const SizedBox(height: 10),

                        // Last Name
                        _buildTextField(Icons.person_outline, 'Last Name'),
                        const SizedBox(height: 10),

                        // DSU Reg ID
                        _buildTextField(Icons.badge_outlined, 'DSU Reg ID'),
                        const SizedBox(height: 10),

                        // Phone Number
                        _buildTextField(
                          Icons.phone_outlined,
                          'Phone No',
                          keyboardType: TextInputType.number,
                        ),
                        const SizedBox(height: 10),

                        // CNIC
                        _buildTextField(
                          Icons.credit_card_outlined,
                          'CNIC',
                          keyboardType: TextInputType.number,
                        ),
                        const SizedBox(height: 10),

                        // Email
                        _buildTextField(
                          Icons.email_outlined,
                          'Email',
                          keyboardType: TextInputType.emailAddress,
                        ),
                        const SizedBox(height: 10),

                        // Password
                        TextField(
                          obscureText: _obscurePassword,
                          decoration: InputDecoration(
                            prefixIcon: const Icon(Icons.lock_outline),
                            hintText: 'Password',
                            filled: true,
                            fillColor: const Color(0xFFF6F8FA),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide.none,
                            ),
                            suffixIcon: IconButton(
                              icon: Icon(
                                _obscurePassword
                                    ? Icons.visibility_off_outlined
                                    : Icons.visibility_outlined,
                              ),
                              onPressed: () {
                                setState(() {
                                  _obscurePassword = !_obscurePassword;
                                });
                              },
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),

                // NEXT button (go to car details)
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
                          builder: (context) => const CarDetailsPage(),
                        ),
                      );
                    },
                    child: const Text(
                      'Next',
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

  // TextField Builder
  Widget _buildTextField(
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



