import 'dart:convert';
import 'package:http/http.dart' as http;

void main() async {
  final url = Uri.parse('https://sowlab.com/assignment/user/register');
  var request = http.MultipartRequest('POST', url);
  
  request.fields['full_name'] = 'Test User';
  request.fields['email'] = 'test${DateTime.now().millisecondsSinceEpoch}@example.com';
  request.fields['phone'] = '+19876543210';
  request.fields['password'] = '12345678';
  request.fields['role'] = 'farmer';
  request.fields['business_name'] = 'Test Farm';
  request.fields['informal_name'] = 'Test';
  request.fields['address'] = 'Street 1';
  request.fields['city'] = 'City';
  request.fields['state'] = 'State';
  request.fields['zip_code'] = '12345';
  request.fields['registration_proof'] = 'my_proof.pdf';
  request.fields['business_hours'] = jsonEncode({'mon': ['8:00am - 10:00am']});
  request.fields['device_token'] = 'token';
  request.fields['type'] = 'email';
  request.fields['social_id'] = '123456';

  print('Sending request...');
  var res = await request.send();
  var body = await res.stream.bytesToString();
  print('Status: ${res.statusCode}');
  print('Response: $body');
  try {
    print('JsonDecode: ${jsonDecode(body)}');
  } catch (e) {
    print('Error decoding: $e');
  }
}
