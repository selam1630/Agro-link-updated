import 'package:flutter_lab_assignment3/data/models/album.dart';
import 'package:flutter_lab_assignment3/data/models/photo.dart';
import 'package:flutter_lab_assignment3/data/services/api_service.dart';

class AlbumRepository {
  final ApiService apiService;

  AlbumRepository({required this.apiService});


  Future<List<Album>> fetchAlbums() => apiService.getAlbums();


  Future<List<Photo>> fetchPhotos(int albumId) => apiService.getPhotos(albumId);
}
