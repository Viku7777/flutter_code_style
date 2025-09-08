abstract class BaseApiServices {
  Future<dynamic>callGetApi({required String url});
  Future<dynamic>callPostApi({required String url,required dynamic data});
}