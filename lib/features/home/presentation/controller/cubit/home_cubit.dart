
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wqty/core/services/cache_helper.dart';
import 'package:wqty/core/use_case/base_use_case.dart';

import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/features/home/domain/entities/Last_appointment/appointment.dart';
import 'package:wqty/features/home/domain/entities/category.dart' as category;
import 'package:wqty/features/home/domain/entities/category.dart';
import 'package:wqty/features/home/domain/entities/popular_provider/popular_response.dart';
import 'package:wqty/features/home/domain/entities/provider_times/provider_times_response.dart';
import 'package:wqty/features/home/domain/entities/providers_details/service.dart';

import 'package:wqty/features/home/domain/entities/provider.dart'
    as prov;
import 'package:wqty/features/home/domain/use_cases/add_appointment_use_case.dart';
import 'package:wqty/features/home/domain/use_cases/add_review_use_case.dart';

import 'package:wqty/features/home/domain/use_cases/categories_use_case.dart';
import 'package:wqty/features/home/domain/use_cases/get_provider_times_use_case.dart';
import 'package:wqty/features/home/domain/use_cases/last_appointment_use_case.dart';
import 'package:wqty/features/home/domain/use_cases/popular_provider_use_case.dart';
import 'package:wqty/features/home/domain/use_cases/provider_details_use_case.dart';
import 'package:wqty/features/home/domain/use_cases/providers_use_case.dart';
import 'package:wqty/features/home/domain/use_cases/search_use_case.dart';
import 'package:wqty/features/home/domain/use_cases/sub_categories_use_case.dart';
import '../state/home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final CategoriesUseCase categoriesUseCase;
  final PopularProviderUseCase popularProviderUseCase ;
  final SubCategoriesUseCase subCategoriesUseCase;
  final ProviderDetailsUseCase providerDetailsUseCase;
  final ProvidersUseCase providersUseCase;
  final AddReviewsForProviderUseCase addReviewsForProviderUseCase;
  final ProviderTimesUseCase providerTimesUseCase;
  final AddAppointmentUseCase addAppointmentUseCase ;
  final SearchUseCase searchUseCase ;
  final LastAppointmentUseCase lastAppointmentUseCase ;

  HomeCubit(
      this.categoriesUseCase,
      this.popularProviderUseCase,
      this.subCategoriesUseCase,
      this.providerDetailsUseCase,
      this.providersUseCase,
      this.addReviewsForProviderUseCase,
      this.providerTimesUseCase,
      this.addAppointmentUseCase,
      this.searchUseCase,
      this.lastAppointmentUseCase,
      ) : super(InitialState());


  List<category.Category> allCategories =[];
  getCategories() {
    emit(OnGetCategoriesLoadingState());

    categoriesUseCase(const NoParameter()).then((value) {
      value.fold((l) {
        emit(OnGetCategoriesErrorState());
      }, (r) {
        allCategories = r.data.categories;
        emit(OnGetCategoriesSuccessState());
      });
    }).catchError(((error) {
      emit(OnGetCategoriesCatchErrorState());
    }));
  }


   AppointmentData? lastAppointmentData;

  lastAppointment() {
    emit(OnGetLastAppointmentLoadingState());
    lastAppointmentUseCase(const NoParameter()).then((value) {
      value.fold((l) {
        emit(OnGetLastAppointmentErrorState());
      }, (r) {

          lastAppointmentData=r.appointment;
          emit(OnGetLastAppointmentSuccessState());

      });
    }).catchError((error) {
     emit(OnGetLastAppointmentCatchErrorState());
    });
  }

  List<PopularCategory> popularCategories =[];

  getPopularProviders(){
    emit(OnGetPopularProvidersLoadingState());
    popularProviderUseCase(PopularProviderParameter(
            latitude: CacheHelper.getDoubleDataFromShared("latitude"),
            longitude: CacheHelper.getDoubleDataFromShared("longitude")))
        .then((value) {
      value.fold((l) {
        emit(OnGetPopularProvidersErrorState());
      }, (r) {
        popularCategories=r.data.categories;
        emit(OnGetPopularProvidersSuccessState());
      });
    }).catchError(((error) {
      emit(OnGetPopularProviderCatchErrorState());
    }));
  }


  List<category.Category> allSubCategories =[];

  getSubCategories(int id) {
    emit(OnGetSubCategoriesLoadingState());
    subCategoriesUseCase(IdParameter(id: id)).then((value) {
      value.fold((l) {
        emit(OnGetSubCategoriesErrorState());
      }, (r) {
        allSubCategories = r.data.subCategories;
        emit(OnGetSubCategoriesSuccessState());
      });
    }).catchError((error){
      emit(OnGetSubCategoriesCatchErrorState());
    });
  }



  List<prov.Provider> allProviders = [];
  getProviders(int id) {
    emit(OnGetProvidersLoadingState());
    providersUseCase(IdParameter(id: id)).then((value) {
      value.fold((l) {
        emit(OnGetProvidersErrorState());
      }, (r) {
        allProviders = r.data.providers;
        emit(OnGetProvidersSuccessState());
      });
    }).catchError((error){
      emit(OnGetProviderCatchErrorState());
    });
  }

  late  prov.Provider  providerDetails;
  getProviderDetails(int id)async{
    emit(OnGetProviderDetailsLoadingState());
   await  providerDetailsUseCase(IdParameter(id: id)).then((value) {
      value.fold((l) {
        emit(OnGetProviderDetailsErrorState());
      }, (r) {
        providerDetails = r.data.provider;
        emit(OnGetProviderDetailsSuccessState());
      });
    }).catchError((error){
      emit(OnGetProviderDetailsCatchErrorState());
    });
  }




  GlobalKey<FormState> writeReviewGlobalKey = GlobalKey();
  TextEditingController writeReviewController = TextEditingController();
  int recommendedOrNot = 1;
  int rate =0;

  changeRecommendedYesOrNot(int value) {
    recommendedOrNot = value;
    emit(OnChangeRecommendedYesOrNotState());
  }

  changeRate(int value) {
    rate = value;

  }

  addReview(int id) {
    emit(OnAddReviewLoadingState());
    addReviewsForProviderUseCase(AddReviewParameter(
            providerId: id,
        rate: rate,
        review:writeReviewController.text ,
        recommended: recommendedOrNot))
        .then((value) {
          value.fold((l) {
            emit(OnAddReviewErrorState());
          }, (r) {
          emit(OnAddReviewSuccessState());
          });
    }).catchError((error){
      emit(OnAddReviewCatchErrorState());
    });
  }

  clearReview(){
    writeReviewController.clear();
    recommendedOrNot = 1;
    rate =0;
  }

  String monthValue = DateTime.now().month.toString();

  changeMonthOnSelectedDay(DateTime dateTime) {
    monthValue = dateTime.month.toString();
    emit(OnSelectedDayState());
  }

