import 'package:flutter_lab_assignment3/viewmodel/album_bloc/album_event.dart';
import 'package:flutter_lab_assignment3/viewmodel/album_bloc/album_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:flutter_lab_assignment3/data/models/album.dart';
import 'package:flutter_lab_assignment3/data/repositories/album_repository.dart';
import 'package:flutter_lab_assignment3/viewmodel/album_bloc/album_bloc.dart';

class MockAlbumRepository extends Mock implements AlbumRepository {}

void main() {
  late AlbumRepository repository;

  setUp(() {
    repository = MockAlbumRepository();
  });

  final mockAlbums = [
    Album(userId: 1, id: 1, title: 'Album 1'),
    Album(userId: 1, id: 2, title: 'Album 2'),
  ];

  blocTest<AlbumBloc, AlbumState>(
    'emits [AlbumLoading, AlbumLoaded] when albums are fetched successfully',
    build: () {
      when(() => repository.fetchAlbums()).thenAnswer((_) async => mockAlbums);
      return AlbumBloc(repository);
    },
    act: (bloc) => bloc.add(FetchAlbums()),
    expect: () => [
      AlbumLoading(),
      AlbumLoaded(mockAlbums),
    ],
  );

  blocTest<AlbumBloc, AlbumState>(
    'emits [AlbumLoading, AlbumError] when fetching albums fails',
    build: () {
      when(() => repository.fetchAlbums()).thenThrow(Exception('Failed to fetch'));
      return AlbumBloc(repository);
    },
    act: (bloc) => bloc.add(FetchAlbums()),
    expect: () => [
      AlbumLoading(),
      isA<AlbumError>(),
    ],
  );
}
