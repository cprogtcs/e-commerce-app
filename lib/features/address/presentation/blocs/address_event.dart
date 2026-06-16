part of 'address_bloc.dart';

abstract class AddressEvent extends Equatable {
  const AddressEvent();

  @override
  List<Object> get props => [];
}

class SaveAddressPressed extends AddressEvent {
  final String name;
  final String country;
  final String city;
  final String phoneNumber;
  final String address;
  final bool isPrimary;

  const SaveAddressPressed({
    required this.name,
    required this.country,
    required this.city,
    required this.phoneNumber,
    required this.address,
    required this.isPrimary,
  });

  @override
  List<Object> get props => [name, country, city, phoneNumber, address, isPrimary];
}
