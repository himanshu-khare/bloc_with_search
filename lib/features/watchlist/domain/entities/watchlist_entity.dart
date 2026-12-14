import 'package:equatable/equatable.dart';

class WatchlistEntity extends Equatable {
  final int? id;
  final String? symbol;
  final String? name;
  final String? exchange;
  final String? instrumentType;
  final String? sector;
	final String? currency;
	final double? lastPrice;
	final double? change;
	final double? changePercent;
	final double? open;
	final double? high;
	final double? low;
	final double? prevClose;
	final int? volume;
	final String? updatedAt;
	const WatchlistEntity({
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
  List<Object?> get props => [
    id,
    symbol,
    name,
    exchange,
    instrumentType,
    sector,
    currency,
    lastPrice,
    change,
    changePercent,
    open,
    high,
    low,
    prevClose,
    volume,
    updatedAt
  ];
}