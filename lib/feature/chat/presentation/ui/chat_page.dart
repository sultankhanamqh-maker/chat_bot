import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/app_colors/app_colors.dart';
import '../../../../core/app_utils/app_utils.dart';
import '../../data/message_model.dart';

class ChatPage extends StatefulWidget{
  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  TextEditingController searchController = TextEditingController();
  String question = "";
  List<MessageModel> listMessage = [];
  @override

  @override
  void initState() {
    super.initState();
    listMessage.add(MessageModel(msg: "chat message sdkl;fjas;ldfjas;ldfjas;ldfjasd;lkfjas;ld",sendId:1 , sentAt:  DateTime.now().microsecondsSinceEpoch.toString()));
  }
  void didChangeDependencies() {
    super.didChangeDependencies();

    question = ModalRoute.of(context)!.settings.arguments as String;
    if(question.isNotEmpty){
      listMessage.add(MessageModel(msg: question, sendId: 0, sentAt: DateTime.now().microsecondsSinceEpoch.toString()));
    }
  }

  DateFormat df = DateFormat.Hms();

  @override
  Widget build(BuildContext context) {

   return SafeArea(
     child: Scaffold(
       backgroundColor: AppColors.primaryColor,
       body: Column(
         children: [
           ///1
             firstWidget(),
           /// messages
           Expanded(child: messageWidget(context)),
           /// last
            lastWidget()
         ],
       ),

     ),
   );
  }

 ///1
  Widget lastWidget() {
    return Stack(
      children: [
        Expanded(
          child: TextField(
            controller: searchController,
            style: TextStyle(color: Colors.white),
            maxLines: 3,
            minLines: 1,

            keyboardType: TextInputType.multiline,
            textInputAction: TextInputAction.newline,

            decoration: InputDecoration(
              filled: true,
              fillColor: AppColors.secondaryColor,
              contentPadding: EdgeInsets.only(
                top: 10,
                right: 50,
                left: 10,
                bottom: 10
              ),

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
        ),
        Positioned(
          bottom: 5,
          right: 5,
          child: IconButton(
            onPressed: () {
              question = searchController.text;
              if(searchController.text.isNotEmpty){
                listMessage.add(MessageModel(msg: question, sendId: 0, sentAt: DateTime.now().microsecondsSinceEpoch.toString()));
              }
              setState(() {});
              searchController.clear();
            },
            icon: Center(child: Icon(Icons.arrow_upward_outlined, color: Colors.grey)),
          ),
        ),
      ],
    );
  }

  /// messages
  Widget messageWidget(BuildContext context){
    return ListView.builder(
      reverse:  true,
        itemCount: listMessage.length,
        itemBuilder: (_,index){
      return listMessage[index].sendId == 0 ? userChat(listMessage[index]) : ChatBox(listMessage[index]);
    });
  }

/// last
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

  Widget userChat(MessageModel msgModel){
    return Align(
          alignment: Alignment.centerRight,
          child: Container(
            padding: EdgeInsets.all(10),
            margin: EdgeInsets.all(5),
              constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width*0.7),
            decoration: BoxDecoration(
              color: AppColors.secondaryColor,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
                bottomLeft: Radius.circular(20),
              )
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Flexible(
                  child: Text(msgModel.msg!,style: textStyle18(bgColor: Colors.white),
                  ),
                ),
                Align(
                  alignment: Alignment.bottomRight,
                  child: Padding(
                    padding: const EdgeInsets.all(2.0),
                    child: Text(df.format(DateTime.fromMicrosecondsSinceEpoch(int.parse(msgModel.sentAt!))),style: TextStyle(color: Colors.grey,fontSize: 13),
                    ),
                  ),
                ),
              ],
            )
          ),
        );
  }

  Widget ChatBox(MessageModel msgModel){
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        padding: EdgeInsets.all(10),
        margin: EdgeInsets.all(5),
        constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width*0.7),
        decoration: BoxDecoration(
            color: AppColors.mainAppColor,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
              bottomRight: Radius.circular(20),
            )
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Flexible(
              child: Text(msgModel.msg!,style: textStyle18(bgColor: Colors.white),
              ),
            ),
            Align(
              alignment: Alignment.bottomRight,
              child: Padding(
                padding: const EdgeInsets.all(2.0),
                child: Text(df.format(DateTime.fromMicrosecondsSinceEpoch(int.parse(msgModel.sentAt!))),style: TextStyle(color: Colors.grey,fontSize: 13),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}