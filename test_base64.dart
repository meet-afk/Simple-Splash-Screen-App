import 'dart:convert';
import 'package:http/http.dart' as http;
void main() async {
  var url = Uri.parse('https://sowlab.com/assignment/user/register');
  var res = await http.post(
    url,
    headers: {'Content-Type': 'application/json', 'Accept': 'application/json'},
    body: jsonEncode({
      'type': 'email',
      'email': 'testingbase64_${DateTime.now().millisecondsSinceEpoch}@new.com',
      'password': '123h',
      'role': 'farmer',
      'device_token': 'test_token',
      'full_name': 'x', 'phone': 'x', 'business_name': 'x', 'informal_name': 'x',
      'address': 'x', 'city': 'x', 'state': 'x', 'zip_code': '123',
      'business_hours': {"mon":["8:00am"]},
      'social_id': '123',
      'registration_proof': 'dummy_base64_string'
    })
  );
  print(res.body);
}
