// Minimal signed-out GitHub account stub (Workshop removed; public PR viewing still works).

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

enum WorkshopAccountPhase { signedOut, restoring, signedIn }

@immutable
class WorkshopAccountState {
  const WorkshopAccountState({this.phase = WorkshopAccountPhase.signedOut, this.login, this.token});
  final WorkshopAccountPhase phase;
  final String? login;
  final String? token;

  ({String token})? get credential => token == null ? null : (token: token!);
}

class WorkshopAccountController extends Notifier<WorkshopAccountState> {
  WorkshopAccountController({this.storageKey = '', this.scope = ''});
  final String storageKey;
  final String scope;

  @override
  WorkshopAccountState build() => const WorkshopAccountState();

  Future<String?> validToken() async => null;
  Future<void> markInvalid() async {}
  Future<void> signOut() async {}
}
