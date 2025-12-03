import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:progect13/model/eatplace.dart';
import 'package:progect13/vm/datebase_handler.dart';

class InsertPlace extends StatefulWidget {
  const InsertPlace({super.key});

  @override
  State<InsertPlace> createState() => _InsertPlaceState();
}

class _InsertPlaceState extends State<InsertPlace> {
  late Position currentPosition;
  late DatabaseHandler handler;
  late double latData;
  late double longData;
  late TextEditingController latcontroller;
  late TextEditingController longcontroller;
  late TextEditingController namecontroller;
  late TextEditingController phonecontroller;
  late TextEditingController estimatecontroller;
  XFile? imageFile;

  final ImagePicker picker =ImagePicker();

  @override
  void initState() {
    super.initState();
    handler=DatabaseHandler();
    latData=0;
    longData=0;
    latcontroller=TextEditingController();
    longcontroller=TextEditingController();
    namecontroller=TextEditingController();
    phonecontroller=TextEditingController();
    estimatecontroller=TextEditingController();
     checklotationpermision();
  }
  checklotationpermision()async{
    LocationPermission permission =await Geolocator.checkPermission();//화면 띄우기
    
    if(permission ==LocationPermission.denied){
      permission= await Geolocator.requestPermission();//한번 더물어보기 
    }

    if(permission ==LocationPermission.deniedForever){
      return;
    }

    if(permission == LocationPermission.whileInUse||
    permission ==LocationPermission.always){
      getcurrentLocation();
    }
    
  }

  getcurrentLocation()async{
    Position position = await Geolocator.getCurrentPosition();
    currentPosition = position;
   latData=currentPosition.latitude;
    longData=currentPosition.longitude;
    latcontroller.text=latData.toString();
    longcontroller.text=longData.toString();
   
    setState(() {});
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
              Container(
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
                  labelText: "이름",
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
                  labelText: "전화",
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
                  labelText: "평가",
                ),
               ),
             ),
             ElevatedButton(
              onPressed: () {
                if(namecontroller.text.trim().isEmpty&&
                phonecontroller.text.trim().isEmpty&&
                estimatecontroller.text.trim().isEmpty){
                  errorSnackbar();
                }else{
                  insertAction();
                }
              }, 
              child: Text("추가"))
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
      imageFile = XFile(pickedFile.path); //IOS에도 돌아가고 안드로이드에서도 돌아감
      setState(() {});
    }
  }

 Future insertAction() async{
    File imageFile1=File(imageFile!.path);
    Uint8List getImage = await imageFile1.readAsBytes();
    

    var eatplaceInsert = Eatplace(
      image: getImage,
      lat:latData,
      long: longData,
      name: namecontroller.text,
      phone: phonecontroller.text,
      estimate: estimatecontroller.text
    );
    int check = await handler.insertEatplace(eatplaceInsert);
    if(check==0){
      //error
    }else{
      _showDialog();
    }
  }

   _showDialog() {
    Get.defaultDialog(
      title: '입력결과',
      middleText: '입력이 완료되었습니다',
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

  errorSnackbar(){
    Get.snackbar(
      "경고",
      "빈칸을 입력해주세여",
      backgroundColor: Colors.red);
  }
}//class