import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bloc_test/features/watchlist/domain/entities/watchlist_entity.dart';
import 'package:flutter_bloc_test/features/watchlist/domain/usecases/getwatchlist_usecase.dart';
import 'package:flutter_bloc_test/features/watchlist/presentation/bloc/watchlist_event.dart';
import 'package:flutter_bloc_test/features/watchlist/presentation/bloc/watchlist_state.dart';

class WatchListBloc extends Bloc<WatchlistEvent, WatchlistState> {
  final GetWatchlistUseCase getWatchlistUseCase;

  final List<WatchlistEntity> _allWatchlist = [];

  WatchListBloc({required this.getWatchlistUseCase}) : super(WatchlistInitial()) {
    on<GetWatchlistEvent>((event, emit) async {
      emit(WatchListLoading());
      try {
        final watchlist = await getWatchlistUseCase.execute();
        _allWatchlist.clear();
        _allWatchlist.addAll(watchlist);
        emit(WatchListLoaded(watchlist: watchlist));
      } catch (e) {
        emit(WatchListError(message: e.toString()));
      }
    });
    on<SearchWatchlistEvent>((event, emit) {
      final filteredWatchlist = _allWatchlist.where((item) {
        return item.toString().toLowerCase().contains(event.query.toLowerCase());
      }).toList();
      emit(WatchListLoaded(watchlist: filteredWatchlist));
    });
  }
}