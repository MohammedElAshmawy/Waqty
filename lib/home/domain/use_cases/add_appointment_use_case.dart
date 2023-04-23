import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:wqty/core/use_case/base_use_case.dart';
import 'package:wqty/home/domain/entities/appointment/appointment_request.dart';
import 'package:wqty/home/domain/entities/errors_response/error_response_unauthenticated.dart';
import 'package:wqty/home/domain/entities/success_response/success_response.dart';
import 'package:wqty/home/domain/repository/base_home_repository.dart';

class AddAppointmentUseCase
    extends BaseUseCase<ErrorResponse, SuccessResponse, AddAppointmentParameter> {
  final BaseHomeRepository baseHomeRepository;

  AddAppointmentUseCase(this.baseHomeRepository);
  @override
  Future<Either<ErrorResponse, SuccessResponse>> call(
      AddAppointmentParameter parameter) async {
    return await baseHomeRepository.addAppointment(parameter);
  }
}

class AddAppointmentParameter extends Equatable {
  final int typeOfRequest;
  final String? name;
  final String? countryCode;
  final String? phone;
  final int? gender;
  final int? age;
  final int providerId;
  final String date;
  final String time;
  final String slotId;
  final int examinationType;

  const AddAppointmentParameter({
    required this.typeOfRequest,
     this.name,
     this.countryCode,
     this.phone,
     this.gender,
     this.age,
    required this.providerId,
    required this.date,
    required this.time,
    required this.slotId,
    required this.examinationType,
  });

  @override
  List<Object?> get props => [
    typeOfRequest,
    name,
    countryCode,
    phone,
    gender,
    age,
    providerId,
    date,
    time,
    slotId,
    examinationType,
  ];
}
