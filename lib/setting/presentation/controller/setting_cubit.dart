import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wqty/setting/domain/entities/account_information/account_information_response.dart';
import 'package:wqty/setting/domain/entities/get_review_data.dart';
import 'package:wqty/setting/domain/use_cases/get_review_data_usecase.dart';
import 'package:wqty/setting/domain/use_cases/account_information_use_case.dart';
import 'package:wqty/setting/domain/use_cases/send_feedback_usecase.dart';
import 'package:wqty/setting/domain/use_cases/update_password_usecase.dart';
import 'package:wqty/setting/domain/use_cases/update_profile_usecase.dart';
import 'package:wqty/core/use_case/base_use_case.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:file_picker/file_picker.dart';
import 'package:wqty/setting/presentation/controller/setting_states.dart';

class SettingCubit extends Cubit<SettingStates>{
  SettingCubit(
      this.getUserDtaUseCase,
      this.updatePasswordUseCase,
      this.updateProfileUseCase,
      this.sendFeedBackUseCase,
      this.getReviewDataUseCase
      ): super(SettingInitialState());

  final GetUserDtaUseCase getUserDtaUseCase;
  final UpdatePasswordUseCase updatePasswordUseCase;
  final UpdateProfileUseCase updateProfileUseCase;
  final SendFeedBackUseCase sendFeedBackUseCase;
  final GetReviewDataUseCase getReviewDataUseCase;

  TextEditingController writeReviewTextEditingController=TextEditingController();
  int rate =0;
  changeRate(int value) {
    rate = value;
    emit(OnChangeRateSettingState());
  }


  TextEditingController oldPasswordTextEditingController=TextEditingController();
  TextEditingController newPasswordTextEditingController=TextEditingController();
  TextEditingController confirmPasswordTextEditingController=TextEditingController();


  TextEditingController locationTextEditingController=TextEditingController();
  TextEditingController genderTextEditingController=TextEditingController();

  final GlobalKey<FormState> writeReviewFromKey=GlobalKey();
  final GlobalKey<FormState> oldPasswordFromKey=GlobalKey();
  final GlobalKey<FormState> newPasswordFromKey=GlobalKey();
  final GlobalKey<FormState> confirmPasswordFromKey=GlobalKey();


  /// make piked file == null when out or in the page
  PlatformFile? pickedFile;
  File? fileToDisplay;

  void pickFile() async{
    emit(PickFileLoadingState());
    dynamic result=await FilePicker.platform.pickFiles(
      type: FileType.image,
      allowMultiple: false,
    );
    pickedFile=result!.files.first;
    fileToDisplay=File(pickedFile!.path.toString());
    emit(PickFileSuccessState());
  }


  List<bool> obscureText = [true, true, true];

  changeObscureText(
      {bool oldPassword = false,
        bool newPassword = false,
        bool confirmPassword = false,
        }) {
    if (oldPassword) {
      obscureText[0] = !obscureText[0];
      emit(OnObscureTextChangedOldPasswordState(obscureText[0]));
    } else if (newPassword) {
      obscureText[1] = !obscureText[1];
      emit(OnObscureTextChangedNewPasswordState(obscureText[1]));
    } else if (confirmPassword) {
      obscureText[2] = !obscureText[2];
      emit(OnObscureTextChangedConfirmPasswordState(obscureText[2]));
    }
  }




  TextEditingController nameTextEditingController=TextEditingController();
  TextEditingController emailTextEditingController=TextEditingController();
  TextEditingController phoneTextEditingController=TextEditingController();
  final GlobalKey<FormState> emailFromKey=GlobalKey();
  final GlobalKey<FormState> phoneFromKey=GlobalKey();
  final GlobalKey<FormState> nameFromKey=GlobalKey();

  AccountInformationResponse? userData;

   getAccountInfo() {
    emit(GetAccountInfoLoadingState());
    getUserDtaUseCase.call(const NoParameter()).
    then((value) {
      value.fold((l) {
        emit(GetAccountInfoErrorState(l.message));
      }, (r) {
        userData=r;
        emit(GetAccountInfoSuccessState());
      });
    }).catchError((error){
      emit(GetAccountInfoOnCatchErrorState());
    });
  }



///
  ///
  ///
  GetReviewData? reviewData;

   getReviewData(){
     emit(GetReviewDataLoadingState());
     getReviewDataUseCase.call(const NoParameter()).then((value) {
       value.fold((l) {
         print(reviewData!.createdAt);
         emit(GetAccountInfoErrorState(l.message));
       }, (r)  {
         emit(GetReviewDataSuccessState());
         reviewData=r;
       });
     });
   }


  updatePassword() {
    emit(UpdatePasswordLoadingState());

    print("updatePassword fun");
    updatePasswordUseCase(
      UpdatePasswordParameter(
          oldPassword: oldPasswordTextEditingController.text,
          newPassword: newPasswordTextEditingController.text,
          confirmationPassword: confirmPasswordTextEditingController.text),
    ).then((value) {
      value.fold((l) {
        print("not done");
        emit(UpdatePasswordErrorState(l.message));
        // KConstant.toast(l.message.toString());
      }, (r) {
        print("done");

        // oldPasswordTextEditingController.clear();
        // newPasswordTextEditingController.clear();
        // confirmPasswordTextEditingController.clear();
        // KConstant.toast(KString.passwordUpdatedSuccessfully);
        emit(UpdatePasswordSuccessState());
      });
    }).catchError((e) {
      print("error");
      emit(UpdatePasswordCatchErrorState());
    });
  }

  updateProfile(){
     //
     // emit(UpdateProfileLoadingState());
     // updateProfileUseCase(
     //   UpdateProfileParameter(
     //   //      name: nameTextEditingController.text == ''
     //   //          ? userData!.name
     //   //          : nameTextEditingController.text,
     //   //      email: emailTextEditingController.text == ''
     //   //          ? userData!.email
     //   //          : emailTextEditingController.text,
     //   //      phone: phoneTextEditingController.text == ''
     //   //          ? userData!.phone
     //   //          : phoneTextEditingController.text,
     //   //      location: locationTextEditingController.text == ''
     //   //          ? userData!.address
     //   //          : locationTextEditingController.text,
     //   //      )
     // ).then((value) {
     //   value.fold((l) {
     //     emit(UpdateProfileErrorState(l.message));
     //   },
     //     (r) {
     //     nameTextEditingController.clear();
     //     emailTextEditingController.clear();
     //     phoneTextEditingController.clear();
     //     locationTextEditingController.clear();
     //     genderTextEditingController.clear();
     //     emit(UpdateProfileSuccessState());
     //     });
     // }).catchError((error){
     //    print(error.toString());
     // });
  }

  sendFeedback(){
     emit(SendFeedbackLoadingState());
     sendFeedBackUseCase(
       SendFeedbackParameter(
           rate: rate,
           feedback: writeReviewTextEditingController.text)
     ).then((value) {
       value.fold(
               (l) {
                 emit(SendFeedbackErrorState(l.message));
                 print(l.message.toString());
                 KConstant.toast(l.message.toString());
               },
               (r) {
                 writeReviewTextEditingController.clear();
                 emit(SendFeedbackSuccessState());
               });
     });
  }

  static SettingCubit get(context)=>BlocProvider.of(context);
}