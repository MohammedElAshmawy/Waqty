import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wqty/features/nearby/domain/entities/search_Location/provider.dart';
import 'package:wqty/features/nearby/domain/use_cases/search_Location_use_case.dart';
import '../state/nearby_state.dart';

class NearbyCubit extends Cubit<NearbyState> {
  final SearchLocationUseCase searchLocationUseCase ;

  NearbyCubit(
      this.searchLocationUseCase,
      ) : super(InitialState());

  TextEditingController searchTextController=TextEditingController();
  GlobalKey<FormState> searchGlobalKey = GlobalKey();
  List<Provider> searchLocationProviders=[];

  searchLocation(){
      emit(OnSearchLocationLoadingState());
      searchLocationUseCase(SearchLocationParameter(place: searchTextController.text)).then((value){
        value.fold((l) {
          emit(OnSearchLocationErrorState());
        }, (r) {
          searchLocationProviders=r.data.providersSearch;
          if(searchLocationProviders.isEmpty){
            emit(OnSearchLocationErrorState());
          }else{
            emit(OnSearchLocationSuccessState());
          }

        });
      } ).catchError((error){
       emit(OnSearchLocationCatchErrorState());
      });
  }

  static NearbyCubit get(context) => BlocProvider.of(context);
}
