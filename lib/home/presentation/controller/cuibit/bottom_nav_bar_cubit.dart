import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wqty/home/presentation/controller/state/bottom_nav_bar_state.dart';


class BottomNavBarCubit extends Cubit<BottomNavBarState> {
  BottomNavBarCubit():super(InitialState());

  int currentIndex=0;

  void changeIndex(int i) {
    currentIndex = i;
    print(currentIndex);
    emit(OnBottomNavBarChangedState());
  }

  static BottomNavBarCubit get(context) => BlocProvider.of(context);
}
