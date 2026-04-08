import 'dart:convert';
import 'package:http/http.dart' as http;

void main() async {
  final url = Uri.parse('https://sowlab.com/assignment/user/register');
  var request = http.MultipartRequest('POST', url);
  
  final registerData = {
    'full_name': 'Test User',
    'email': 'test${DateTime.now().millisecondsSinceEpoch}@example.com',
    'phone': '+19876543210',
    'password': '12345678',
    'role': 'farmer',
    'business_name': 'Test Farm',
    'informal_name': 'Test Farm',
    'address': 'Street 1',
    'city': 'City',
    'state': 'State',
    'zip_code': '12345',
    'registration_proof': 'my_proof.pdf',
    'business_hours': {'mon': ['8:00am - 10:00am']},
    'device_token': '0imfnc8mVLWwsAawjYr4Rx-Af50DDqtlx',
    'type': 'email',
    'social_id': '0imfnc8mVLWwsAawjYr4Rx-Af50DDqtlx'
  };
  request.fields['registerData'] = jsonEncode(registerData);

  var res = await request.send();
  var body = await res.stream.bytesToString();
  print('Status: ${res.statusCode}');
  print('Response: $body');
}
