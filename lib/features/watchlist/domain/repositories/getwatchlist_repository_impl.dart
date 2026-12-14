import 'package:flutter_bloc_test/features/watchlist/data/datasources/getwatchlist_datasource.dart';
import 'package:flutter_bloc_test/features/watchlist/data/repositories/iwatchlist_repository.dart';
import 'package:flutter_bloc_test/features/watchlist/domain/entities/watchlist_entity.dart';

class GetWatchListRepositoryImpl implements IWatchlistRepository {
  final GetWatchlistDatasource? datasource;

  const GetWatchListRepositoryImpl({this.datasource});

  @override
  Future<List<WatchlistEntity>> getWatchlist() async {
    return (await datasource?.getWatchlist())?.toEntityList() ?? [];
  }
}
