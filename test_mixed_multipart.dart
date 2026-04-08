import 'dart:convert';
import 'package:http/http.dart' as http;

void main() async {
  var url = Uri.parse('https://sowlab.com/assignment/user/register');
  var req = http.MultipartRequest('POST', url);
  
  var registerData = {
    'email': 'testing${DateTime.now().millisecondsSinceEpoch}@new.com',
    'password': '123',
    'type': 'email',
    'device_token': '123'
  };
  
  req.fields['social_id'] = 'social_123';
  req.fields['registerData'] = jsonEncode(registerData);
  
  var res = await req.send();
  print(await res.stream.bytesToString());
}
