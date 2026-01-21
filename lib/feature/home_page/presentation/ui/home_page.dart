import 'dart:math';

import 'package:chat_bot/core/app_colors/app_colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../core/app_routes/app_routes.dart';
import '../../../../core/app_utils/app_utils.dart';

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String question = "";
  List<Map<String, dynamic>> listBtn = [
    {
      "name": "Most Popular",
      "data": [
        {"ques": "What is Ai", "icon": Icons.home},
        {"ques": "Tell me a Joke", "icon": Icons.emoji_emotions_outlined},
        {"ques": "Explain the concept machine learning", "icon": Icons.location_on},
        {"ques": "How does climate changes", "icon": Icons.cloudy_snowing},
      ],
    },
    {
      "name": "Trending",
      "data": [
        {"ques": "What is Ai", "icon": Icons.home},
      ],
    },
    {
      "name": "Tik Tok",
      "data": [
        {"ques": "What is Ai", "icon": Icons.home},
        {"ques": "Tell me a Joke", "icon": Icons.cloudy_snowing},
      ],
    },
  ];

  int selectedIndex = 0;
  TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.primaryColor,
        body: Column(
          children: [
            /// 1
            firstWidget(),
            SizedBox(height: 11),

            /// 2
            secondWidget(),
            SizedBox(height: 11),

            /// 3
            thirdWidget(context),
            SizedBox(height: 11),

            /// 4
            forthWidget(),
          ],
        ),
      ),
    );
  }

  /// 1
  Widget firstWidget() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(child: Text("Chat Bot", style: textStyle20())),
        Container(
          width: 50,
          height: 50,
          child: Icon(Icons.person),
          decoration: BoxDecoration(color: Colors.grey, shape: BoxShape.circle),
        ),
      ],
    );
  }

  /// 2
   Widget secondWidget() {
    return Stack(
      children: [
        TextField(
          controller: searchController,
          style: TextStyle(color: Colors.white),
          maxLines: 4,
          minLines: 4,
          decoration: InputDecoration(
            filled: true,
            fillColor: AppColors.secondaryColor,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide.none,
            ),
            hintText: "Search here ...",
            hintStyle: TextStyle(color: Colors.grey),
          ),
        ),
        Positioned(
          bottom: 10,
          right: 10,
          child: IconButton(
            onPressed: () {
              question = searchController.text;
              if(question.isNotEmpty){
                Navigator.pushNamed(context, AppRoutes.chatPage,arguments: question);
              }
              searchController.clear();
            },
            icon: Icon(Icons.send, color: Colors.grey),
          ),
        ),
      ],
    );
  }

  /// 3
  Widget thirdWidget(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: List.generate(listBtn.length, (index) {
        return InkWell(
          onTap: () {
            selectedIndex = index;
            setState(() {});
          },
          child: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              color: selectedIndex == index
                  ? AppColors.mainAppColor
                  : AppColors.primaryColor,
            ),
            child: Text(
              listBtn[index]["name"],
              style: textStyle18(
                bgColor: selectedIndex == index ? Colors.white : Colors.grey,
              ),
            ),
          ),
        );
      }),
    );
  }

  /// 4
  Widget forthWidget() {
    return Expanded(
      child: GridView.builder(
        itemCount: listBtn[selectedIndex]["data"].length,
        gridDelegate: (SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 1/1,
          crossAxisSpacing: 5,
          mainAxisSpacing: 5,
        )),
        itemBuilder: (context, index) {
          var data = listBtn[selectedIndex]["data"][index];
          return InkWell(
            onTap: (){
              question = data["ques"];
              Navigator.pushNamed(context, AppRoutes.chatPage,arguments: question);
            },
            child: Card(
              color: AppColors.secondaryColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Container(
                          width: 50,
                          height: 50,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.primaries[Random().nextInt(Colors.primaries.length)]
                          ),
                          child: Icon(data["icon"])),
                    ),
                        Expanded(child: Text(data["ques"],style: textStyle18(bgColor: Colors.grey),)),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
