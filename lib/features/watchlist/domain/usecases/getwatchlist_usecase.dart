import 'package:flutter_bloc_test/features/watchlist/data/repositories/iwatchlist_repository.dart';
import 'package:flutter_bloc_test/features/watchlist/domain/entities/watchlist_entity.dart';

class GetWatchlistUseCase {
  final IWatchlistRepository repository;
  const GetWatchlistUseCase({required this.repository});
  Future<List<WatchlistEntity>> execute() async {
    return await repository.getWatchlist();
  }
}