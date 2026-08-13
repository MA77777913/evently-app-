import 'package:evently/models/event_type.dart';
import 'package:evently/utlis/app_color.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class HomeHeader extends StatelessWidget {
  final String name;
  final List<EventType> categories;
  final TabController tabController;



  const HomeHeader({
    super.key,
    required this.categories,
    this.name = "mohamed",
    required this.tabController,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(30),
      decoration: BoxDecoration(),
      child: SafeArea(
        child: Column(

          children: [
            Row(
              crossAxisAlignment: .start,
              children: [
                AppBarTitle(), Spacer(), LangAndWp(),

              ],
            ),
            SizedBox(height: 20,),
            TabBar(
              controller: tabController,
                isScrollable: true,
                labelColor: Colors.white,
                unselectedLabelColor: Colors.black,
                indicator: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary,
                  borderRadius: BorderRadius.circular(20),
                ),
                indicatorColor: Colors.transparent,
                 labelPadding: EdgeInsets.only(right: 10,left: 0),
                tabAlignment:TabAlignment.start,
                dividerHeight: 0,
                tabs:
                [
                  for(final category in categories)
                  _CategoryTab(category: category,)
                ]
            )
          ],
        ),
      ),
    );
  }
}

class _CategoryTab extends StatelessWidget {
  const _CategoryTab({super.key,required this.category,});
  final EventType category;


  @override
  Widget build(BuildContext context) {
    return Tab(
       height:  40,
      child:  Container(
        padding:  EdgeInsets.symmetric(horizontal:16 ,vertical: 8),
        decoration:  BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.lightPrimary)
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            FaIcon(category.icon, ),
            SizedBox(width:8 ),
             Text(category.name,style: TextStyle(
              // color: Colors.black
             ),),
          ],
        ),
      ),
    );
  }
}


class AppBarTitle extends StatelessWidget {
  String name;

  AppBarTitle({super.key, this.name = "mohamed"});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      spacing: 10,
      children: [
        Text("Welcome Back", style: TextStyle(fontSize: 14)),
        Text(name, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500)),
      ],
    );
  }
}

class LangAndWp extends StatelessWidget {
  const LangAndWp({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: .center,
      spacing: 10,
      children: [
        Icon(Icons.wb_sunny_outlined),
        Container(
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: AppColors.lightPrimary,
            borderRadius: BorderRadius.circular(7),
          ),
          child: Text("EN", style: TextStyle(color: Colors.white)),
        ),
      ],
    );
  }
}
