import 'package:flutter_bloc/flutter_bloc.dart';
import '../state/schedule_state.dart';

class ScheduleCubit extends Cubit<ScheduleState> {

  ScheduleCubit() : super(InitialState());

  static ScheduleCubit get(context) => BlocProvider.of(context);
}
