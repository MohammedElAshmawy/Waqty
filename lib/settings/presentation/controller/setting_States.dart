abstract class settingStates{}

class settingInitialState  extends settingStates{}

class changeBottomNavigationState extends settingStates{}

class pickFileLoadingState extends settingStates{}

class pickFileSuccessState extends settingStates{}

class getAccountInfoLoadingState extends settingStates{}

class getAccountInfoSuccessState extends settingStates{}

class getAccountInfoOnCatchErrorState extends settingStates{}

class getAccountInfoErrorState extends settingStates{
  getAccountInfoErrorState(String message);
}

class updatePasswordLoadingState extends settingStates{}

class updatePasswordSuccessState extends settingStates{}

class updatePasswordErrorState extends settingStates{
  updatePasswordErrorState(Map<String,dynamic> message);
}

class updatePasswordCatchErrorState extends settingStates{}

class updateProfileLoadingState extends settingStates{}

class updateProfileSuccessState extends settingStates{}

class updateProfileErrorState extends settingStates{
  updateProfileErrorState(Map<String,dynamic> message);
}

class updateProfileCatchErrorState extends settingStates{}

class editingData extends settingStates{}