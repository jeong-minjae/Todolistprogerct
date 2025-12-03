import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:get/get.dart';
import 'package:progect13/view/insert_place.dart';
import 'package:progect13/view/location_place.dart';
import 'package:progect13/view/update_place.dart';
import 'package:progect13/vm/datebase_handler.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  late DatabaseHandler handler;

  @override
  void initState() {
    super.initState();
    handler=DatabaseHandler();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.primary,
      appBar: AppBar(
        title: Text("내가 경험한 맛집 리스트"),
        backgroundColor: Theme.of(context).colorScheme.onPrimaryContainer,
        foregroundColor: Theme.of(context).colorScheme.primaryContainer,
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () => Get.to(InsertPlace()
            
            )!.then((value) => reloadData()), 
            icon: Icon(Icons.add_outlined))
        ],
      ),

      body: FutureBuilder(
        future: handler.queryEatplace(),
       builder: (context, snapshot) {
         return snapshot.hasData&&snapshot.data!.isNotEmpty
         ?ListView.builder(
          itemCount: snapshot.data!.length,
          itemBuilder: (context, index) {
            return Slidable(
              
              startActionPane: ActionPane(
                
                motion: BehindMotion(), 
                children: [
                  SlidableAction(
                    label: "Edit",
                    icon: Icons.edit,
                    backgroundColor: Colors.green,
                    onPressed: (context) => Get.to(UpdatePlace(),
                  arguments: [
                    snapshot.data![index].seq,
                    snapshot.data![index].image,
                    snapshot.data![index].name,
                    snapshot.data![index].phone,
                    snapshot.data![index].estimate,
                    snapshot.data![index].lat,
                    snapshot.data![index].long,
                    
                  ]
                  )!.then((value) => reloadData()),
                  
                  ),
                  
                ]),
                endActionPane: ActionPane(
                  motion: BehindMotion(),
                 children: [
                  SlidableAction(
                    icon: Icons.delete,
                    label: "Delete",
                    backgroundColor: Colors.red,
                    onPressed:(context) async{
                      await handler.deleteEatplace(snapshot.data![index].seq!);
                      setState(() {  });
                  },)
                 ]
                 ),
              child: GestureDetector(
                onTap: () => Get.to(LocationPlace(),
                arguments: [
                  snapshot.data![index].lat,
                  snapshot.data![index].long,
                  snapshot.data![index].name,
                ]),
                child: Card(
                  color: Theme.of(context).colorScheme.primaryContainer,
                  child: Row(
                    children: [
                      Image.memory(snapshot.data![index].image,
                      width: 100,),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                
                          Text("이름:  ${snapshot.data![index].name}"),
                          Text("전화번호: ${snapshot.data![index].phone}"),
                        ],
                      )
                    ],
                  ),
                ),
              ),
            );
          },
          )
         :Center(
          child: CircularProgressIndicator(),
         );
       },
       ),
    );
  }
  reloadData(){
    handler.queryEatplace();
    setState(() {});
}
}