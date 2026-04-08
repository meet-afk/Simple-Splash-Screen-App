import 'dart:convert';
import 'dart:io';

void main() async {
  var file = File('pubspec.yaml');
  List<int> bytes = await file.readAsBytes();
  String base64Image = base64Encode(bytes);
  print(base64Image.substring(0, 50));
}
