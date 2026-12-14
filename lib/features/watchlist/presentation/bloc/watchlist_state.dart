import 'package:equatable/equatable.dart';

class WatchlistState extends Equatable {
  
  const WatchlistState();

  @override
  List<Object?> get props => [];
}
class WatchlistInitial extends WatchlistState {
  
}
class WatchListLoading extends WatchlistState {
  
}

class WatchListLoaded extends WatchlistState {
  final List watchlist;
  const WatchListLoaded({required this.watchlist});
  @override
  List<Object?> get props => [watchlist];
}
class WatchListError extends WatchlistState {
  final String message;
  const WatchListError({required this.message});
  @override
  List<Object?> get props => [message];
}