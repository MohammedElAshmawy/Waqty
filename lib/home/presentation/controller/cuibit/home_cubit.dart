
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wqty/core/services/location.dart';
import 'package:wqty/core/use_case/base_use_case.dart';
import 'package:wqty/core/utils/app_constant.dart';

import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/home/domain/entities/Last_appointment/appointment.dart';
import 'package:wqty/home/domain/entities/category.dart' as category;
import 'package:wqty/home/domain/entities/provider_times/provider_times_response.dart';

import 'package:wqty/home/domain/entities/search/search_response.dart';

import 'package:wqty/home/domain/entities/provider.dart'
    as prov;
import 'package:wqty/home/domain/use_cases/add_appointment_use_case.dart';
import 'package:wqty/home/domain/use_cases/add_review_use_case.dart';

import 'package:wqty/home/domain/use_cases/categories_use_case.dart';
import 'package:wqty/home/domain/use_cases/get_provider_times_use_case.dart';
import 'package:wqty/home/domain/use_cases/last_appointment_use_case.dart';
import 'package:wqty/home/domain/use_cases/provider_details_use_case.dart';
import 'package:wqty/home/domain/use_cases/providers_use_case.dart';
import 'package:wqty/home/domain/use_cases/search_use_case.dart';
import 'package:wqty/home/domain/use_cases/sub_categories_use_case.dart';
import '../state/home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final CategoriesUseCase categoriesUseCase;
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
    allCategories =[];
    emit(OnGetCategoriesLoadingState());
    print("categoris done");
    categoriesUseCase(const NoParameter()).then((value) {
      value.fold((l) {
        emit(OnGetCategoriesErrorState());
      }, (r) {
        allCategories = r.data.categories;
        emit(OnGetCategoriesSuccessState());

      });
    }).catchError(((error) {
      emit(OnCatchErrorHomeState());
    }));
  }
  List<category.Category> allSubCategories =[];

  getSubCategories(int id) {
    allSubCategories =[];
    emit(OnGetSubCategoriesLoadingState());
    print("SubCategoris done");
    subCategoriesUseCase(IdParameter(id: id)).then((value) {
      value.fold((l) {
        emit(OnGetSubCategoriesErrorState());
      }, (r) {
        allSubCategories = r.data.subCategories;
        emit(OnGetSubCategoriesSuccessState());

      });
    }).catchError((error){
      emit(OnCatchErrorHomeState());
    });
  }

  List<prov.Provider> allProviders = [];
  getProviders(int id) {
    allProviders=[];
    emit(OnGetProvidersLoadingState());
    print("Providers done");
    providersUseCase(IdParameter(id: id)).then((value) {
      value.fold((l) {
        emit(OnGetProvidersErrorState());
      }, (r) {
        allProviders = r.data.providers;
        emit(OnGetProvidersSuccessState());
      });
    }).catchError((error){
      emit(OnCatchErrorHomeState());
    });
  }

  late  prov.Provider  providerDetails;
  getProviderDetails(int id) {
    emit(OnGetProviderDetailsLoadingState());
    print("ProviderDetails done");
    providerDetailsUseCase(IdParameter(id: id)).then((value) {
      value.fold((l) {
        emit(OnGetProviderDetailsErrorState());
      }, (r) {
        providerDetails = r.data.provider;
        emit(OnGetProviderDetailsSuccessState());
      });
    }).catchError((error){
      emit(OnCatchErrorHomeState());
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
    emit(OnChangeRateState());
  }

  addReview(int id) {
    emit(OnAddReviewLoadingState());
    print("addReview ");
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
          clearReview();

          });
    }).catchError((error){

    });
  }
  clearReview(){
    writeReviewController.clear();
    recommendedOrNot = 1;
    rate =0;
  }

  // String monthValue = DateFormat.MMM().format(DateTime.now());
  String monthValue = DateTime.now().month.toString();

  // onSelectedMonth(monthsOfYear value){
  //   monthValue=KConstant.getNumberOfMonth(value.name.toString()).toString();
  //   print(monthValue);
  //   emit(OnSelectedMonthState());
  // }

  onSelectedDay(DateTime dateTime) {
    monthValue = dateTime.month.toString();
    emit(OnSelectedDayState());
  }


  List<String> slotsData = [];
  List<Time> timeMorningData=[];
  List<Time> timeAfternoonData=[];
  List<Time> timeEveningData=[];
  String? appointmentDate;
  getSlotsAndTime(String date) {
    emit(OnGetProviderTimesLoadingState());
    print(providerDetails.id);
    providerTimesUseCase(ProviderTimesParameter(providerId: providerDetails.id, date: date))
        .then((value) {
      value.fold((l) {
        emit(OnGetProviderTimesErrorState());
      }, (r) {
        print(r);
        ///
        appointmentDate = date;
        slotsData.clear();
        timeMorningData.clear();
        timeAfternoonData.clear();
        timeEveningData.clear();
        ///
          if(r.data.morning != null){
            ///
            slotsData.add(KString.appointmentMorningText);
            timeMorningData.addAll(r.data.morning!.map((time) =>time).toList());
            print(timeMorningData);
          }
          if(r.data.afternoon != null){
            slotsData.add(KString.appointmentAfternoonText);
            timeAfternoonData.addAll(r.data.afternoon!.map((time) =>time).toList());
            print(timeAfternoonData);
          }
          if(r.data.evening != null){
            slotsData.add(KString.appointmentEveningText);
            timeEveningData.addAll(r.data.evening!.map((time) =>time).toList());
            print(timeEveningData);
          }
          print(slotsData);
        print(r.data.morning!.length);
        emit(OnGetProviderTimesSuccessState());
      });
    }).catchError((){
      print("kkkkkk");
    });
  }

  String slotsChosenName=KString.appointmentMorningText;
  choseSlots(String value){
    slotsChosenName=value;
    emit(OnChangeSlotsNameState());
  }
   String? timeChosenName ;
  choseTime(String value){
    timeChosenName=value;
    emit(OnChangeTimeNameState());
  }
  int? slotId;
  choseSlotId(int value){
    slotId=value;
  }

  List<String> appointmentData=[];

  addItemToAppointmentData(String item){
    appointmentData.add(item);
    emit(OnChangeAppointmentState());
  }
  deleteItemFromAppointmentData(String item){
    appointmentData.remove(item);
    emit(OnChangeAppointmentState());
  }

  bool bookForAnother=true;
  changeBookForAnother(bool value){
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
  confirmAppointment() {
    emit(OnAddAppointmentLoadingState());
    addAppointmentUseCase(
      AddAppointmentParameter(
          typeOfRequest: bookForAnother ? 1 : 0,
          providerId: providerDetails.id,
          name: nameConfirmTextEditingController.text,
          phone: phoneConfirmTextEditingController.text,
          countryCode: "+20",
          gender: gender == "Female" && gender != null
              ? genders.indexOf("Female")
              : genders.indexOf("Male"),
          age: int.tryParse(ageConfirmTextEditingController.text),
          date: appointmentDate!,
          time: timeChosenName!,
          slotId: slotId!.toString(),
          ///
          examinationType:0),
    ).then((value) {
      value.fold((l) {
        ///
        print(l.message);
        emit(OnAddAppointmentErrorState());

      }, (r) {
        print(r.status);
        print(r.message);
        emit(OnAddAppointmentSuccessState());
      });
    });
  }

  ///
  GlobalKey<FormState> searchGlobalKey = GlobalKey();
  TextEditingController searchTextController = TextEditingController();
  List<SearchProvider> searchProviders=[];
  List<SearchCategory> searchCategories=[];
  search(){
    emit(OnSearchLoadingState());
    searchUseCase(SearchParameter(name: searchTextController.text)).then((value){
      value.fold((l) {
        print(l.message);
        emit(OnSearchErrorState());
      }, (r) {
        searchProviders.clear();
        searchCategories.clear();
        searchProviders=r.data.providersSearch;
        searchCategories=r.data.categoriesSearch;
        print(r.status);
        print(searchProviders);
        print(searchCategories);
        print("hello hello hello ");

        emit(OnSearchSuccessState());
      });
    } );
  }

  List? lastAppointmentISEmpty;
  late AppointmentData lastAppointmentData;

  lastAppointment() {
    // YourLocation.getLocation();
    emit(OnGetLastAppointmentLoadingState());
    lastAppointmentUseCase(const NoParameter()).then((value) {
      value.fold((l) {
        print(l.message);
        emit(OnGetLastAppointmentErrorState());
      }, (r) {
        print("last done2");
        if (r.appointment != null) {
          lastAppointmentISEmpty = [];
          lastAppointmentData=r.appointment!;
          print(lastAppointmentData.date);
        } else {
          lastAppointmentISEmpty = null;
        }
        emit(OnGetLastAppointmentSuccessState());
      });
    }).catchError((error) {
      print("last done33");
    });
  }

  static HomeCubit get(context) => BlocProvider.of(context);
}
