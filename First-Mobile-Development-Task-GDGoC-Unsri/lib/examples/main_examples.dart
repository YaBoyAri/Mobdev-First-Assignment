// ======================================================
// TODO: MAIN EXAMPLES (ENTRY POINT)
// ======================================================

// 1. Tambahkan void main() async { ... }

// 2. Import:
//    - user.dart
//    - mock_service.dart

// 3. Buat instance MockUserService.

// 4. Demonstrasi async/await:
//    - Gunakan try-catch
//    - Panggil fetchUsers()
//    - Print hasilnya
//    - Tangkap dan tampilkan error jika terjadi

// 5. Demonstrasi JSON parsing:
//    - Buat Map<String, dynamic> dummyJson
//    - Gunakan User.fromJson(dummyJson)
//    - Print hasil object

// 6. Demonstrasi null safety:
//    - Akses displayName menggunakan:
//        user.displayName ?? "No Name"
//    - Gunakan null-aware operator seperti ?. jika relevan

// 7. Demonstrasi copyWith():
//    - Buat object baru dari user lama dengan perubahan 1 field
//    - Print hasilnya

// 8. Pastikan file bisa dijalankan dengan:
//    dart run lib/examples/main_examples.dart

import '../models/user.dart';
import '../services/mock_service.dart';

Future<void> main() async {
  final service = MockUserService();
  const shouldFail = false;

  print('Fetching users...');
  try {
    final users = await service.fetchUsers(shouldFail: shouldFail);
    print('Users fetched successfully!\n');

    for (final user in users) {
      print(user);
    }
  } catch (e) {
    print('Error occurred: $e');
  }

  final Map<String, dynamic> dummyJson = {
    'id': 99,
    'email': 'json@example.com',
    'displayName': 'John',
    'age': 30,
    'isActive': true,
  };

  final parsedUser = User.fromJson(dummyJson);
  print('\nParsed from JSON:');
  print(parsedUser);

  final safeName = parsedUser.displayName ?? 'No Name';
  final nameLength = parsedUser.displayName?.length ?? 0;
  print('\nNull safety demo:');
  print('Display name: $safeName');
  print('Display name length (via ?.): $nameLength');

  final updatedUser = parsedUser.copyWith(displayName: 'Johnny');
  print('\nCopyWith result:');
  print(updatedUser);
}
