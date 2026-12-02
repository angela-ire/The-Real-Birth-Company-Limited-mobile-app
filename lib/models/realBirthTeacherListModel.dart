class Realbirthteacherlistmodel {
    Map<String, String> teachers;

    Realbirthteacherlistmodel({required this.teachers});

    static Realbirthteacherlistmodel fromJson(Map<String, dynamic>? json) => 
    Realbirthteacherlistmodel(teachers: Map<String, String>.from(json?["teachers"]));
}