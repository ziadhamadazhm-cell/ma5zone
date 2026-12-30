import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  // Firebase instance
  final FirebaseAuth _auth;

  // Constructor
  AuthService({FirebaseAuth? auth}) : _auth = auth ?? FirebaseAuth.instance;

  // ==========================================
  // 1. CURRENT USER
  // ==========================================
/// Returns the currently signed-in user, or null if there is no user signed in.
  User? get currentUser => _auth.currentUser;
/// Returns the unique identifier (UID) of the currently signed-in user, or null if there is no user signed in.
  String? get currentUserId => currentUser?.uid;

  bool get isLoggedIn => currentUser != null;

  bool get isEmailVerified => currentUser?.emailVerified ?? false;

  // ==========================================
  // 2. AUTH STATE
  // ==========================================
/// Returns a stream of authentication state changes, which emits a new value whenever the user's sign-in state changes.
  Stream<User?> get authStateChanges => _auth.authStateChanges();
/// Returns a stream of user changes, which emits a new value whenever the user's profile information changes.
  Stream<User?> get userChanges => _auth.userChanges();
/// Returns a stream of ID token changes, which emits a new value whenever the user's ID token is refreshed or changed.
  Stream<User?> get idTokenChanges => _auth.idTokenChanges();
/// Returns the display name of the currently signed-in user, or null if there is no user signed in.
  String? get currentUserName => currentUser?.displayName;

  // ==========================================
  // 3. REGISTER
  // ==========================================

  Future<UserCredential> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    final credential = await _auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );

    await credential.user?.updateDisplayName(name.trim());

   
    return credential;
  }

  // ==========================================
  // 4. LOGIN
  // ==========================================

  Future<UserCredential> signIn({
    required String email,
    required String password,
  }) async {
    return await _auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
  }

  // ==========================================
  // 5. LOGOUT
  // ==========================================

  Future<void> signOut() async {
    await _auth.signOut();
  }

  // ==========================================
  // 6. FORGOT PASSWORD
  // ==========================================

  Future<void> resetPassword({required String email}) async {
    await _auth.sendPasswordResetEmail(email: email.trim());
  }

  // ==========================================
  // 7. SEND VERIFICATION EMAIL
  // ==========================================

  Future<void> sendVerificationEmail() async {
    final user = currentUser;

    if (user == null) {
      throw Exception('No logged-in user');
    }

    if (!user.emailVerified) {
      await user.sendEmailVerification();
    }
  }

  // ==========================================
  // 8. RELOAD USER
  // ==========================================

  Future<User?> reloadUser() async {
    final user = currentUser;

    if (user == null) return null;

    await user.reload();

    return _auth.currentUser;
  }

  // ==========================================
  // 9. UPDATE NAME
  // ==========================================

  Future<void> updateName(String name) async {
    final user = currentUser;

    if (user == null) {
      throw Exception('No logged-in user');
    }

    await user.updateDisplayName(name.trim());

    await user.reload();
  }

  // ==========================================
  // 10. UPDATE PHOTO
  // ==========================================

  Future<void> updatePhoto(String photoUrl) async {
    final user = currentUser;

    if (user == null) {
      throw Exception('No logged-in user');
    }

    await user.updatePhotoURL(photoUrl);

    await user.reload();
  }

  // ==========================================
  // 11. UPDATE EMAIL
  // ==========================================

  Future<void> updateEmail(String newEmail) async {
    final user = currentUser;

    if (user == null) {
      throw Exception('No logged-in user');
    }

    await user.verifyBeforeUpdateEmail(newEmail.trim());
  }

  // ==========================================
  // 12. UPDATE PASSWORD
  // ==========================================

  Future<void> updatePassword(String newPassword) async {
    final user = currentUser;

    if (user == null) {
      throw Exception('No logged-in user');
    }

    await user.updatePassword(newPassword);
  }

  // ==========================================
  // 13. DELETE ACCOUNT
  // ==========================================

  Future<void> deleteAccount() async {
    final user = currentUser;

    if (user == null) {
      throw Exception('No logged-in user');
    }

    await user.delete();
  }

  // ==========================================
  // 14. REAUTHENTICATE
  // ==========================================

  Future<void> reauthenticate({
    required String email,
    required String password,
  }) async {
    final user = currentUser;

    if (user == null) {
      throw Exception('No logged-in user');
    }

    final credential = EmailAuthProvider.credential(
      email: email.trim(),
      password: password,
    );

    await user.reauthenticateWithCredential(credential);
  }
}
