// ======================================================
// TODO: MOCK USER SERVICE
// ======================================================

// 1. Import model User.

// 2. Buat class bernama MockUserService.

// 3. Buat method berikut:
//
//    Future<List<User>> fetchUsers({bool shouldFail = false})
//
// 4. Di dalam method:
//    - Gunakan Future.delayed minimal 1 detik
//    - Jika shouldFail == true
//        -> throw Exception("Failed to fetch users")
//    - Jika tidak gagal
//        -> return minimal 3 data User dummy

// 5. Data dummy harus dibuat dalam bentuk object User
//    (bukan JSON string)

// 6. Tambahkan komentar singkat menjelaskan bahwa ini simulasi async API call

import '../models/user.dart';

class MockUserService {
  Future<List<User>> fetchUsers({bool shouldFail = false}) async {
    await Future.delayed(const Duration(seconds: 1));

    if (shouldFail) {
      throw Exception('Failed to fetch users');
    }

    return const [
      User(
        id: '1',
        email: 'user1@example.com',
        displayName: 'Alice',
        age: 21,
        isActive: true,
      ),
      User(
        id: '2',
        email: 'user2@example.com',
        displayName: 'Bob',
        age: 25,
        isActive: true,
      ),
      User(
        id: '3',
        email: 'user3@example.com',
        displayName: null,
        age: 19,
        isActive: false,
      ),
    ];
  }
}
