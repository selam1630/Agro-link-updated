import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../models/album.dart';
import '../models/photo.dart';

part 'api_service.g.dart';

@RestApi(baseUrl: "https://jsonplaceholder.typicode.com/")
abstract class ApiService {
  factory ApiService(Dio dio, {String baseUrl}) = _ApiService;

  @GET("/albums")
  Future<List<Album>> getAlbums();

  @GET("/albums/{id}/photos")
  Future<List<Photo>> getPhotos(@Path("id") int albumId);
}
