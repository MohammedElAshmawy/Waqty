import 'package:flutter_bloc/flutter_bloc.dart';
import '../state/nearby_state.dart';

class NearbyCubit extends Cubit<NearbyState> {

  NearbyCubit() : super(InitialState());

  static NearbyCubit get(context) => BlocProvider.of(context);
}
