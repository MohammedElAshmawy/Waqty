
abstract class ScheduleState {}
class InitialState extends ScheduleState{}
class OnBottomNavBarChangedState extends ScheduleState{}
class OnChangedStateAppointmentState extends ScheduleState{}

class OnGetAllSchedulesLoadingState extends ScheduleState{}
class OnGetAllSchedulesSuccessState extends ScheduleState{}
class OnGetAllSchedulesErrorState extends ScheduleState{}
class OnGetAllSchedulesCatchErrorState extends ScheduleState{}

class OnGetScheduleDetailsLoadingState extends ScheduleState{}
class OnGetScheduleDetailsSuccessState extends ScheduleState{}
class OnGetScheduleDetailsErrorState extends ScheduleState{}
class OnGetScheduleDetailsCatchErrorState extends ScheduleState{}

class OnCanceledScheduleLoadingState extends ScheduleState{}
class OnCanceledScheduleSuccessState extends ScheduleState{}
class OnCanceledScheduleErrorState extends ScheduleState{}
class OnCanceledScheduleCatchErrorState extends ScheduleState{}

