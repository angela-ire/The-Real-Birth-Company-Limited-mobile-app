class Realbirthteachermodel{
  String name;
  String postcode;
  String qualification;
  
  Realbirthteachermodel({required this.name, required this.postcode, required this.qualification});

  static Realbirthteachermodel fromJson(Map<String, dynamic>? json) => 
  Realbirthteachermodel(name: json?["name"], postcode: json?["postcode"], qualification: json?["qualification"]);

}