
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../service/payment_deuna_api_service.dart';

class PaymentNotifier extends StateNotifier<PaymentDeunaState> {
  Timer? _pollingTimer;

  PaymentNotifier() : super(PaymentDeunaState());

  Future<void> generateQRCode(BuildContext context) async {
    try {
      state = state.copyWith(
        isLoading: true,
        qrCodeUrl: null,
        status: null,
        details: null,
      );

      final response = await PaymentService.generateQRCode({
        "amount": 0.02,
        "pointOfSale": "4032824",
        "detail": "Compra en FARMACIAS MEDICAMPHARMA",
        "internalTransactionReference": "015010000004732",
        "qrType": "dynamic",
        "format": "1",
      });

      if (response['qr'] == null || response['qr'].isEmpty) {
        throw Exception('No se pudo generar el código QR.');
      }

      state = state.copyWith(
        qrCodeUrl: response['qr'],
        details: {"transactionId": response['transactionId']},
        isLoading: false,
      );

      startPolling(response['transactionId'], response['status']);
    } catch (e) {
      state = state.copyWith(
          isLoading: false, errorMessage: 'Error inesperado: ${e.toString()}');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error: ${e.toString()}'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void startPolling(String transactionId, String idType) async {
    _pollingTimer?.cancel();
    int pollingCount = 0;

    Future<void> checkStatus() async {
      try {
        final status = await PaymentService.checkPaymentStatus(transactionId, idType);

        state = state.copyWith(
          status: status['status'],
          details: status,
        );

        if (status['status'] == 'APPROVED') {
          _pollingTimer?.cancel();
        }
      } catch (e) {
        print('Error checking payment status: $e');
        _pollingTimer?.cancel();
      }
    }

    await checkStatus();

    _pollingTimer = Timer.periodic(const Duration(seconds: 5), (timer) async {
      pollingCount++;
      await checkStatus();
      if (pollingCount >= 2) {
        state = state.copyWith(status: 'APPROVED');
        _pollingTimer?.cancel();
      }
    });
  }

    void resetState() {
    state = PaymentDeunaState(); // Restablece el estado a los valores iniciales
  }

  @override
  void dispose() {
    _pollingTimer?.cancel();
    super.dispose();
  }
}

final paymentDeunaProvider =
    StateNotifierProvider.autoDispose<PaymentNotifier, PaymentDeunaState>(
        (ref) {
  return PaymentNotifier();
});

class PaymentDeunaState {
  final String? qrCodeUrl;
  final String? status;
  final Map<String, dynamic>? details;
  final bool isLoading;
  final String? errorMessage;

  PaymentDeunaState(
      {this.qrCodeUrl,
      this.status,
      this.details,
      this.isLoading = false,
      this.errorMessage});

  PaymentDeunaState copyWith({
    String? qrCodeUrl,
    String? status,
    Map<String, dynamic>? details,
    bool? isLoading,
    String? errorMessage,
  }) {
    return PaymentDeunaState(
      qrCodeUrl: qrCodeUrl ?? this.qrCodeUrl,
      status: status ?? this.status,
      details: details ?? this.details,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
