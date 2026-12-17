import 'package:dermalens/constant/message.dart';

validInput(String val, int min, int max, String type) {
//  if(type == "firstname"){
//   if(){
//     return "Please enter your first name";
//   }
//  }
 
 
 
 
 
 
 
 
 
 
  if (val.length > max) {
    return "$messageInputMax $max";
  }
   if (val.isEmpty) {
    return "$messageInputEmpty";
  }
  if (val.length < min) {
    return "$messageInputMin $min";
  }
 
}
