import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/features/authentication/domain/entities/Register/data_register.dart';
import 'package:wqty/features/authentication/domain/entities/forget_password/forget_password_or_recent_code_response.dart';
import 'package:wqty/features/authentication/domain/entities/person_data.dart';
import 'package:wqty/features/authentication/domain/use_cases/login_use_case.dart';
import 'package:wqty/features/authentication/domain/use_cases/forget_password_or_recent_code_use_case.dart';
import 'package:wqty/features/authentication/domain/use_cases/gender_use_case.dart';
import 'package:wqty/features/authentication/domain/use_cases/register_use_case.dart';
import 'package:wqty/features/authentication/domain/use_cases/reser_password_use_case.dart';
import 'package:wqty/features/authentication/domain/use_cases/verify_code_use_case.dart';
import 'package:wqty/features/authentication/presentation/screens/boarding_screen.dart';
import 'package:wqty/core/services/cache_helper.dart';
import 'package:wqty/core/utils/app_constant.dart';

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


  void onPageChanged(int i) {
    emit(OnPageChangedLoadingState());
    currentPage = i;
    emit(OnPageChangedState(currentPage));
  }

  getPercentPage() {
    emit(OnPageChangedLoadingState());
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
        duration: const Duration(milliseconds: 400), curve: Curves.ease);
  }

  void nextPageViewOrNavigateToBoardingScreen(context) {
    if (currentPage != 2) {
      nextPageView(context);
    } else if (currentPage == 2) {
      CacheHelper.setDataInShared(key: AppStrings.saveIsOnBoardingToShared, value: false);
      KConstant.navigateReplacementToNextScreen(
          context, const BoardingScreen());
    }
  }



  List<bool> obscureText = [true, true, true, true];

  changeObscureText(
      {bool signIn = false,
      bool register = false,
      bool resetPassword = false,
      bool confirmResetPassword = false}) {
    emit(OnObscureTextChangedLoadingState());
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

  TextEditingController emailEditingControllerSignIn = TextEditingController();
  TextEditingController passwordEditingControllerSignIn = TextEditingController();
  final GlobalKey<FormState> emailFormKeySignIn = GlobalKey();
  final GlobalKey<FormState> passwordFormKeySignIn = GlobalKey();

  loginWithEmailAndPassword(context) {
    emit(OnLoadingLoginState());
    loginWithEmailAndPasswordUseCase(
      LoginParameter(
        email: emailEditingControllerSignIn.text.trim(),
        password: passwordEditingControllerSignIn.text.trim(),
      ),
    ).then((value) {
      value.fold((l) {
        emit(OnLoginErrorState(l.message));
      }, (r) {
        emit(OnLoginSuccessState(r.data));
      });
    }).catchError((error) {
      emit(OnLoginCatchErrorState());
    });
  }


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
        emit(OnRegisterErrorState(l.message));
      }, (r) {
        print(r.verifyCode);
        emit(OnRegisterSuccessState(r));
      });
    }).catchError((onError) {
      emit(OnRegisterCatchErrorState());
    });
  }

  String? gender;

  setGenderZeroOrOne(String genderZeroOrOne) {
    emit(OnSetGenderZeroOrOneLoadingState());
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
      emit(OnGenderCatchErrorState());
    });
  }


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

  int second = 59;
  int minutes = 01;
  Timer? timer;

  void startTimer() {
    emit(OnVerifyCodeTimerLoadingState());
    second = 59;
    minutes = 01;
    const oneSec = Duration(seconds: 1);
    timer = Timer.periodic(
      oneSec,
      (Timer timer) {
        emit(OnVerifyCodeTimerLoadingState());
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
        emit(OnVerifyCodeErrorState(l.message));
      }, (r) {
        emit(const OnVerifyCodeSuccessState());
        // clearTextController();
      });
    }).catchError((error) {
      emit(OnVerifyCodeCatchErrorState());
    });
    // clearTextController();
  }


  TextEditingController emailEditingControllerForgetPassword =
      TextEditingController();

  final GlobalKey<FormState> emailFormKeyForgetPassword = GlobalKey();
