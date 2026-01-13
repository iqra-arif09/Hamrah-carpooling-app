import 'dart:convert';
import 'package:http/http.dart' as http;

class RideService {
  // Replace this with your friend's backend URL or ngrok URL
  static const String baseUrl = "https://your-backend-url.com";

  /// Fetch rides from backend
  static Future<List<Map<String, dynamic>>> fetchRides() async {
    final url = Uri.parse('$baseUrl/rides');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);

      // If backend sends {"rides": [...]}
      final List<dynamic> ridesList = decoded is Map
          ? decoded['rides']
          : decoded; // handle array or object response

      return ridesList.map<Map<String, dynamic>>((ride) => {
        'id': ride['id'],
        'from': ride['from'],
        'to': ride['to'],
        'gender': ride['gender'],
        'seats_available': ride['seats_available'],
      }).toList();
    } else {
      throw Exception('Failed to fetch rides: ${response.body}');
    }
  }

  /// Book a ride
  static Future<Map<String, dynamic>> bookRide(String rideId, int seatsBooked) async {
    final url = Uri.parse('$baseUrl/bookRide');
    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'ride_id': rideId,
        'seats_booked': seatsBooked,
      }),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to book ride: ${response.body}');
    }
  }
}

