import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wqty/authentication/domain/entities/Register/DataRegister.dart';
import 'package:wqty/authentication/domain/entities/login/Login_person.dart';
import 'package:wqty/authentication/domain/use_cases/Login_use_case.dart';
import 'package:wqty/authentication/domain/use_cases/forget_password_or_recent_code_use_case.dart';
import 'package:wqty/authentication/domain/use_cases/gender_use_case.dart';
import 'package:wqty/authentication/domain/use_cases/register_use_case.dart';
import 'package:wqty/authentication/domain/use_cases/reser_password_use_case.dart';
import 'package:wqty/authentication/domain/use_cases/verify_code_use_case.dart';
import 'package:wqty/core/utils/app_constant.dart';

import '../Screens/boarding_screen.dart';

part 'authentication_state.dart';

class AuthenticationCubit extends Cubit<AuthenticationState> {
  final LoginWithEmailAndPasswordUseCase loginWithEmailAndPasswordUseCase;
  final RegisterUseCase registerUseCase;
  final GenderMaleOrFemaleUseCase genderMaleOrFemaleUseCase;
  final VerifyCodeUseCAse verifyCodeUseCAse;
  final ForgetPasswordOrRecentCodeUseCase forgetPasswordOrRecentCodeUseCase;
  final ResetPasswordUseCase resetPasswordUseCase;

  AuthenticationCubit(
    this.loginWithEmailAndPasswordUseCase,
    this.registerUseCase,
    this.genderMaleOrFemaleUseCase,
    this.verifyCodeUseCAse,
    this.resetPasswordUseCase,
    this.forgetPasswordOrRecentCodeUseCase, {
    this.second = 0,
    this.minutes = 2,
  }) : super(OnBoardingInitialState());

  int currentPage = 0;
  PageController pageController = PageController(initialPage: 0);

  changeStateInScreen() {
    emit(changeState());
  }

  void onPageChanged(int i) {
    currentPage = i;
    emit(OnPageChangedState(currentPage));
  }

  getPercentPage() {
    switch (currentPage) {
      case 0:
        return .33;
      case 1:
        return .66;
      case 2:
        return 0.95;
    }
    emit(OnPageChangedState(currentPage));
  }

  void nextPageView(context) async {
    await pageController.nextPage(
        duration:const Duration(milliseconds: 400), curve: Curves.ease);
  }

  void nextPageViewOrNavigateToBoardingScreen(context) {
    if (currentPage != 2) {
      nextPageView(context);
    } else if (currentPage == 2) {
      ///TO-DO
      KConstant.navigateToNextScreen(context, Boarding());
    }
  }

  List<bool> obscureText = [true, true, true, true];

  changeObscureText(
      {bool signIn = false,
      bool register = false,
      bool resetPassword = false,
      bool confirmResetPassword = false}) {
    if (signIn) {
      obscureText[0] = !obscureText[0];
      emit(OnObscureTextChangedSignInState(obscureText[0]));
    } else if (register) {
      obscureText[1] = !obscureText[1];
      emit(OnObscureTextChangedRegisterState(obscureText[1]));
    } else if (resetPassword) {
      obscureText[2] = !obscureText[2];
      emit(OnObscureTextChangedResetPasswordState(obscureText[2]));
    } else if (confirmResetPassword) {
      obscureText[3] = !obscureText[3];
      emit(OnObscureTextChangedConfirmResetPasswordState(obscureText[3]));
    }
  }

  //...

  TextEditingController emailEditingControllerSignIn = TextEditingController();
  TextEditingController passwordEditingControllerSignIn =
      TextEditingController();
  final GlobalKey<FormState> emailFormKeySignIn = GlobalKey();
  final GlobalKey<FormState> passwordFormKeySignIn = GlobalKey();

  loginWithEmailAndPassword(context) {
    emit(OnLoadingLoginState());
    loginWithEmailAndPasswordUseCase(LoginParameter(
            email: emailEditingControllerSignIn.text.trim(),
            password: passwordEditingControllerSignIn.text.trim()))
        .then((value) {
      value.fold((l) {
        emit(OnLoginErrorState(l.message));
      }, (r) {
        emit(OnLoginSuccessState(r.data));
        emailEditingControllerSignIn.clear();
        passwordEditingControllerSignIn.clear();
      });
    }).catchError((error) {
      print(error);
      emit(OnCatchErrorState());
    });
  }

  //.............

