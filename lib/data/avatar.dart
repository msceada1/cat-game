/// Esta clase encapsula todos los datos existentes para un Avatar
/// Se puede añadir más funcionalidad para facilitar, por ejemplo un 
/// nuevo constructor que cree un objeto pasando los datos de un avatar (map)
/// de rawData
class Avatar {
  int? id;
  String? firstName;
  String? lastName;
  int? age;
  String? jobTitle;  
  String? image;

  Avatar({this.id, this.firstName, this.lastName, this.age, this.jobTitle});

  // constructor que crea un objeto avatar a partir de un mapa de rawData
  Avatar.fromMap(Map<String, dynamic> datos) {
    id = datos["id"];
    firstName = datos["first_name"];
    lastName = datos["last_name"];
    age = datos["age"];
    jobTitle = datos["job_title"];
    image = "assets/avatars/avatar_${datos["id"]}.png";
  }
}
