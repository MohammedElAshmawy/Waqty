import 'package:equatable/equatable.dart';
import 'package:wqty/features/home/domain/entities/providers_details/provider_details_data.dart';

class ProviderDetailsResponse extends Equatable {
  final bool status;
  final ProviderDetailsData data;

  const ProviderDetailsResponse({
    required this.status,
    required this.data,
  });

  @override
  List<Object> get props => [status, data];
}
