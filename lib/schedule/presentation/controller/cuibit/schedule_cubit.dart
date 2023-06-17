import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wqty/core/use_case/base_use_case.dart';
import 'package:wqty/schedule/domain/entities/all_schedules/schedule.dart';
import 'package:wqty/schedule/domain/use_cases/get_all_schedules_use_case.dart';
import '../state/schedule_state.dart';

class ScheduleCubit extends Cubit<ScheduleState> {
  final GetAllScheduleUseCase allScheduleUseCase;
  ScheduleCubit(
      this.allScheduleUseCase,
      ) : super(InitialState());

  int numberOfState=0;
  changeStateOfAppointment(int number){
    numberOfState=number;
    emit(OnChangedStateAppointmentState());
  }

  List<Schedule> upcomingSchedules=[];
  List<Schedule> completedSchedules=[];
  List<Schedule> canceledSchedules=[];

  getAllSchedules(){
    emit(OnGetAllSchedulesLoadingState());
    allScheduleUseCase.call(const NoParameter()).then((value) {
      value.fold((l) {
        print(l.message);
        emit(OnGetAllSchedulesErrorState());
      }, (r) {
        upcomingSchedules.clear();
        completedSchedules.clear();
        canceledSchedules.clear();
        print(r.data.length);
        for (var element in r.data) {
          if (element.appointment.status.toInt() == -1) {
            canceledSchedules.add(element);
          } else if (element.appointment.status.toInt() == 4) {
            completedSchedules.add(element);
          } else {
            upcomingSchedules.add(element);
          }
        }
        emit(OnGetAllSchedulesSuccessState());

      });
    }).catchError(((error) {
      // emit(OnGetAllSchedulesLoadingState());
    }));
  }

  static ScheduleCubit get(context) => BlocProvider.of(context);
}
