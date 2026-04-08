import 'package:http/http.dart' as http;
void main() async {
  var r = http.MultipartRequest("POST", Uri.parse("https://sowlab.com/assignment/user/register"));
  r.headers["Accept"]="application/json";
  r.fields["full_name"] = "test";
  r.fields["email"] = "testuser_999@test.com";
  r.fields["phone"] = "1231231231";
  r.fields["password"] = "123456";
  r.fields["role"] = "farmer";
  r.fields["business_name"] = "b";
  r.fields["informal_name"] = "i";
  r.fields["address"] = "a";
  r.fields["city"] = "c";
  r.fields["state"] = "s";
  r.fields["zip_code"] = "12345";
  r.fields["business_hours"] = '{"mon":["8:00am - 10:00am"]}';
  r.fields["device_token"] = "t";
  r.fields["type"] = "email";
  r.fields["social_id"] = "email_user_123";
  var s = await r.send();
  print(await s.stream.bytesToString());
}
