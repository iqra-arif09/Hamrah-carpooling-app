import 'package:flutter/material.dart';

class RideBookPage extends StatefulWidget {
  const RideBookPage({super.key});

  @override
  State<RideBookPage> createState() => _RideBookPageState();
}

class _RideBookPageState extends State<RideBookPage> {
  final TextEditingController fromController = TextEditingController();
  final TextEditingController toController = TextEditingController();
  final TextEditingController seatsNeededController = TextEditingController();

  String selectedGender = 'All';

  // Static dummy rides
  final List<Map<String, dynamic>> rides = [
    {
      'id': 1,
      'from': 'DSU Campus',
      'to': 'Bahadurabad',
      'gender': 'Male',
      'seats_available': 3,
    },
    {
      'id': 2,
      'from': 'Gulshan',
      'to': 'DSU Campus',
      'gender': 'Female',
      'seats_available': 2,
    },
    {
      'id': 3,
      'from': 'Clifton',
      'to': 'DSU Campus',
      'gender': 'Male',
      'seats_available': 1,
    },
  ];

  @override
  void dispose() {
    fromController.dispose();
    toController.dispose();
    seatsNeededController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.teal),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Book a Ride',
          style: TextStyle(color: Colors.teal, fontWeight: FontWeight.bold),
        ),
      ),
      body: Container(
        // 🔹 Background image
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/doodles 1.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // From Location
                TextField(
                  controller: fromController,
                  decoration: InputDecoration(
                    labelText: 'From',
                    prefixIcon:
                    const Icon(Icons.location_on, color: Colors.teal),
                    filled: true,
                    fillColor: Colors.white.withOpacity(0.9),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                // To Location
                TextField(
                  controller: toController,
                  decoration: InputDecoration(
                    labelText: 'To',
                    prefixIcon: const Icon(Icons.location_searching,
                        color: Colors.teal),
                    filled: true,
                    fillColor: Colors.white.withOpacity(0.9),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                // Seats Needed
                TextField(
                  controller: seatsNeededController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'Seats Needed',
                    prefixIcon:
                    const Icon(Icons.event_seat, color: Colors.teal),
                    filled: true,
                    fillColor: Colors.white.withOpacity(0.9),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                // Gender Filter
                DropdownButtonFormField<String>(
                  value: selectedGender,
                  items: ['All', 'Male', 'Female']
                      .map(
                        (gender) => DropdownMenuItem(
                      value: gender,
                      child: Row(
                        children: [
                          Icon(
                            gender == 'Male'
                                ? Icons.male
                                : gender == 'Female'
                                ? Icons.female
                                : Icons.people,
                            color: Colors.teal,
                          ),
                          const SizedBox(width: 8),
                          Text(gender),
                        ],
                      ),
                    ),
                  )
                      .toList(),
                  onChanged: (value) =>
                      setState(() => selectedGender = value ?? 'All'),
                  decoration: InputDecoration(
                    labelText: 'Filter by Gender',
                    filled: true,
                    fillColor: Colors.white.withOpacity(0.9),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Rides List
                Expanded(
                  child: ListView.builder(
                    itemCount: rides.length,
                    itemBuilder: (context, index) {
                      final ride = rides[index];

                      // Apply gender filter
                      if (selectedGender != 'All' &&
                          ride['gender'] != selectedGender) {
                        return const SizedBox.shrink();
                      }

                      final int seatsAvailable = ride['seats_available'] ?? 0;

                      return Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        elevation: 3,
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        child: ListTile(
                          leading: Icon(
                            ride['gender'] == 'Male'
                                ? Icons.male
                                : Icons.female,
                            color: Colors.teal,
                          ),
                          title: Text(
                            '${ride['from']} ➜ ${ride['to']}',
                            style:
                            const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Gender: ${ride['gender']}'),
                              Text('Seats Available: $seatsAvailable'),
                            ],
                          ),
                          trailing: ElevatedButton(
                            onPressed: () {
                              final seatsNeeded =
                                  int.tryParse(seatsNeededController.text) ?? 0;

                              if (seatsNeeded <= 0) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                        'Please enter a valid number of seats'),
                                  ),
                                );
                                return;
                              }

                              if (seatsNeeded > seatsAvailable) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      'Only $seatsAvailable seats available',
                                    ),
                                  ),
                                );
                                return;
                              }

                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Ride booked from ${ride['from']} to ${ride['to']} for $seatsNeeded seat(s)!',
                                  ),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.teal,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            child: const Text(
                              'Book',
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
