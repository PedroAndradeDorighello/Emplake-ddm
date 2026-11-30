import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

const _guestUid = 'guest_local';

class AuthSession {
  const AuthSession({
    required this.uid,
    this.email,
    this.displayName,
    this.photoUrl,
    this.usesGoogle = false,
    this.isGuest = false,
    this.firebaseReady = false,
  });

  const AuthSession.guest({this.firebaseReady = false})
      : uid = _guestUid,
        email = null,
        displayName = null,
        photoUrl = null,
        usesGoogle = false,
        isGuest = true;

  factory AuthSession.fromUser(User user) => AuthSession(
        uid: user.uid,
        email: user.email,
        displayName: user.displayName,
        photoUrl: user.photoURL,
        usesGoogle: user.providerData.any((p) => p.providerId == 'google.com'),
        firebaseReady: true,
      );

  final String uid;
  final String? email;
  final String? displayName;
  final String? photoUrl;
  final bool usesGoogle;
  final bool isGuest;
  final bool firebaseReady;
}

/// Sempre há uma sessão: sem login, o usuário joga como convidado.
class AuthNotifier extends StateNotifier<AuthSession> {
  AuthNotifier({required this.firebaseReady})
      : super(AuthSession.guest(firebaseReady: firebaseReady)) {
    if (firebaseReady) {
      _sub = FirebaseAuth.instance.authStateChanges().listen((user) {
        state = user == null
            ? AuthSession.guest(firebaseReady: firebaseReady)
            : AuthSession.fromUser(user);
      });
    }
  }

  final bool firebaseReady;
  StreamSubscription<User?>? _sub;

  void continueAsGuest() {
    if (state.isGuest) return;
    state = AuthSession.guest(firebaseReady: firebaseReady);
  }

  void adoptCurrentUser() {
    if (!firebaseReady) return;
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) state = AuthSession.fromUser(user);
  }

  Future<void> signOut() async {
    if (firebaseReady) {
      try {
        await FirebaseAuth.instance.signOut();
      } catch (_) {}
    }
    state = AuthSession.guest(firebaseReady: firebaseReady);
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }
}

final firebaseReadyProvider = Provider<bool>((ref) => false);

final authProvider = StateNotifierProvider<AuthNotifier, AuthSession>((ref) {
  return AuthNotifier(firebaseReady: ref.watch(firebaseReadyProvider));
});
