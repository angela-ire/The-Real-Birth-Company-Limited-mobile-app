import 'package:flutter/material.dart';
import 'package:real_birth_app/controllers/realBirthTeacherController.dart';

class Teacherlistview extends StatefulWidget{
  Teacherlistview({super.key});

  @override
  State<Teacherlistview> createState() => _Teacherlistview();
}
class _Teacherlistview extends State<Teacherlistview>{
  final controller = realBirthTeacherController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: FutureBuilder(future: controller.getTeachers(), builder: (context, snapshot){
        if (snapshot.hasData){
          Map<String, String> teachers = snapshot.data!.teachers;
          return Center(
          child:SingleChildScrollView(child: 
          Column( 
            mainAxisSize: MainAxisSize.max,
            children: [
               ListView.builder(
                  shrinkWrap: true,
                  physics: ScrollPhysics(),
                  scrollDirection: Axis.vertical,
                  itemCount: teachers.length,
                  itemBuilder:  (context, index){
                    List<String> key = teachers.keys.toList()..sort();
                    return ListTile(title: Text(key[index]),subtitle: Text(teachers[key[index]]!), onTap: () {controller.launchURL(teachers[key[index]]!);},);
                  },
                )
            ],
          ),) 
        );
        }
        else{
          return Text("");
        }
      }) 
    );
  }
  
}