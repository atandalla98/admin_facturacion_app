import 'package:flutter_riverpod/flutter_riverpod.dart';

class ScannedCodeState {
  final String code;
  final bool isValid;

  ScannedCodeState({this.code = '', this.isValid = false});

  ScannedCodeState copyWith({String? code, bool? isValid}) {
    return ScannedCodeState(
      code: code ?? this.code,
      isValid: isValid ?? this.isValid,
    );
  }
}

class ScannedCodeAuthorizationExitNotifier extends StateNotifier<ScannedCodeState> {
  ScannedCodeAuthorizationExitNotifier() : super(ScannedCodeState());

  void updateCode(String code) {
    state = state.copyWith(code: code, isValid: true);
  }

  void reset() {
    state = ScannedCodeState();
  }
}

final scannedCodeAuthorizationExitProvider =
    StateNotifierProvider.autoDispose<ScannedCodeAuthorizationExitNotifier, ScannedCodeState>(
  (ref) => ScannedCodeAuthorizationExitNotifier(),
);
