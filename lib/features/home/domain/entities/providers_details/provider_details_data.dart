import 'package:equatable/equatable.dart';
import 'package:wqty/features/home/domain/entities/provider.dart';

class ProviderDetailsData extends Equatable {
  final Provider provider;

  const ProviderDetailsData({
    required this.provider,
  });

  @override
  List<Object> get props => [provider];
}