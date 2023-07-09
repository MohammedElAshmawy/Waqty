abstract class SettingStates{}

class SettingInitialState  extends SettingStates{}




class ChangeSettingState extends SettingStates{}





class OnChangeRateSettingState extends SettingStates{}

class ChangeBottomNavigationState extends SettingStates{}

class PickFileLoadingState extends SettingStates{}

class PickFileSuccessState extends SettingStates{}



class GetAccountInfoLoadingState extends SettingStates{}
class GetAccountInfoSuccessState extends SettingStates{}
class GetAccountInfoErrorState extends SettingStates{
  GetAccountInfoErrorState(String message);}
class GetAccountInfoOnCatchErrorState extends SettingStates{}






class GetReviewDataLoadingState extends SettingStates{}

class GetReviewDataSuccessState extends SettingStates{}

class GetReviewDataOnCatchErrorState extends SettingStates{}





class UpdatePasswordLoadingState extends SettingStates{}
class UpdatePasswordSuccessState extends SettingStates{}
class UpdatePasswordErrorState extends SettingStates{
  final String message;

  UpdatePasswordErrorState(this.message);
}
class UpdatePasswordCatchErrorState extends SettingStates{}



class UpdateProfileLoadingState extends SettingStates{}
class UpdateProfileSuccessState extends SettingStates{}
class UpdateProfileErrorState extends SettingStates{
  final String message;
   UpdateProfileErrorState(this.message);
}
class UpdateProfileCatchErrorState extends SettingStates{}


class EditingData extends SettingStates{}


class OnObscureTextChangedOldPasswordState extends SettingStates {
  final bool oldPassword;

  OnObscureTextChangedOldPasswordState(this.oldPassword);
}
class OnObscureTextChangedNewPasswordState extends SettingStates {
  final bool newPassword;

  OnObscureTextChangedNewPasswordState(this.newPassword);
}
class OnObscureTextChangedConfirmPasswordState extends SettingStates {
  final bool confirmPassword;

  OnObscureTextChangedConfirmPasswordState(this.confirmPassword);
}

class SendFeedbackLoadingState extends SettingStates{}
class SendFeedbackSuccessState extends SettingStates{}
class SendFeedbackErrorState extends SettingStates{
  SendFeedbackErrorState(dynamic message);
}
class SendFeedbackCatchErrorState extends SettingStates{}











