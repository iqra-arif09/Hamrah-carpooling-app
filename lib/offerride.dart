import 'package:flutter/material.dart';

class OfferRidePage extends StatefulWidget {
  const OfferRidePage({super.key});

  @override
  State<OfferRidePage> createState() => _OfferRidePageState();
}

class _OfferRidePageState extends State<OfferRidePage> {
  final TextEditingController fromController = TextEditingController();
  final TextEditingController toController = TextEditingController();
  final TextEditingController fareController = TextEditingController();
  final TextEditingController seatsController = TextEditingController();

  DateTime? selectedDate;
  TimeOfDay? selectedTime;

  String selectedAC = "AC";
  String selectedGender = "All";

  @override
  void initState() {
    super.initState();
    selectedDate = DateTime.now();
    selectedTime = TimeOfDay.now();
  }

  Future<void> pickDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate!,
      firstDate: DateTime.now(),
      lastDate: DateTime(DateTime.now().year + 1),
    );
    if (picked != null) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  Future<void> pickTime() async {
    final TimeOfDay? picked =
    await showTimePicker(context: context, initialTime: selectedTime!);
    if (picked != null) {
      setState(() {
        selectedTime = picked;
      });
    }
  }

  void submitRide() {
    String from = fromController.text.trim();
    String to = toController.text.trim();
    String fare = fareController.text.trim();
    String seats = seatsController.text.trim();

    if (from.isEmpty) {
      _showError("Please enter 'From' location");
      return;
    }
    if (to.isEmpty) {
      _showError("Please enter 'To' location");
      return;
    }
    if (fare.isEmpty || double.tryParse(fare) == null) {
      _showError("Please enter valid fare");
      return;
    }
    if (seats.isEmpty || int.tryParse(seats) == null || int.parse(seats) <= 0) {
      _showError("Please enter valid number of seats");
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          "Ride Offered!\n"
              "From: $from\n"
              "To: $to\n"
              "Fare: $fare\n"
              "Seats: $seats\n"
              "AC: $selectedAC\n"
              "Gender: $selectedGender\n"
              "Date: ${selectedDate!.day}-${selectedDate!.month}-${selectedDate!.year}\n"
              "Time: ${selectedTime!.hour}:${selectedTime!.minute.toString().padLeft(2, '0')}",
        ),
      ),
    );
  }

  void _showError(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 🔹 Let body extend under the AppBar so background covers everything
      extendBodyBehindAppBar: true,

      appBar: AppBar(

        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.teal),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Container(
        // 🔹 Full-screen background image
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/doodles 1.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),
                  const Text(
                    "Offer a Ride",
                    style: TextStyle(
                      color: Colors.teal,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // From & To
                  _buildTextField(Icons.location_on, "From", fromController),
                  const SizedBox(height: 10),
                  _buildTextField(
                      Icons.location_searching, "To", toController),
                  const SizedBox(height: 10),

                  // Date picker
                  InkWell(
                    onTap: pickDate,
                    child: _buildTextField(
                      Icons.calendar_today_outlined,
                      "Departure Date",
                      TextEditingController(
                        text:
                        "${selectedDate!.day}-${selectedDate!.month}-${selectedDate!.year}",
                      ),
                      readOnly: true,
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Time picker
                  InkWell(
                    onTap: pickTime,
                    child: _buildTextField(
                      Icons.access_time_outlined,
                      "Departure Time",
                      TextEditingController(
                        text:
                        "${selectedTime!.hour.toString().padLeft(2, '0')}:${selectedTime!.minute.toString().padLeft(2, '0')}",
                      ),
                      readOnly: true,
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Offer Fare
                  _buildTextField(
                    Icons.attach_money,
                    "Offer Fare",
                    fareController,
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 10),

                  // Seats
                  _buildTextField(
                    Icons.event_seat,
                    "Seats Available",
                    seatsController,
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 10),

                  // AC / Non-AC dropdown
                  Container
                    (
                    decoration: BoxDecoration(
                      color: const Color(0xFFF6F8FA),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: DropdownButtonFormField<String>(
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        prefixIcon: Icon(
                          Icons.airline_seat_recline_extra_outlined,
                          color: Colors.grey,
                        ),
                      ),
                      value: selectedAC,
                      items: const [
                        DropdownMenuItem(value: "AC", child: Text("AC")),
                        DropdownMenuItem(
                            value: "Non-AC", child: Text("Non-AC")),
                      ],
                      onChanged: (value) {
                        setState(() {
                          selectedAC = value!;
                        });
                      },
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Gender dropdown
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
                          Icons.people_alt_outlined,
                          color: Colors.grey,
                        ),
                      ),
                      value: selectedGender,
                      items: const [
                        DropdownMenuItem(value: "All", child: Text("All")),
                        DropdownMenuItem(value: "Male", child: Text("Male")),
                        DropdownMenuItem(value: "Female", child: Text("Female")),
                      ],
                      onChanged: (value) {
                        setState(() {
                          selectedGender = value!;
                        });
                      },
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Submit Button
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.teal,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      onPressed: submitRide,
                      child: const Text(
                        "Offer Ride",
                        style: TextStyle(fontSize: 18, color: Colors.white),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(
      IconData icon,
      String hint,
      TextEditingController controller, {
        TextInputType? keyboardType,
        bool readOnly = false,
      }) {
    return TextField(
      controller: controller,
      readOnly: readOnly,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        prefixIcon: Icon(icon),
        hintText: hint,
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