  GlobalKey<FormState> firstNameRegisterGlobalKey = GlobalKey();
  GlobalKey<FormState> lastNameRegisterGlobalKey = GlobalKey();
  GlobalKey<FormState> emailRegisterGlobalKey = GlobalKey();
  GlobalKey<FormState> codeRegisterGlobalKey = GlobalKey();
  GlobalKey<FormState> phoneRegisterGlobalKey = GlobalKey();
  GlobalKey<FormState> passwordRegisterGlobalKey = GlobalKey();

  TextEditingController firstNameEditingControllerRegister =
      TextEditingController();
  TextEditingController lastNameEditingControllerRegister =
      TextEditingController();
  TextEditingController emailEditingControllerRegister =
      TextEditingController();
  TextEditingController codeEditingControllerRegister = TextEditingController();
  TextEditingController phoneEditingControllerRegister =
      TextEditingController();
  TextEditingController passwordEditingControllerRegister =
      TextEditingController();

  register() {
    print(emailEditingControllerRegister.text);
    emit(OnLoadingRegisterState());
    registerUseCase(
      RegisterParameter(
        firstName: firstNameEditingControllerRegister.text.trim(),
        lastName: lastNameEditingControllerRegister.text.trim(),
        email: emailEditingControllerRegister.text.trim(),
        countryCode: "20",
        phone: phoneEditingControllerRegister.text.startsWith("0")
            ? phoneEditingControllerRegister.text.substring(1)
            : phoneEditingControllerRegister.text.trim(),
        password: passwordEditingControllerRegister.text.trim(),
      ),
    ).then((value) {
      value.fold((l) {
        print("left");
        // print(object)
        print(l.message);
        emit(OnRegisterErrorState(l.message));
      }, (r) {
        print("right");
        print(r.verifyCode);
        print(r.user!.phone);
        emit(OnRegisterSuccessState(r));
      });
    })
    .
    catchError((onError) {
      print("error");
      emit(OnCatchErrorState());
    })
  ;
  }

  //...
  String? gender;

  setGenderZeroOrOne(String genderZeroOrOne) {
    gender = genderZeroOrOne;
    emit(OnSetGenderZeroOrOneState());
  }

  setGenderMaleOrFemale() {
    emit(OnLoadingGenderState());
    genderMaleOrFemaleUseCase(
      GenderParameter(
        gender: gender!,
      ),
    ).then((value) {
      value.fold((l) {
        emit(OnGenderErrorState(l.message));
      }, (r) {
        emit(OnGenderSuccessState());
      });
    }).catchError((error) {
      print(error);
      emit(OnCatchErrorState());
    });
  }

  //...
  GlobalKey<FormState> globalKeyValidationRegister1 = GlobalKey();
  GlobalKey<FormState> globalKeyValidationRegister2 = GlobalKey();
  GlobalKey<FormState> globalKeyValidationRegister3 = GlobalKey();
  GlobalKey<FormState> globalKeyValidationRegister4 = GlobalKey();

  TextEditingController editingControllerValidationRegister1 =
      TextEditingController();
  TextEditingController editingControllerValidationRegister2 =
      TextEditingController();
  TextEditingController editingControllerValidationRegister3 =
      TextEditingController();
  TextEditingController editingControllerValidationRegister4 =
      TextEditingController();

  FocusNode focusNodeValidationRegister1 = FocusNode();
  FocusNode focusNodeValidationRegister2 = FocusNode();
  FocusNode focusNodeValidationRegister3 = FocusNode();
  FocusNode focusNodeValidationRegister4 = FocusNode();
///
  int second = 59;
  int minutes = 01;
  Timer? timer ;

  void startTimer() {
    second=59;
    minutes=01;
    const oneSec =  Duration(seconds: 1);
     timer = Timer.periodic(
      oneSec,
      (Timer timer) {
        print("min $minutes");
        print("Sec$second");
        if (second == 0 && minutes != 0) {
          minutes--;
          second = 59;
          emit(OnVerifyCodeTimerState());
        } else if (second == 0 && minutes == 0) {
          timer.cancel();
          emit(OnVerifyCodeTimerState());
        } else {
          second--;
          emit(OnVerifyCodeTimerState());
        }
      },
    );
  }

