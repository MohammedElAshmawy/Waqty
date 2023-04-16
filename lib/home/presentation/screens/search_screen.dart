import 'package:flutter/material.dart';
import 'package:wqty/core/theme/app_colors/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/home/presentation/widgets/search.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon:const Icon(
            Icons.arrow_back_ios_new_rounded,
            size: 24,
            color: Colors.black,
          ),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        title: Text(
          KString.homeSearch,
          style: Theme.of(context).textTheme.subtitle1!.copyWith(
            fontSize: 15,
            color: KColors.blackColorWithNotOpacity,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          children: [
           const SizedBox(height: 20,),
            Search(
              textController: TextEditingController(),
              globalKey: GlobalKey<FormState>(),
              isSearch: true,
            ),


          ],
        ),
      ),
    );
  }
}
