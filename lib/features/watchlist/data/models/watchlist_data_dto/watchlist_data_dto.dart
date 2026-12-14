import 'dart:convert';

import 'package:flutter_bloc_test/features/watchlist/domain/entities/watchlist_entity.dart';

import 'payload.dart';

class WatchlistDataDto {
	String? status;
	List<Payload>? payload;

	WatchlistDataDto({this.status, this.payload});

	@override
	String toString() {
		return 'WatchlistDataDto(status: $status, payload: $payload)';
	}

	factory WatchlistDataDto.fromMap(Map<String, dynamic> data) {
		return WatchlistDataDto(
			status: data['status'] as String?,
			payload: (data['payload'] as List<dynamic>?)
						?.map((e) => Payload.fromMap(e as Map<String, dynamic>))
						.toList(),
		);
	}



	Map<String, dynamic> toMap() => {
				'status': status,
				'payload': payload?.map((e) => e.toMap()).toList(),
			};

  /// `dart:convert`
  ///
  /// Parses the string and returns the resulting Json object as [WatchlistDataDto].
	factory WatchlistDataDto.fromJson(String data) {
		return WatchlistDataDto.fromMap(json.decode(data) as Map<String, dynamic>);
	}
  /// `dart:convert`
  ///
  /// Converts [WatchlistDataDto] to a JSON string.
	String toJson() => json.encode(toMap());

	WatchlistDataDto copyWith({
		String? status,
		List<Payload>? payload,
	}) {
		return WatchlistDataDto(
			status: status ?? this.status,
			payload: payload ?? this.payload,
		);
	}

 List<WatchlistEntity> toEntityList() {
    return payload?.map((payloadItem) => WatchlistEntity(
      id: payloadItem.id,
      symbol: payloadItem.symbol,
      name: payloadItem.name,
      exchange: payloadItem.exchange,
      instrumentType: payloadItem.instrumentType,
      sector: payloadItem.sector,
      currency: payloadItem.currency,
      lastPrice: payloadItem.lastPrice,
      change: payloadItem.change,
      changePercent: payloadItem.changePercent,
      open: payloadItem.open,
      high: payloadItem.high,
      low: payloadItem.low,
      prevClose: payloadItem.prevClose,
      volume: payloadItem.volume,
      updatedAt: payloadItem.updatedAt,
    )).toList() ?? [];
  }  
}
