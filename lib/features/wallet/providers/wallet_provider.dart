import 'package:flutter_riverpod/flutter_riverpod.dart';

class WalletState {
  final double balance;
  final bool isLoading;

  WalletState({required this.balance, this.isLoading = false});

  // 💡 Logic for threshold checks
  bool get isLow => balance > 0 && balance <= 10;
  bool get isCritical => balance > 0 && balance <= 2;
  bool get isZero => balance <= 0;
}

class WalletNotifier extends StateNotifier<WalletState> {
  WalletNotifier() : super(WalletState(balance: 50.0)); // Mock starting balance

  void updateBalance(double newBalance) {
    state = WalletState(balance: newBalance);
  }

  void spend(double amount) {
    final newBalance = state.balance - amount;
    updateBalance(newBalance < 0 ? 0 : newBalance);
  }
}

final walletProvider = StateNotifierProvider<WalletNotifier, WalletState>((ref) {
  return WalletNotifier();
});