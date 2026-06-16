part of 'payment_bloc.dart';

abstract class PaymentEvent extends Equatable {
  const PaymentEvent();

  @override
  List<Object> get props => [];
}

class SaveCardPressed extends PaymentEvent {
  final String owner;
  final String cardNumber;
  final String exp;
  final String cvv;
  final bool saveInfo;

  const SaveCardPressed({
    required this.owner,
    required this.cardNumber,
    required this.exp,
    required this.cvv,
    required this.saveInfo,
  });

  @override
  List<Object> get props => [owner, cardNumber, exp, cvv, saveInfo];
}