///
  ///
  ///
  ///
  ///
  List<String> slotsData = [];
  List<Time> timeMorningData=[];
  List<Time> timeAfternoonData=[];
  List<Time> timeEveningData=[];
  String? appointmentDate;

  getSlotsAndTime(String date) {
    emit(OnGetProviderTimesLoadingState());
    providerTimesUseCase(ProviderTimesParameter(providerId: providerDetails.id, date: date))
        .then((value) {
      value.fold((l) {
        emit(OnGetProviderTimesErrorState());
      }, (r) {
        appointmentDate = date;
        slotsChosenName="";
        slotsData.clear();
        timeMorningData.clear();
        timeAfternoonData.clear();
        timeEveningData.clear();

        if(r.data.evening != null){
          slotsChosenName=AppStrings.appointmentEveningText;
          slotsData.add(AppStrings.appointmentEveningText);
          timeEveningData.addAll(r.data.evening!.map((time) =>time).toList());
        }
        if(r.data.afternoon != null){
          slotsChosenName=AppStrings.appointmentAfternoonText;
          slotsData.add(AppStrings.appointmentAfternoonText);
          timeAfternoonData.addAll(r.data.afternoon!.map((time) =>time).toList());

        }
          if(r.data.morning != null){
            slotsChosenName=AppStrings.appointmentMorningText;
            slotsData.add(AppStrings.appointmentMorningText);
            timeMorningData.addAll(r.data.morning!.map((time) =>time).toList());

          }



        emit(OnGetProviderTimesSuccessState());
      });
    }).catchError((error){
      emit(OnGetProviderTimesCatchErrorState());
    });
  }


  String slotsChosenName="";
  choseSlots(String value){
     timeChosenName="" ;
    slotsChosenName=value;
    emit(OnChangeSlotsNameState());
  }
   String timeChosenName="";
   String chooseToTime="";

  choseTime(String timeFrom,String timeTo ){
    timeChosenName=timeFrom;
    chooseToTime=timeTo;
    emit(OnChangeTimeNameState());
  }

  int? slotId;
  choseSlotId(int value){
    slotId=value;
    print(slotId);
  }


  List<ProviderService> appointmentData=[];
  double appointmentPrice=0;

  addItemToAppointmentData(ProviderService service){
    appointmentData.add(service);
    appointmentPrice += double.parse(service.price);
    emit(OnChangeAppointmentState());
  }
  deleteItemFromAppointmentData(ProviderService service){
    appointmentData.remove(service);
    appointmentPrice -= double.parse(service.price);
    emit(OnChangeAppointmentState());
  }

  bool checkIsShadedOrNot(String text){
    for(ProviderService providerService in appointmentData){
      if(providerService.title.toUpperCase() ==text.toUpperCase()){
        return true;
      }
    }
   return false;
  }


  bool bookForAnother=true;
  changeBookForAnother(bool value){
    clearAnotherPerson();
    bookForAnother =value;
    emit(OnChangeBookForMeState());
  }
  TextEditingController nameConfirmTextEditingController= TextEditingController();
  TextEditingController phoneConfirmTextEditingController= TextEditingController();
  TextEditingController ageConfirmTextEditingController= TextEditingController();
  GlobalKey<FormState> nameGlobalKey = GlobalKey();
  GlobalKey<FormState> phoneGlobalKey = GlobalKey();
  GlobalKey<FormState> ageGlobalKey = GlobalKey();

  List<String> genders =["Female","Male"];
  String? gender;
  choseGender(String value){
    gender=value;
    emit(OnChangeGenderState());
  }

  ///
  ///
  ///

  clearAppointmentData(){
    slotsData = [];
    timeMorningData = [];
    timeAfternoonData = [];
    timeEveningData = [];
    appointmentDate = null;
    slotsChosenName="";
    timeChosenName="";
    chooseToTime="";
    slotId=null;
    appointmentData=[];
    appointmentPrice=0;
    bookForAnother=true;
    clearAnotherPerson();
  }
  clearAnotherPerson(){
    nameConfirmTextEditingController.clear();
    phoneConfirmTextEditingController.clear();
    ageConfirmTextEditingController.clear();
    gender=null;

  }

  confirmAppointment() {
    print(bookForAnother);
    print(providerDetails.id);
    print(nameConfirmTextEditingController.text,);
    print(phoneConfirmTextEditingController.text);
    print(gender);
    print(ageConfirmTextEditingController.text);
    print(appointmentDate);
    print(timeChosenName);
    print(slotId);
    print(appointmentData);
    emit(OnAddAppointmentLoadingState());
    addAppointmentUseCase(
      AddAppointmentParameter(
        typeOfRequest: bookForAnother ? 1 : 0,
        providerId: providerDetails.id,
        name: nameConfirmTextEditingController.text,
        phone: phoneConfirmTextEditingController.text,
        countryCode: "+20",
        gender: gender == "Female" ? 0 : 1,
        age: int.tryParse(ageConfirmTextEditingController.text) ?? 0,
        date: appointmentDate!,
        time: timeChosenName,
        slotId: slotId!.toString(),
        serviceIds: appointmentData.map((e) => e.id).toList(),
      ),
    ).then((value) {
      value.fold((l) {
        getSlotsAndTime(appointmentDate!);
        emit(OnAddAppointmentErrorState(l.message));
      }, (r) {

        emit(OnAddAppointmentSuccessState(r.appointmentId));
      });
    }).catchError((error) {
      emit(OnAddAppointmentCatchErrorState());
    });
  }

  GlobalKey<FormState> searchGlobalKey = GlobalKey();
  TextEditingController searchTextController = TextEditingController();
  List<prov.Provider> searchProviders=[];
  List<Category> searchCategories=[];

  search(){
    emit(OnSearchLoadingState());
    searchUseCase(SearchParameter(name: searchTextController.text)).then((value){
      value.fold((l) {
        emit(OnSearchErrorState());
      }, (r) {
        searchProviders=r.data.providersSearch;
        searchCategories=r.data.categoriesSearch;
        emit(OnSearchSuccessState());
      });
    } ).catchError((error){
      emit(OnSearchCatchErrorState());
    });
  }
  clearSearchBar(){
    searchTextController.clear();
  }

  static HomeCubit get(context) => BlocProvider.of(context);
}
