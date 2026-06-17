part of 'new_card_bloc.dart';

abstract class NewCardEvent extends Equatable {
  const NewCardEvent();

  @override
  List<Object> get props => [];
}

class AddCardPressed extends NewCardEvent {
  final String owner;
  final String cardNumber;
  final String exp;
  final String cvv;
  final int paymentMethodIndex;

  const AddCardPressed({
    required this.owner,
    required this.cardNumber,
    required this.exp,
    required this.cvv,
    required this.paymentMethodIndex,
  });

  @override
  List<Object> get props => [owner, cardNumber, exp, cvv, paymentMethodIndex];
}
