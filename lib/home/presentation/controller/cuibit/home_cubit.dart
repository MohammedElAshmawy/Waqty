import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:wqty/core/use_case/base_use_case.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/home/domain/entities/categories/categories_response.dart'
    as cat;
import 'package:wqty/home/domain/entities/provider_times/provider_times_response.dart';
import 'package:wqty/home/domain/entities/providers_details/provide_details_response.dart'
    as provDetail;
import 'package:wqty/home/domain/entities/reviews_by_provider/get_all_reviews_by_provider.dart';
import 'package:wqty/home/domain/entities/sub_categories/sub_categories_response.dart'
    as subCat;
import 'package:wqty/home/domain/entities/providers/provider_response.dart'
    as provs;
import 'package:wqty/home/domain/use_cases/add_review_use_case.dart';

import 'package:wqty/home/domain/use_cases/categories_use_case.dart';
import 'package:wqty/home/domain/use_cases/get_provider_times_use_case.dart';
import 'package:wqty/home/domain/use_cases/provider_details_use_case.dart';
import 'package:wqty/home/domain/use_cases/providers_use_case.dart';
import 'package:wqty/home/domain/use_cases/sub_categories_use_case.dart';
import '../state/home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final CategoriesUseCase categoriesUseCase;
  final SubCategoriesUseCase subCategoriesUseCase;
  final ProviderDetailsUseCase providerDetailsUseCase;
  final ProvidersUseCase providersUseCase;
  final AddReviewsForProviderUseCase addReviewsForProviderUseCase;
  final ProviderTimesUseCase providerTimesUseCase;

  // final AllReviewsForProviderUseCase allReviewsForProviderUseCase;

  HomeCubit(
    this.categoriesUseCase,
    this.subCategoriesUseCase,
    this.providerDetailsUseCase,
    this.providersUseCase,
    this.addReviewsForProviderUseCase,
    this.providerTimesUseCase,
    // this.allReviewsForProviderUseCase,
  ) : super(InitialState());

  cat.Data dataOfAllCategories = cat.Data(categories: []);

  // AllReviewsResponse  dataOfAllReviews = AllReviewsResponse(data: []);

  getCategories() {
    emit(OnGetCategoriesLoadingState());
    print("categoris done");
    categoriesUseCase(NoParameter()).then((value) {
      value.fold((l) {
        print("hello ");
        emit(OnGetCategoriesErrorState());
      }, (r) {
        dataOfAllCategories = r.data;
        emit(OnGetCategoriesSuccessState());
      });
    });
  }

  subCat.Data dataOfAllSubCategories = subCat.Data(subCategories: []);
  getSubCategories(int id) {
    emit(OnGetSubCategoriesLoadingState());
    print("SubCategoris done");
    subCategoriesUseCase(IdParameter(id: id)).then((value) {
      value.fold((l) {
        emit(OnGetSubCategoriesErrorState());
      }, (r) {
        dataOfAllSubCategories = r.data;
        emit(OnGetSubCategoriesSuccessState());
      });
    });
  }

  late provDetail.Provider providerDetails;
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
    });
  }

  List<provs.Provider> dataOfAllProviders = [];
  getProviders(int id) {
    emit(OnGetProvidersLoadingState());
    print("Provider done");
    providersUseCase(IdParameter(id: id)).then((value) {
      value.fold((l) {
        emit(OnGetProvidersErrorState());
      }, (r) {
        dataOfAllProviders = r.data.providers;
        emit(OnGetProvidersSuccessState());
      });
    });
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

  // getReviews(){
  //   emit(OnGetReviewsLoadingState());
  //   print("reviews done");
  //   allReviewsForProviderUseCase(NoParameter()).then((value){
  //     value.fold((l) {
  //       emit(OnGetReviewsErrorState());
  //     }, (r) {
  //       dataOfAllReviews = r ;
  //       emit(OnGetReviewsSuccessState());
  //     });    } );
  // }

  String getDaysLeft(int index) {
    String date = providerDetails.review[index].createdAt
        .substring(0, providerDetails.review[index].createdAt.indexOf("T"));
    int daysLeft = DateTime.now()
        .difference(DateTime(int.parse(date.split("-")[0]),
            int.parse(date.split("-")[1]), int.parse(date.split("-")[2])))
        .inDays;
    return daysLeft == 0
        ? KString.allReviewsTodayText
        : daysLeft == 1
            ? "${daysLeft}  ${KString.allReviewsDayAgoText}"
            : "${daysLeft}  ${KString.allReviewsDaysAgoText}";
  }

  GlobalKey<FormState> writeReviewGlobalKey = GlobalKey();
  TextEditingController writeReviewController = TextEditingController();
  int recommendedOrNot=0 ;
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
    addReviewsForProviderUseCase(AddReviewParameter(
            providerId: id, rate: rate, review:writeReviewController.text , recommended: recommendedOrNot))
        .then((value) {
          value.fold((l) {
            print(l.message);
            emit(OnAddReviewErrorState());
          }, (r) {
          print( r.message);
          emit(OnAddReviewSuccessState());
          });
    });
  }
  List<String> slotsData = [];
  List<Time> timeMorningData=[];
  List<Time> timeAfternoonData=[];
  List<Time> timeEveningData=[];
  getSlotsAndTime(String date) {
    emit(OnGetProviderTimesLoadingState());
    providerTimesUseCase(ProviderTimesParameter(providerId: 7, date: date))
        .then((value) {
      value.fold((l) {
        print(l.message);
        emit(OnGetProviderTimesErrorState());
      }, (r) {
        ///
        slotsData.clear();
        timeMorningData.clear();
        timeAfternoonData.clear();
        timeEveningData.clear();
          if(r.data.day.morning != null){
            slotsData.add(KString.appointmentMorningText);
            timeMorningData.addAll(r.data.day.morning!.map((time) =>time).toList());
            print(timeMorningData);
          }
          if(r.data.day.afternoon != null){
            slotsData.add(KString.appointmentAfternoonText);
            timeAfternoonData.addAll(r.data.day.afternoon!.map((time) =>time).toList());
            print(timeAfternoonData);
          }
          if(r.data.day.evening != null){
            slotsData.add(KString.appointmentEveningText);
            timeEveningData.addAll(r.data.day.evening!.map((time) =>time).toList());
            print(timeEveningData);
          }
          print(slotsData);
        print(r.data.day.morning!.length);
        emit(OnGetProviderTimesSuccessState());
      });
    });
  }

  String slotsChosenName=KString.appointmentMorningText;
  choseSlots(String value){
    slotsChosenName=value;
    emit(OnChangeSlotsNameState());
  }
   String timeChosenName="";
  choseTime(String value){
    timeChosenName=value;
    emit(OnChangeTimeNameState());
  }
  List<String> appointmentData=[KString.appointmentTypeExaminationText,KString.appointmentTypeReExaminationText];
  String appointmentType="";

  choseType(String value){
    appointmentType=value;
    emit(OnChangeTypeNameState());
  }
///
  GlobalKey<FormState> searchGlobalKey = GlobalKey();
  TextEditingController searchTextController = TextEditingController();



  static HomeCubit get(context) => BlocProvider.of(context);
}
