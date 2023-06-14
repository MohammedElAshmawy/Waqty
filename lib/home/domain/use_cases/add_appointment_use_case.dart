import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:wqty/core/exceptions/failure.dart';
import 'package:wqty/core/use_case/base_use_case.dart';
import 'package:wqty/home/domain/entities/appointment/appointment_response.dart';
import 'package:wqty/home/domain/repository/base_home_repository.dart';

class AddAppointmentUseCase extends BaseUseCase<Failure,
    AppointmentResponse, AddAppointmentParameter> {
  final BaseHomeRepository baseHomeRepository;

  AddAppointmentUseCase(this.baseHomeRepository);

  @override
  Future<Either<Failure, AppointmentResponse>> call(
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
  final List<int> examinationType;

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
