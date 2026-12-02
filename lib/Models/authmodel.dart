class Authmodel 
{
  final String message;
  final bool status;
  final Map<String,dynamic>?data;

  Authmodel({required this.message, required this.status, required this.data});
   factory Authmodel.fromjson(Map<String,dynamic>json){
   return Authmodel(message: json["message"], status: json["status"], data: json["data"]);
   }
}