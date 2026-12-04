import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:real_birth_app/controllers/homePageController.dart';
import 'package:real_birth_app/views/QRView.dart';
import 'package:real_birth_app/views/articleListView.dart';
import 'package:real_birth_app/views/bagChecklistView.dart';
import 'package:real_birth_app/views/birthPlannerView.dart';
import 'package:real_birth_app/views/calendarView.dart';
import 'package:real_birth_app/views/contractionTrackerView.dart';
import 'package:real_birth_app/views/journalPdfView.dart';
import 'package:real_birth_app/views/pdfCreatorView.dart';
import 'package:real_birth_app/views/pdfListView.dart';
import 'package:real_birth_app/views/quizView.dart';
import 'package:real_birth_app/views/teacherListView.dart';
import 'package:url_launcher/url_launcher.dart';

class Homepageview extends StatelessWidget{

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: Navigation());
  }
}

class Navigation extends StatefulWidget{
  const Navigation ({super.key});
  @override
  State<Navigation> createState() => _Navigation();
}

class _Navigation extends State<Navigation>{
  int currentPageIndex = 0;
  final control = Homepagecontroller();
  late Future FUTURE;

  
  
  @override
  void initState() {
    super.initState();
    FUTURE = control.getWeeks();
  }

  @override
  Widget build(BuildContext context){
    final ThemeData theme = Theme.of(context);
    return Scaffold(
      backgroundColor: Colors.blue[600],
      
      appBar: AppBar(leading: Text("Week", style: TextStyle(fontSize: 20, ),textAlign: TextAlign.center), title: Text("Real Birth App"),leadingWidth: 250, backgroundColor: Colors.blue[600],),
      bottomNavigationBar: NavigationBar(onDestinationSelected: (int index){
        setState(() {
          currentPageIndex = index;
        });
      }, backgroundColor: Colors.white,
        selectedIndex: currentPageIndex,
        destinations: const<Widget>[
        NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
        NavigationDestination(icon: Icon(Icons.link), label: 'Workshop'),
        NavigationDestination(icon: Icon(Icons.person_pin), label: 'Profile'),
        NavigationDestination(icon: Icon(Icons.construction), label: 'Tools'),
        NavigationDestination(icon: Icon(Icons.book), label: 'Resources')
        ],
      ),
      body: <Widget>[

        //HOME
        Card( color: Colors.blue[600],
        elevation: 0.0,
          child: Center(
            child: Column(
              children: [
                const SizedBox(height: 30,),

                Container(
                  decoration: 
                  BoxDecoration(color: Colors.white,borderRadius: BorderRadius.all(Radius.circular(12.0),)),
                  
                  constraints: 
                  BoxConstraints.expand(height: Theme.of(context).textTheme.headlineMedium!.fontSize! * 1.1 + 50.0, width: 400),

                  padding: const EdgeInsets.all(8.0),
                  alignment: Alignment.center,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Next Appointment", textAlign: TextAlign.left,),
                      Text("XX", textAlign: TextAlign.right,)
                    ],
                  ),
                ),

                const SizedBox(height: 30,),

                Container(
                  decoration: 
                  BoxDecoration(color: Colors.white,borderRadius: BorderRadius.all(Radius.circular(12.0),)),
                  
                  constraints: 
                  BoxConstraints.expand(height: Theme.of(context).textTheme.headlineMedium!.fontSize! * 1.1 + 150.0, width: 400),

                  padding: const EdgeInsets.all(8.0),
                  alignment: Alignment.center,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Next Appointment", textAlign: TextAlign.left,),
                      Text("XX", textAlign: TextAlign.right,)
                    ],
                  ),
                ),
                
                const SizedBox(height: 30,),

                Container(
                  decoration: 
                  BoxDecoration(color: Colors.white,borderRadius: BorderRadius.all(Radius.circular(12.0),)),
                  
                  constraints: 
                  BoxConstraints.expand(height: Theme.of(context).textTheme.headlineMedium!.fontSize! * 1.1 + 150.0, width: 400),

                  padding: const EdgeInsets.all(8.0),
                  alignment: Alignment.center,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Next Appointment", textAlign: TextAlign.left,),
                      Text("XX", textAlign: TextAlign.right,)
                    ],
                  ),
                ),

                const SizedBox(height: 30,),
                
                Container(
                  decoration: 
                  BoxDecoration(color: Colors.white,borderRadius: BorderRadius.all(Radius.circular(12.0),)),
                  
                  constraints: 
                  BoxConstraints.expand(height: Theme.of(context).textTheme.headlineMedium!.fontSize! * 1.1 + 150.0, width: 400),

                  padding: const EdgeInsets.all(8.0),
                  alignment: Alignment.center,
                  
                  child: Stack(fit: StackFit.expand,
                    children: [
                      Image.network('https://realbirthcompany.com/wp-content/uploads/2025/09/200-500mls-480x402.png', fit: BoxFit.fill), 
                      Container(alignment: 
                      Alignment.topLeft, 
                      color: Colors.white,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            Flexible(child: Text("The title", textAlign: TextAlign.left,))
                          ],
                        ),
                      ),],
                  )
                  )
                
              ]
            )
            /*FutureBuilder(future: FUTURE, builder: (context, snapshot){
              if(snapshot.hasData){
                return Text("${(40 - snapshot.data!).toString()} weeks along");
              }
              else{return Text("");}
            }),*/
          )
        ),

        //Workshop
        Card(color: Color.fromARGB(255, 251, 234, 247),
          child: Center(
            child: Column(
              children: [
                ElevatedButton(onPressed:() => _launchURL() , child: Text("Link To Workshop")),
                ElevatedButton(onPressed:() => QR(), child: Text("QR Scanner"))
              ],
            )
          ),
        ),

        //Profile
        Card(color: Color.fromARGB(255, 251, 234, 247),
        ),

        //Tools
        Card(color: Color.fromARGB(255, 251, 234, 247),
        child: Center(
            child: Column(
              children: [
              FutureBuilder(future: FUTURE, builder: (context, snapshot){
                if(snapshot.hasData){
                  return Text("${(40 - snapshot.data!).toString()} weeks along");
                }
                else{return Text("");}
              }),
              Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
              Flexible(child: ElevatedButton(onPressed: () => contractionTracker(), child: Text("Pregnancy Tools"))),
              Flexible(child: ElevatedButton(onPressed: () => {Get.to(Calendarview())}, child: Text("Birth Tools"))),
              ]),
              Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children:[
                Flexible(child: ElevatedButton(onPressed: () => {Get.to(Pdfcreatorview())}, child: Text("Postnatal Tools"))),
                Flexible(child: ElevatedButton(onPressed: () => {Get.to(Journalpdfview())}, child: Text("Family Tools"))),
              ]
              )
            ]
            )
          ),
                  ),
        
        //Resources
        Card(color: Color.fromARGB(255, 251, 234, 247),
          child: Center(
            child: Column(mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
              Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
              Flexible(child: ElevatedButton(onPressed: () => iFramePage(), child: Text("Press"))),
              Flexible(child: ElevatedButton(onPressed: () => pdfPage(), child: Text("PDF"))),
              ]),
              Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children:[
                Flexible(child: ElevatedButton(onPressed: () => birthPlanner(), child: Text("Birth Planner"))),
                Flexible(child: ElevatedButton(onPressed: () => bagChecklist(), child: Text("Checklist"))),
                
                Flexible(child: ElevatedButton(onPressed: () => Get.to(Quizview(quizNum: 1, docName: "when-is-the-cord-clamped")), child: Text("Checklist"))),
                Flexible(child: ElevatedButton(onPressed: () => Get.to(Teacherlistview()), child: Text("BUTTON"))),
              ]
              )
            ]
            )
          ),
        )
      ][currentPageIndex],
    );
  }

  void contractionTracker(){
    Get.to(Contractiontrackerview());
  }

  void bagChecklist(){
    Get.to(Bagchecklistview());
  }

  void iFramePage(){
    Get.to(Articlelistview());
  }

  void pdfPage(){
    Get.to(Pdflistview());
  }

  void birthPlanner(){
    Get.to(Birthplannerview());
  }

  Future<void> _launchURL() async {
    control.urlTrack();
   final Uri _url = Uri.parse('https://therealbirthworkshop.online/public/');
   if (!await launchUrl(_url)) {
        throw Exception('Could not launch $_url');
    }
  }
  void QR(){
    Get.to(MobileScannerSimple());
  }

}