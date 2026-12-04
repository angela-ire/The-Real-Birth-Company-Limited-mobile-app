import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:real_birth_app/models/realBirthTeacherListModel.dart';
import 'package:url_launcher/url_launcher.dart';

class realBirthTeacherController {
  final db = FirebaseFirestore.instance;

  Future<Realbirthteacherlistmodel> getTeachers() async{
    return db.collection("resources").doc("realBirthTeachers").get()
    .then((value) {
      return Realbirthteacherlistmodel.fromJson(value.data());
    });
  }

  Future<void> launchURL(String address) async {
   final Uri url = Uri.parse('https://www.google.com/maps/place/$address');
   if (!await launchUrl(url)) {
        throw Exception('Could not launch $url');
    }
  }
}