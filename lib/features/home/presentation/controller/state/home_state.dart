
abstract class HomeState {}
class InitialState extends HomeState{}
class OnBottomNavBarChangedState extends HomeState{}

class OnGetCategoriesLoadingState extends HomeState{}
class OnGetCategoriesErrorState extends HomeState{}
class OnGetCategoriesSuccessState extends HomeState{}
class OnGetCategoriesCatchErrorState extends HomeState{}

class OnGetPopularProvidersLoadingState extends HomeState{}
class OnGetPopularProvidersErrorState extends HomeState{}
class OnGetPopularProvidersSuccessState extends HomeState{}
class OnGetPopularProviderCatchErrorState extends HomeState{}

class OnGetSubCategoriesLoadingState extends HomeState{}
class OnGetSubCategoriesErrorState extends HomeState{}
class OnGetSubCategoriesSuccessState extends HomeState{}
class OnGetSubCategoriesCatchErrorState extends HomeState{}


class OnGetProvidersLoadingState extends HomeState{}
class OnGetProvidersErrorState extends HomeState{}
class OnGetProvidersSuccessState extends HomeState{}
class OnGetProviderCatchErrorState extends HomeState{}


class OnGetProviderDetailsLoadingState extends HomeState{}
class OnGetProviderDetailsErrorState extends HomeState{}
class OnGetProviderDetailsSuccessState extends HomeState{}
class OnGetProviderDetailsCatchErrorState extends HomeState{}



class OnSelectedMonthState extends HomeState{}
class OnSelectedDayState extends HomeState{}
class OnSelectMonthAndChangeTheDayState extends HomeState{}

// class OnGetReviewsLoadingState extends HomeState{}
// class OnGetReviewsErrorState extends HomeState{}
// class OnGetReviewsSuccessState extends HomeState{}

class OnChangeRecommendedYesOrNotLoadingState extends HomeState{}
class OnChangeRecommendedYesOrNotState extends HomeState{}

class OnChangeRateState extends HomeState{}

class OnAddReviewLoadingState extends HomeState{}
class OnAddReviewErrorState extends HomeState{}
class OnAddReviewSuccessState extends HomeState{}
class OnAddReviewCatchErrorState extends HomeState{}

class OnGetProviderTimesLoadingState extends HomeState{}
class OnGetProviderTimesErrorState extends HomeState{}
class OnGetProviderTimesSuccessState extends HomeState{}
class OnGetProviderTimesCatchErrorState extends HomeState{}

class OnChangeSlotsNameState extends HomeState{}
class OnChangeTimeNameState extends HomeState{}
class OnChangeTypeNameState extends HomeState{}
class OnChangeBookForMeState extends HomeState{}
class OnChangeGenderState extends HomeState{}
class OnChangeAppointmentState extends HomeState{}

class OnAddAppointmentLoadingState extends HomeState{}
class OnAddAppointmentErrorState extends HomeState{
  String message;
  OnAddAppointmentErrorState(this.message);
}
class OnAddAppointmentSuccessState extends HomeState{
  final int appointmentId;
   OnAddAppointmentSuccessState(this.appointmentId);
}
class OnAddAppointmentCatchErrorState extends HomeState{

}


class OnSearchLoadingState extends HomeState{}
class OnSearchErrorState extends HomeState{}
class OnSearchSuccessState extends HomeState{}
class OnSearchCatchErrorState extends HomeState{}

class OnGetLastAppointmentLoadingState extends HomeState{}
class OnGetLastAppointmentErrorState extends HomeState{}
class OnGetLastAppointmentSuccessState extends HomeState{}
class OnGetLastAppointmentCatchErrorState extends HomeState{}

class OnCatchErrorHomeState extends HomeState{}

