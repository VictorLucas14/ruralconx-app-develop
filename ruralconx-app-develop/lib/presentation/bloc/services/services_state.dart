part of 'services_bloc.dart';

abstract class ServicesState extends Equatable {

  const ServicesState();

  @override
  List<Object?> get props => [];
}

/// GET SERVICES

class GetServicesLoading extends ServicesState {}

class GetServicesFailure extends ServicesState {}

class GetServicesSuccess extends ServicesState {

  final List<Service>? services;

  const GetServicesSuccess({this.services});

  @override
  List<Object?> get props => [services];
}
