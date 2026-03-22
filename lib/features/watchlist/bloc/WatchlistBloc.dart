import 'package:flutter_bloc/flutter_bloc.dart';
import '../../event/WatchlistEvent.dart';
import '../../state/WatchlistState.dart';
import '../models/StockModel.dart';


class WatchlistBloc extends Bloc<WatchlistEvent, WatchlistState> {
  WatchlistBloc() : super(const WatchlistState(stocks: [])) {
    on<LoadWatchlist>(_onLoad);
    on<ReorderStocks>(_onReorder);
    on<DeleteStock>(_onDelete);
  }

  final List<Stock> sampleStocks = const [
    Stock(id: "1", name: "RELIANCE", exch: "NSE", price: 182.3, change: 1.2),
    Stock(id: "2", name: "HDFCBANK", exch: "BSE", price: 2720.5, change: -0.5),
    Stock(id: "3", name: "ASIANPAINT",exch: "NSE", price: 850.2, change: 2.3),
    Stock(id: "4", name: "RELIANCE", exch: "BSE",price: 3342.1, change: -1.1),
    Stock(id: "5", name: "MRF",exch: "NSE", price: 299.4, change: 0.8),
    Stock(id: "6", name: "WIPRO",exch: "BSE", price: 191.5, change: 1.33),
    Stock(id: "7", name: "NTPC",exch: "NSE", price: 380.85, change: 1.84),
    Stock(id: "8", name: "RICOAUTO",exch: "NSE", price: 109.18, change: 2.64),
    Stock(id: "9", name: "ADANIGREEN",exch: "NSE", price: 863.10, change: 0.96),
    Stock(id: "10", name: "TCS",exch: "BSE", price: 2390.6, change: 1.44),
  ];

  void _onLoad(LoadWatchlist event, Emitter<WatchlistState> emit) {
    emit(WatchlistState(stocks: sampleStocks));
  }

  void _onReorder(ReorderStocks event, Emitter<WatchlistState> emit) {
    final updatedList = List<Stock>.from(state.stocks);

    int newIndex = event.newIndex;
    if (event.oldIndex < newIndex) newIndex -= 1;

    final item = updatedList.removeAt(event.oldIndex);
    updatedList.insert(newIndex, item);

    emit(state.copyWith(stocks: updatedList));
  }

  void _onDelete(DeleteStock event, Emitter<WatchlistState> emit) {
    final updatedList = state.stocks
        .where((stock) => stock.id != event.stockId)
        .toList();

    emit(state.copyWith(stocks: updatedList));
  }

}