import 'package:flutter_bloc_test/core/constants.dart';
import 'package:flutter_bloc_test/features/watchlist/data/models/watchlist_data_dto/watchlist_data_dto.dart';
import 'package:http/http.dart' as http;

class GetWatchlistDatasource {
  http.Client? httpClient;
  GetWatchlistDatasource({this.httpClient}) {
    httpClient ??= http.Client();
  }
  Future<WatchlistDataDto?> getWatchlist() async {
    final response = await httpClient!.get(
      Uri.parse(Constants.baseUrl + Constants.getDataEndPoint),
    );
    if (response.statusCode == 200) {
      return WatchlistDataDto.fromJson(response.body);
    } else {
      throw Exception('Failed to load watchlist');
    }
  }
}
