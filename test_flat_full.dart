import 'package:http/http.dart' as http;

void main() async {
  var url = Uri.parse('https://sowlab.com/assignment/user/register');
  var req = http.MultipartRequest('POST', url);
  req.fields['social_id'] = 'social_123';
  req.fields['type'] = 'email';
  req.fields['email'] = 'test${DateTime.now().millisecondsSinceEpoch}@new.com';
  req.fields['password'] = '12345';
  req.fields['role'] = 'farmer';
  req.fields['device_token'] = 'token';
  req.fields['full_name'] = 'Max';
  req.fields['phone'] = '1231231231';
  req.fields['business_name'] = 'Farm';
  req.fields['informal_name'] = 'Farm';
  req.fields['address'] = 'Street';
  req.fields['city'] = 'City';
  req.fields['state'] = 'State';
  req.fields['zip_code'] = '123';
  
  var res = await req.send();
  print(await res.stream.bytesToString());
}
