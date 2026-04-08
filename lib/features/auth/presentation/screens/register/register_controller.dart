import '../../../data/repositories/auth_repository.dart';
import '../../../../../core/network/api_service.dart';

/// Shared state across the 4-step registration flow.
class RegisterController {
  // Step 1 — Personal info
  String fullName = '';
  String email = '';
  String phone = '';
  String password = '';

  // Step 2 — Farm info
  String businessName = '';
  String informalName = '';
  String address = '';
  String city = '';
  String state = '';
  String zipCode = '';

  // Step 3 — Proof upload
  String? proofFilePath;
  String? proofFileName;

  // Step 4 — Business hours
  // Map of day -> list of selected time slots
  Map<String, List<String>> businessHours = {
    'mon': [],
    'tue': [],
    'wed': [],
    'thu': [],
    'fri': [],
    'sat': [],
    'sun': [],
  };

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  final AuthRepository _repo = AuthRepository();

  Future<ApiResponse> submit() async {
    _isLoading = true;
    final res = await _repo.register(
      fullName: fullName,
      email: email,
      phone: phone,
      password: password,
      businessName: businessName,
      informalName: informalName,
      address: address,
      city: city,
      state: state,
      zipCode: int.tryParse(zipCode) ?? 0,
      businessHours: businessHours,
      registrationProofPath: proofFilePath,
    );
    _isLoading = false;
    return res;
  }
}
