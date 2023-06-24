import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wqty/core/use_case/base_use_case.dart';
import 'package:wqty/schedule/domain/entities/schedule.dart';
import 'package:wqty/schedule/domain/use_cases/cancel_schedule_use_case.dart';
import 'package:wqty/schedule/domain/use_cases/get_all_schedules_use_case.dart';
import 'package:wqty/schedule/domain/use_cases/get_schedule_by_id_use_case.dart';
import '../state/schedule_state.dart';

class ScheduleCubit extends Cubit<ScheduleState> {
  final GetAllScheduleUseCase allScheduleUseCase;
  final GetScheduleDetailsByIdUseCase scheduleDetailsByIdUseCase;
  final CancelScheduleUseCase cancelScheduleUseCase;
  ScheduleCubit(
      this.allScheduleUseCase,
      this.scheduleDetailsByIdUseCase,
      this.cancelScheduleUseCase,
      ) : super(InitialState());

  int numberOfState=0;
  changeStateOfAppointment(int number){
    numberOfState=number;
    emit(OnChangedStateAppointmentState());
  }

  List<Schedule> upcomingSchedules=[];
  List<Schedule> completedSchedules=[];
  List<Schedule> canceledSchedules=[];

  getAllSchedules()async{
    emit(OnGetAllSchedulesLoadingState());
    await allScheduleUseCase.call(const NoParameter()).then((value) {
      value.fold((l) {
        print(l.message);
        emit(OnGetAllSchedulesErrorState());
      }, (r) {

        upcomingSchedules.clear();
        completedSchedules.clear();
        canceledSchedules.clear();
        for (var element in r.data) {
          if (element.appointment.status.toInt() == -1) {
            canceledSchedules.add(element);
          } else if (element.appointment.status.toInt() == 4) {
            completedSchedules.add(element);
          } else {
            upcomingSchedules.add(element);

          }
        }
        upcomingSchedules = upcomingSchedules.reversed.toList();
        completedSchedules = completedSchedules.reversed.toList();
        canceledSchedules = canceledSchedules.reversed.toList();
        emit(OnGetAllSchedulesSuccessState());

      });
    }).catchError(((error) {
      // emit(OnGetAllSchedulesLoadingState());
    }));
  }

  late Schedule scheduleDetails ;
  getScheduleDetailsById(int id){
    emit(OnGetScheduleDetailsLoadingState());
    scheduleDetailsByIdUseCase.call(ScheduleDetailsParameter(id:id)).then((value) {
      value.fold((l) {
        print(l.message);
        emit(OnGetScheduleDetailsErrorState());
      }, (r) {
        print(r);

        scheduleDetails=r.data;
        emit(OnGetScheduleDetailsSuccessState());
      });
    }).catchError(((error) {
      // emit(OnGetAllSchedulesLoadingState());
    }));
  }


  cancelSchedule(int id){
    emit(OnCanceledScheduleLoadingState());
    cancelScheduleUseCase.call( CancelScheduleParameter(appointmentId:id)).then((value) {
      value.fold((l) {

        emit(OnCanceledScheduleErrorState());
      }, (r) {

        getAllSchedules();
        emit(OnCanceledScheduleSuccessState());
      });
    }).catchError(((error) {
      // emit(OnGetAllSchedulesLoadingState());
    }));
  }


  static ScheduleCubit get(context) => BlocProvider.of(context);
}
