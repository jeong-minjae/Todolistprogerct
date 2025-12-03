import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import 'package:progect13/model/eatplace.dart';
import 'package:progect13/vm/datebase_handler.dart';

class UpdatePlace extends StatefulWidget {
  const UpdatePlace({super.key});

  @override
  State<UpdatePlace> createState() => _UpdatePlaceState();
}

class _UpdatePlaceState extends State<UpdatePlace> {
  late Position currentPosition;
  late DatabaseHandler handler;
  late TextEditingController latcontroller;
  late TextEditingController longcontroller;
  late TextEditingController namecontroller;
  late TextEditingController phonecontroller;
  late TextEditingController estimatecontroller;
  XFile? imageFile;

  var value =Get.arguments ?? "__";
    
  final ImagePicker picker =ImagePicker();
    late int firstDisp;

  @override
  void initState() {
    super.initState();
    handler=DatabaseHandler();
    latcontroller=TextEditingController();
    longcontroller=TextEditingController();
    namecontroller=TextEditingController();
    phonecontroller=TextEditingController();
    estimatecontroller=TextEditingController();
    
  latcontroller.text=value[5].toString();
  longcontroller.text=value[6].toString();
  namecontroller.text=value[2];
  phonecontroller.text=value[3];
  estimatecontroller.text=value[4];
  firstDisp=0;
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      appBar: AppBar(
        title: Text("맛집추가"),
        backgroundColor: Theme.of(context).colorScheme.onPrimaryContainer,
        foregroundColor: Theme.of(context).colorScheme.primaryContainer,
      ),
      body: Center(
        child: Column(
          children: [
            ElevatedButton(
              onPressed:() => getImageFromGallery(ImageSource.gallery),
              child: Text("이미지 가져오기")),
              firstDisp==0
              ? Container(
                width: MediaQuery.of(context).size.width,
                height: 200,
                color: Colors.grey,
                child: Center(
                  child: Image.memory(value[1]),

                ),
              )
              : Container(
                width: MediaQuery.of(context).size.width,
                height: 200,
                color: Colors.grey,
                child: Center(
                    child: imageFile == null
                      ? Text("iamge is not selected!")
                      : Image.file(File(imageFile!.path)),

                ),
              ),

             Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
               children: [
                 SizedBox(
                  width: 100,
                   child: TextField(
                    controller: latcontroller,
                    readOnly: true,
                    decoration: InputDecoration(
                      labelText: "위도",
                    ),
                   ),
                 ),
                 SizedBox(
                  width: 100,
                  
                   child: TextField(
                    readOnly: true,
                    controller: longcontroller,
                    decoration: InputDecoration(
                      labelText: "경도",
                    ),
                   ),
                 ),
               ],
             ),
             Padding(
               padding: const EdgeInsets.all(8.0),
               child: TextField(
                controller: namecontroller,
                decoration: InputDecoration(
                   border: OutlineInputBorder(
                    borderSide: BorderSide(),
                  ),
                  labelText: "이름 수정",
                ),
               ),
             ),
             Padding(
               padding: const EdgeInsets.all(8.0),
               child: TextField(
                controller: phonecontroller,
                decoration: InputDecoration(
                   border: OutlineInputBorder(
                    borderSide: BorderSide(),
                  ),
                  labelText: "전화 수정",
                ),
               ),
             ),
             Padding(
               padding: const EdgeInsets.all(8.0),
               child: TextField(
                controller: estimatecontroller,
                decoration: InputDecoration(
                   border: OutlineInputBorder(
                    borderSide: BorderSide(),
                  ),
                  labelText: "평가 수정",
                ),
               ),
             ),
             ElevatedButton(
              onPressed: () {
                if(firstDisp==0){
                 updateAction();
                }else{
                  updateActionAll();
                }
              }, 
              child: Text("수정"))
          ],
        ),
      ),
    );
  }//build
Future getImageFromGallery(ImageSource imageSource) async {
    final XFile? pickedFile = await picker.pickImage(
      source: imageSource,
    ); //파일경로
    if (pickedFile == null) {
      return; //취소하면 빠져나감
    } else {
      imageFile = XFile(pickedFile.path); 
      firstDisp+=1;//IOS에도 돌아가고 안드로이드에서도 돌아감
      setState(() {});
    }
  }

  Future updateAction() async{
    
    

    var eatplaceUpdatet = Eatplace(
      seq: value[0],
      image: value[1],
      lat:value[5],
      long: value[6],
      name: namecontroller.text,
      phone: phonecontroller.text,
      estimate: estimatecontroller.text
    );
    int check = await handler.updateEatplace(eatplaceUpdatet);
    if(check==0){
      //error
    }else{
      _showDialog();
      
    }
  }

  Future updateActionAll() async{
    File imageFile1=File(imageFile!.path);
    Uint8List getImage = await imageFile1.readAsBytes();
    

    var eatplaceUpdate = Eatplace(
      seq: value[0],
      image: getImage,
      lat:value[5],
      long: value[6],
      name: namecontroller.text,
      phone: phonecontroller.text,
      estimate: estimatecontroller.text
    );
    int check = await handler.updateEatplaceAll(eatplaceUpdate);
    if(check==0){
      //error
    }else{
      _showDialog();
    }
  }

   _showDialog() {
    Get.defaultDialog(
      title: '수정결과',
      middleText: '수정이 완료되었습니다',
      barrierDismissible: false,
      actions: [
        TextButton(
          onPressed: () {
            Get.back();
            Get.back();
          },
          child: Text("OK"),
        ),
      ],
    );
   }
}