import 'package:flutter/material.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_size.dart';
import 'package:wqty/core/utils/app_strings.dart';

class ErrorScreen extends StatelessWidget {
  const ErrorScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    KSize().init(context);

    return Scaffold(
      body: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: KSize.getProportionateScreenWidth(24.0)),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),
              errorImage(context),
              SizedBox(height: KSize.getProportionateScreenHeight(20),),
              errorText(context),
              SizedBox(height: KSize.getProportionateScreenHeight(20),),
              checkConnectionText(context),
              const Spacer(),
              button(context),
              SizedBox(height: KSize.getProportionateScreenHeight(20),),
            ],
          ),
        ),
      ),
    );
  }

  Widget  errorImage(BuildContext context){
    return Expanded(
      flex: 1,
      child: Image.asset(
        KString.errorImage,
        fit: BoxFit.fitWidth,
      ),
    );
  }

  Text errorText (BuildContext context){
    return Text(
        KString.error404,
        style: Theme.of(context).textTheme.headlineLarge!.copyWith(
          color:KColors.babyDarkColor,
            fontSize:  (KSize.screenWidth > 400 && KSize.screenHeight > 550)
                ? 26
                : KSize.screenWidth > 400
                ? KSize.getProportionateScreenHeight(26)
                : ((KSize.screenWidth + KSize.screenHeight) / 2) * .05,

      )
    );
  }

  Text checkConnectionText (BuildContext context){
    return Text(
        KString.checkYourInternet,
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.headlineMedium!.copyWith(
            color:KColors.checkConnectionColor,
            fontSize: (KSize.screenWidth > 400 && KSize.screenHeight > 550)
                  ? 16
                  : KSize.screenWidth > 400
                      ? KSize.getProportionateScreenHeight(16)
                      : ((KSize.screenWidth + KSize.screenHeight) / 2) * .02,
            )
    );
  }

  SizedBox button(BuildContext context) {
    return SizedBox(
      height:(KSize.screenWidth > 400 && KSize.screenHeight > 550)
           ? 50 : KSize.getProportionateScreenHeight(55),
      width: KSize.screenWidth > 400
          ? KSize.getProportionateScreenWidth(200)
          : double.infinity,
      child: ElevatedButton(
        onPressed: () {
          Navigator.pop(context);
        },
        style: ButtonStyle(
          textStyle: MaterialStateProperty.all(
            TextStyle(
              fontSize:
              (KSize.screenWidth > 400 && KSize.screenHeight > 550)
                  ? 16
                  : ((KSize.screenWidth + KSize.screenHeight) / 2) * .02,
              ),
            ),
          ),
        ///
        child:  const Text(
          KString.backToHome,
        ),
      ),
    );
  }
}
