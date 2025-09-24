part of 'services_bloc.dart';

abstract class ServicesEvent extends Equatable {

  const ServicesEvent();

  @override
  List<Object?> get props => [];
}

class GetServices extends ServicesEvent {

  final String? spaceId;

  const GetServices({this.spaceId});

  @override
  List<Object?> get props => [spaceId];
}