import 'dart:convert';
import 'package:http/http.dart' as http;

void main() async {
  final url = Uri.parse('https://sowlab.com/assignment/user/register');
  var request = http.MultipartRequest('POST', url);
  
  request.fields['social_id'] = '12345';
  request.fields['type'] = 'email'; // Or maybe 'google'?
  request.fields['role'] = 'farmer';

  var res = await request.send();
  var body = await res.stream.bytesToString();
  print('Status: ${res.statusCode}');
  print('Response: $body');
}
