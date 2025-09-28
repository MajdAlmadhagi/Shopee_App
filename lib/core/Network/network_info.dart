
import 'package:internet_connection_checker/internet_connection_checker.dart';

abstract class Networkinfo{

  Future<bool>  get isConnected;

}
//كلاس التحقق من اتصال الانترنت
class Networkinfoimpl implements Networkinfo{


  final InternetConnectionChecker connectionChecker;//كائن من كلاس الجاهز التحقق بالانترنت

  Networkinfoimpl(this.connectionChecker);

  @override
  // TODO: implement isConnected
  Future<bool> get isConnected => connectionChecker.hasConnection;//hasConnection ترجع true or false حسب اتصال الانترنت




}