int? verifyCodeOrResetCode;
  forgetPassword() {
    emit(OnLoadingForgetPasswordState());
    forgetPasswordOrRecentCodeUseCase(
      ForgetPasswordParameter(email: emailEditingControllerForgetPassword.text),
    ).then((value) {
      value.fold((l) {
        emit(OnForgetPasswordErrorState(l.message));
      }, (r) {
        verifyCodeOrResetCode=r.data.verifyCode;
        print(r.data.verifyCode);
        emit(OnForgetPasswordSuccessState(r.data));
      });
    }).catchError((error) {
      emit(OnForgetPasswordCatchErrorState());
    });
  }

  resendPassword() {
    emit(OnLoadingResendPasswordState());
    forgetPasswordOrRecentCodeUseCase(
      ForgetPasswordParameter(
          email: emailEditingControllerForgetPassword.text,
      ),
    ).then((value) {
      value.fold((l) {
        emit(OnResendPasswordErrorState(l.message));
      }, (r) {
        verifyCodeOrResetCode=r.data.verifyCode;
        print(r.data.verifyCode);

        emit(OnResendPasswordSuccessState(r.data));
      });
    }).catchError((error) {
      emit(OnResentPasswordCatchErrorState());
    });
  }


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

  verifyCodeForgetPasswordTrueOrFalse() {
    emit(OnLoadingVerifyCodeState());
    try {
      if (verifyCodeOrResetCode.toString() ==
          editingControllerCodeValidationResetPassword1.text +
              editingControllerCodeValidationResetPassword2.text +
              editingControllerCodeValidationResetPassword3.text +
              editingControllerCodeValidationResetPassword4.text) {
        emit(OnVerifyCodeSuccessState(code: verifyCodeOrResetCode!.toString()));
      } else {
        emit(const OnVerifyCodeErrorState(AppStrings.verificationCodeIsNotValidText));
      }
    } catch (error) {
      emit(OnVerifyCodeCatchErrorState());
    }
  }


  TextEditingController passwordEditingControllerResetPassword =
      TextEditingController();
  TextEditingController confirmPasswordEditingControllerResetPassword =
      TextEditingController();

  final GlobalKey<FormState> passwordFormKeyResetPassword = GlobalKey();
  final GlobalKey<FormState> confirmPasswordFormKeyResetPassword = GlobalKey();

  resetPassword(String email) {
    emit(OnLoadingResetPasswordState());
    resetPasswordUseCase(
      ResetParameter(
        email: email,
        code: verifyCodeOrResetCode!.toString(),
        password: passwordEditingControllerResetPassword.text,
        passwordConfirmation:
            confirmPasswordEditingControllerResetPassword.text,
      ),
    ).then((value) {
      value.fold((l) {
        emit(OnResetPasswordErrorState(l.message));
      }, (r) {
        emit(OnResetPasswordSuccessState());
        // clearTextController();
      });
    }).catchError((error) {
      emit(OnResetPasswordCatchErrorState());
    });
  }

  clearTextController(){
    firstNameEditingControllerRegister.clear();
    lastNameEditingControllerRegister.clear();
    emailEditingControllerRegister.clear();
    passwordEditingControllerRegister.clear();
    phoneEditingControllerRegister.clear();
    gender=null;
    editingControllerValidationRegister1.clear();
    editingControllerValidationRegister2.clear();
    editingControllerValidationRegister3.clear();
    editingControllerValidationRegister4.clear();
    emailEditingControllerSignIn.clear();
    passwordEditingControllerSignIn.clear();
    emailEditingControllerForgetPassword.clear();

    editingControllerCodeValidationResetPassword1.clear();
    editingControllerCodeValidationResetPassword2.clear();
    editingControllerCodeValidationResetPassword3.clear();
    editingControllerCodeValidationResetPassword4.clear();

    passwordEditingControllerResetPassword.clear();
    confirmPasswordEditingControllerResetPassword.clear();
  }


  static AuthenticationCubit get(context) => BlocProvider.of(context);
}
///clear