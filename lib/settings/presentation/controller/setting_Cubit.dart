import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wqty/Settings/domain/entities/user_data_entities.dart';
import 'package:wqty/Settings/domain/use_cases/get_user_data_usecase.dart';
import 'package:wqty/Settings/domain/use_cases/update_password_usecase.dart';
import 'package:wqty/Settings/domain/use_cases/update_profile_usecase.dart';
import 'package:wqty/Settings/presentation/controller/setting_States.dart';
import 'package:wqty/core/use_case/base_use_case.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:file_picker/file_picker.dart';

class settingCubit extends Cubit<settingStates>{
  settingCubit(this.getUserDtaUseCase,this.updatePasswordUseCase,this.updateProfileUseCase): super(settingInitialState());

  final GetUserDtaUseCase getUserDtaUseCase;
  final UpdatePasswordUseCase updatePasswordUseCase;
  final UpdateProfileUseCase updateProfileUseCase;


  TextEditingController writeReviewTextEditingController=TextEditingController();
  TextEditingController oldPasswordTextEditingController=TextEditingController();
  TextEditingController newPasswordTextEditingController=TextEditingController();
  TextEditingController confirmPasswordTextEditingController=TextEditingController();
  TextEditingController nameTextEditingController=TextEditingController();
  TextEditingController emailTextEditingController=TextEditingController();
  TextEditingController phoneTextEditingController=TextEditingController();
  TextEditingController locationTextEditingController=TextEditingController();
  TextEditingController genderTextEditingController=TextEditingController();

  final GlobalKey<FormState> writeReviewFromKey=GlobalKey();
  final GlobalKey<FormState> oldPasswordFromKey=GlobalKey();
  final GlobalKey<FormState> newPasswordFromKey=GlobalKey();
  final GlobalKey<FormState> confirmPasswordFromKey=GlobalKey();

  PlatformFile? pickedFile;
  File? fileToDisplay;

  void pickFile() async{
    emit(pickFileLoadingState());
     dynamic result=await FilePicker.platform.pickFiles(
      allowMultiple: false,
    );
    pickedFile=result!.files.first;
    fileToDisplay=File(pickedFile!.path.toString());
    emit(pickFileSuccessState());
  }

  GetUserDataEntities? userData;
   getAccountInfo() {
    emit(getAccountInfoLoadingState());
    getUserDtaUseCase.call(NoParameter()).
    then((value) {
      value.fold((l) {
        emit(getAccountInfoErrorState(l.message));
      }, (r) {
        emit(getAccountInfoSuccessState());
        userData=r;
        print(userData!.name);
      });
    }).catchError((error){
      emit(getAccountInfoOnCatchErrorState());
      print(error.toString());
    });
    return userData;
  }

  updatePassword() {
    emit(updatePasswordLoadingState());
    updatePasswordUseCase(
      UpdatePasswordParameter(
          oldPassword: oldPasswordTextEditingController.text,
          newPassword: newPasswordTextEditingController.text,
          confirmationPassword: confirmPasswordTextEditingController.text),
    ).then((value) {
      value.fold((l) {
        emit(updatePasswordErrorState(l.message));
        KConstant.toast(l.message.toString());
      }, (r) {
        oldPasswordTextEditingController.clear();
        newPasswordTextEditingController.clear();
        confirmPasswordTextEditingController.clear();
        KConstant.toast(KString.passwordUpdatedSuccessfully);
        emit(updatePasswordSuccessState());
      });
    }).catchError((e) {
      emit(updatePasswordCatchErrorState());
      print(e.toString());
    });
  }

  updateProfile(){
     emit(updateProfileLoadingState());
     updateProfileUseCase(
       UpdateProfileParameter(
            name: nameTextEditingController.text == ''
                ? userData!.name
                : nameTextEditingController.text,
            email: emailTextEditingController.text == ''
                ? userData!.email
                : emailTextEditingController.text,
            phone: phoneTextEditingController.text == ''
                ? userData!.phone
                : phoneTextEditingController.text,
            location: locationTextEditingController.text == ''
                ? userData!.address
                : locationTextEditingController.text,
            )
     ).then((value) {
       value.fold((l) {
         emit(updateProfileErrorState(l.message));
         KConstant.toast(l.message.toString());
       },
         (r) {
         nameTextEditingController.clear();
         emailTextEditingController.clear();
         phoneTextEditingController.clear();
         locationTextEditingController.clear();
         genderTextEditingController.clear();
         KConstant.toast(KString.updateSuccessfully);
         emit(updateProfileSuccessState());
         });
     }).catchError((error){
       print(error.toString());
     });
  }

  static settingCubit get(context)=>BlocProvider.of(context);
}