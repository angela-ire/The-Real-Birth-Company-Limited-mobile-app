class Realbirthteacherlistmodel {
    Map<String, String> teachers;
    Map<String, String> postcodes;

    Realbirthteacherlistmodel({required this.teachers, required this.postcodes});

    static Realbirthteacherlistmodel fromJson(Map<String, dynamic>? json) => 
    Realbirthteacherlistmodel(teachers: Map<String, String>.from(json?["teachers"]), postcodes: Map<String, String>.from(json?["postcodes"]));
}