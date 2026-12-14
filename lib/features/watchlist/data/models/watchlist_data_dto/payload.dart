import 'dart:convert';

class Payload {
	int? id;
	String? symbol;
	String? name;
	String? exchange;
	String? instrumentType;
	String? sector;
	String? currency;
	double? lastPrice;
	double? change;
	double? changePercent;
	double? open;
	double? high;
	double? low;
	double? prevClose;
	int? volume;
	String? updatedAt;

	Payload({
		this.id, 
		this.symbol, 
		this.name, 
		this.exchange, 
		this.instrumentType, 
		this.sector, 
		this.currency, 
		this.lastPrice, 
		this.change, 
		this.changePercent, 
		this.open, 
		this.high, 
		this.low, 
		this.prevClose, 
		this.volume, 
		this.updatedAt, 
	});

	@override
	String toString() {
		return 'Payload(id: $id, symbol: $symbol, name: $name, exchange: $exchange, instrumentType: $instrumentType, sector: $sector, currency: $currency, lastPrice: $lastPrice, change: $change, changePercent: $changePercent, open: $open, high: $high, low: $low, prevClose: $prevClose, volume: $volume, updatedAt: $updatedAt)';
	}

	factory Payload.fromMap(Map<String, dynamic> data) => Payload(
				id: data['id'] as int?,
				symbol: data['symbol'] as String?,
				name: data['name'] as String?,
				exchange: data['exchange'] as String?,
				instrumentType: data['instrumentType'] as String?,
				sector: data['sector'] as String?,
				currency: data['currency'] as String?,
				lastPrice: (data['lastPrice'] as num?)?.toDouble(),
				change: (data['change'] as num?)?.toDouble(),
				changePercent: (data['changePercent'] as num?)?.toDouble(),
				open: (data['open'] as num?)?.toDouble(),
				high: (data['high'] as num?)?.toDouble(),
				low: (data['low'] as num?)?.toDouble(),
				prevClose: (data['prevClose'] as num?)?.toDouble(),
				volume: data['volume'] as int?,
				updatedAt: data['updatedAt'] as String?,
			);

	Map<String, dynamic> toMap() => {
				'id': id,
				'symbol': symbol,
				'name': name,
				'exchange': exchange,
				'instrumentType': instrumentType,
				'sector': sector,
				'currency': currency,
				'lastPrice': lastPrice,
				'change': change,
				'changePercent': changePercent,
				'open': open,
				'high': high,
				'low': low,
				'prevClose': prevClose,
				'volume': volume,
				'updatedAt': updatedAt,
			};

  /// `dart:convert`
  ///
  /// Parses the string and returns the resulting Json object as [Payload].
	factory Payload.fromJson(String data) {
		return Payload.fromMap(json.decode(data) as Map<String, dynamic>);
	}
  /// `dart:convert`
  ///
  /// Converts [Payload] to a JSON string.
	String toJson() => json.encode(toMap());

	Payload copyWith({
		int? id,
		String? symbol,
		String? name,
		String? exchange,
		String? instrumentType,
		String? sector,
		String? currency,
		double? lastPrice,
		double? change,
		double? changePercent,
		double? open,
		double? high,
		double? low,
		double? prevClose,
		int? volume,
		String? updatedAt,
	}) {
		return Payload(
			id: id ?? this.id,
			symbol: symbol ?? this.symbol,
			name: name ?? this.name,
			exchange: exchange ?? this.exchange,
			instrumentType: instrumentType ?? this.instrumentType,
			sector: sector ?? this.sector,
			currency: currency ?? this.currency,
			lastPrice: lastPrice ?? this.lastPrice,
			change: change ?? this.change,
			changePercent: changePercent ?? this.changePercent,
			open: open ?? this.open,
			high: high ?? this.high,
			low: low ?? this.low,
			prevClose: prevClose ?? this.prevClose,
			volume: volume ?? this.volume,
			updatedAt: updatedAt ?? this.updatedAt,
		);
	}
}
