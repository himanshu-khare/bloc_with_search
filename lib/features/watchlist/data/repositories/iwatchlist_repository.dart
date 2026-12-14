import 'package:flutter_bloc_test/features/watchlist/domain/entities/watchlist_entity.dart';

abstract interface class IWatchlistRepository {
  Future<List<WatchlistEntity>> getWatchlist();
}