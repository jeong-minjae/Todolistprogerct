
import 'package:path/path.dart';
import 'package:progect13/model/eatplace.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHandler {

Future<Database> initalizeDB() async{
  String path =await getDatabasesPath();
  
  return openDatabase(
    join(path,'eatplace.db'),
    onCreate: (db, version) async{
      await db.execute(
        """
        create table eatplace
        (
          seq integer primary key autoincrement,
          image blob,
          lat real,
          long real,
          name text,
          phone text,
          estimate text,
          date date
          )
        """
      );
    },
    version: 1,
  );
}
//query
Future<List<Eatplace>> queryEatplace()async{
  final Database db =await initalizeDB();
  final List<Map<String,Object?>> queryResult= await db.rawQuery(
    "select *from eatplace"
  );
  return queryResult.map((e) => Eatplace.fromMap(e)).toList();
}

//insert
Future<int> insertEatplace(Eatplace eatplace) async{
  int result=0;
  final Database db =await initalizeDB();
  result=await db.rawInsert(
    """
    insert into eatplace
    (image,lat,long,name,phone,estimate,date)
    values
    (?,?,?,?,?,?,date('now'))
    """,
    [
      eatplace.image,
      eatplace.lat,
      eatplace.long,
      eatplace.name,
      eatplace.phone,
      eatplace.estimate
      
    ]
  );
  return result;
}
//update
Future<int> updateEatplace(Eatplace eatplace) async{
  int result=0;
  final Database db =await initalizeDB();
  result=await db.rawUpdate(
    """
    update eatplace
    set name=?,phone=?,estimate=?
    where seq=?
    """,
    [
     
      eatplace.name,
      eatplace.phone,
      eatplace.estimate,
      eatplace.seq
      
    ]
  );
  return result;
}
Future<int> updateEatplaceAll(Eatplace eatplace) async{
  int result=0;
  final Database db =await initalizeDB();
  result=await db.rawUpdate(
    """
    update eatplace
    set image=?,name=?,phone=?,estimate=?
    where seq=?
    """,
    [
     
      eatplace.image,
      eatplace.name,
      eatplace.phone,
      eatplace.estimate,
      eatplace.seq
      
    ]
  );
  return result;
}

//updateAll

Future<void> deleteEatplace(int seq)async{
      
      final Database db = await initalizeDB();
       await db.rawDelete( //여기 부분만 있으면된다
        """
        delete from eatplace
        where seq=?

        """,
      [seq]
      );
  }
  //Delete
}