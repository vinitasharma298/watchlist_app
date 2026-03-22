import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../event/WatchlistEvent.dart';
import '../../state/WatchlistState.dart';
import '../bloc/WatchlistBloc.dart';
import 'StockTile.dart';

class WatchlistPage extends StatelessWidget {
  const WatchlistPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Watchlist")),
      body: BlocBuilder<WatchlistBloc, WatchlistState>(
        builder: (context, state) {
          return ReorderableListView.builder(
            itemCount: state.stocks.length,
            onReorder: (oldIndex, newIndex) {
              context.read<WatchlistBloc>().add(
                    ReorderStocks(oldIndex, newIndex),
                  );
            },
            itemBuilder: (context, index) {
              final stock = state.stocks[index];
              return ReorderableDragStartListener(
                key: ValueKey(stock.id),
                index: index,
                child: StockTile(stock: stock),
              );
            },
          );
        },
      ),
    );
  }
}
