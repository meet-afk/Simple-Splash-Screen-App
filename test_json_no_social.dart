import 'dart:convert';
import 'package:http/http.dart' as http;

void main() async {
  var url = Uri.parse('https://sowlab.com/assignment/user/register');
  var res = await http.post(
    url,
    headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    },
    body: jsonEncode({
      'type': 'email',
      'email': 'testing${DateTime.now().millisecondsSinceEpoch}@new.com',
      'password': '123h',
      'role': 'farmer',
      'device_token': 'test_token'
    })
  );
  print(res.body);
}
