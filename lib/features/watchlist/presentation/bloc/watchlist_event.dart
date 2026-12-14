
abstract class  WatchlistEvent {}
class GetWatchlistInitial extends WatchlistEvent {}
class GetWatchlistEvent extends WatchlistEvent {}
class SearchWatchlistEvent extends WatchlistEvent {
  final String query;
  SearchWatchlistEvent({required this.query});
}