  verifyCodeRegisterTrueOrFalse() {
    emit(OnLoadingVerifyCodeState());
    verifyCodeUseCAse(
      VerifyCodeParameter(
          code: editingControllerValidationRegister1.text +
              editingControllerValidationRegister2.text +
              editingControllerValidationRegister3.text +
              editingControllerValidationRegister4.text),
    ).then((value) {
      value.fold((l) {
        print(l.message);
        emit(OnVerifyCodeErrorState(l.message));
      }, (r) {
        print(r.message);
        emit(OnVerifyCodeSuccessState());
      });
    }).catchError((error) {
      print(error);
      emit(OnCatchErrorState());
    });
  }

  //...
  TextEditingController emailEditingControllerForgetPassword =
      TextEditingController();

  final GlobalKey<FormState> emailFormKeyForgetPassword = GlobalKey();

  forgetPassword() {
    emit(OnLoadingForgetPasswordState());
    forgetPasswordOrRecentCodeUseCase(
      ForgetPasswordParameter(email: emailEditingControllerForgetPassword.text),
    ).then((value) {
      value.fold((l) {
        print(l.message.email[0]);

        emit(OnForgetPasswordErrorState(l.message.email[0]));
      }, (r) {
        print(r.message);
        print(r.data.verifyCode);
        emit(OnForgetPasswordSuccessState(
            r.data.name, r.data.email, r.data.verifyCode));
        emailEditingControllerForgetPassword.clear();
        emailEditingControllerSignIn.clear();
        passwordEditingControllerSignIn.clear();
      });
    }).catchError((error) {
      print(error);
      emit(OnCatchErrorState());
    });
  }

  //...
  GlobalKey<FormState> globalKeyValidationResetPassword1 = GlobalKey();
  GlobalKey<FormState> globalKeyValidationResetPassword2 = GlobalKey();
  GlobalKey<FormState> globalKeyValidationResetPassword3 = GlobalKey();
  GlobalKey<FormState> globalKeyValidationResetPassword4 = GlobalKey();

  TextEditingController editingControllerCodeValidationResetPassword1 =
      TextEditingController();
  TextEditingController editingControllerCodeValidationResetPassword2 =
      TextEditingController();
  TextEditingController editingControllerCodeValidationResetPassword3 =
      TextEditingController();
  TextEditingController editingControllerCodeValidationResetPassword4 =
      TextEditingController();

  FocusNode focusNodeValidationResetPassword1 = FocusNode();
  FocusNode focusNodeValidationResetPassword2 = FocusNode();
  FocusNode focusNodeValidationResetPassword3 = FocusNode();
  FocusNode focusNodeValidationResetPassword4 = FocusNode();

  verifyCodeForgetPasswordTrueOrFalse(String code) {
    emit(OnLoadingVerifyCodeState());
    print(code);
    try {
      if (code ==
          editingControllerCodeValidationResetPassword1.text +
              editingControllerCodeValidationResetPassword2.text +
              editingControllerCodeValidationResetPassword3.text +
              editingControllerCodeValidationResetPassword4.text) {
        emit(OnVerifyCodeSuccessState(code: code));
        editingControllerCodeValidationResetPassword1.clear();
        editingControllerCodeValidationResetPassword2.clear();
        editingControllerCodeValidationResetPassword3.clear();
        editingControllerCodeValidationResetPassword4.clear();
      } else {
        emit(OnVerifyCodeErrorState("verification code is not valid."));
      }
    } catch (error) {
      print(error);
      emit(OnCatchErrorState());
    }
  }

  //...

  TextEditingController passwordEditingControllerResetPassword =
      TextEditingController();
  TextEditingController confirmPasswordEditingControllerResetPassword =
      TextEditingController();

  final GlobalKey<FormState> passwordFormKeyResetPassword = GlobalKey();
  final GlobalKey<FormState> confirmPasswordFormKeyResetPassword = GlobalKey();

  resetPassword(String email, String code) {
    emit(OnLoadingResetPasswordState());
    resetPasswordUseCase(
      ResetParameter(
        email: email,
        code: code,
        password: passwordEditingControllerResetPassword.text,
        passwordConfirmation:
            confirmPasswordEditingControllerResetPassword.text,
      ),
    ).then((value) {
      value.fold((l) {
        emit(OnResetPasswordErrorState(l.message.code[0]));
      }, (r) {
        emit(OnResetPasswordSuccessState());
        passwordEditingControllerResetPassword.clear();
        confirmPasswordEditingControllerResetPassword.clear();
      });
    }).catchError((error) {
      print(error);
      emit(OnCatchErrorState());
    });
  }

  //...

  static AuthenticationCubit get(context) => BlocProvider.of(context);
}
