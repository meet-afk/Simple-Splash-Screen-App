import 'package:http/http.dart' as http;

void main() async {
  var url = Uri.parse('https://sowlab.com/assignment/user/register');
  var req = http.MultipartRequest('POST', url);
  req.fields['social_id'] = 'social_123';
  req.fields['type'] = 'email';
  req.fields['email'] = 'test@test.com';
  req.fields['password'] = '12345';
  req.fields['role'] = 'farmer';
  req.fields['device_token'] = 'token';
  
  var res = await req.send();
  print(await res.stream.bytesToString());
}
