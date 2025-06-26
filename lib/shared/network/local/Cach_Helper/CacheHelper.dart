import 'package:flutter/cupertino.dart';
import 'package:shared_preferences/shared_preferences.dart';
class CachHelper {
  static late final SharedPreferences sharedPreferences;
  static init() async{
    sharedPreferences  =await SharedPreferences.getInstance();
  }
   static Future<bool> putData({
    required String Key,
    dynamic value
  }) async{
    return   sharedPreferences.setString(Key,value);
  }
  static Future<String?>  getData ({
    required String Key,

  }) async{

    return  await sharedPreferences.getString(Key);

  }
  static Future<bool> saveData({
     required String key,
    required dynamic value,
})async{
    if (value is String){
     return await sharedPreferences.setString(key, value);
    }
    if (value is bool){
      return await sharedPreferences.setBool(key, value);
    }
    if (value is int){
      return await sharedPreferences.setInt(key, value);
    }
    return await sharedPreferences.setDouble(key, value);


}
}


