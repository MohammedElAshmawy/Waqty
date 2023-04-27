import 'package:flutter/material.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_constant.dart';
import 'package:wqty/core/utils/app_strings.dart';

class errorScreen extends StatelessWidget {
  const errorScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            KConstant.expandedSizedBox(10),
            errorImage(BuildContext),
            KConstant.expandedSizedBox(0,height: 15),
            errorText(context),
            KConstant.expandedSizedBox(0,height: 15),
            checkConnectionText(context),
            KConstant.expandedSizedBox(10),
            button(context),
            KConstant.expandedSizedBox(1),
          ],
        ),
      ),
    );
  }

  Image  errorImage(BuildContext){
    return Image.asset(KString.errorImage);
  }

  Text errorText (BuildContext context){
    return Text(
        KString.error404,
        style: Theme.of(context).textTheme.subtitle1!.copyWith(
        fontSize: 26,
        fontWeight: FontWeight.w600,
        color:KColors.forgetPasswordColor
      )
    );
  }

  Text checkConnectionText (BuildContext context){
    return Text(
        KString.checkYourInternet,
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.subtitle1!.copyWith(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color:KColors.checkConnectionColor
      )
    );
  }

  Container button (BuildContext context){
    return Container(
      width: 335,
      height: 54,
      child: ElevatedButton(
          onPressed: (){
            // KConstant.navigateToNextScreen(context, BottomNavigationScreen());
          },
          child: Text(KString.backToHome,
          style: Theme.of(context).textTheme.subtitle1!.copyWith(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: KColors.blackColorWithNotOpacity
           ),
          )
      ),
    );
  }
}
