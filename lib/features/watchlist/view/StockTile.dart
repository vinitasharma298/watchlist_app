import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/GlobarVariable.dart';
import '../../event/WatchlistEvent.dart';
import '../bloc/WatchlistBloc.dart';
import '../models/StockModel.dart';

class StockTile extends StatelessWidget {
  final Stock stock;

  const StockTile({
    super.key,
    required this.stock,
  });

  @override
  Widget build(BuildContext context) {
    final isPositive = stock.change >= 0;

    return Card(
      color: Colors.grey.shade100,
      shadowColor: Colors.grey.shade900,
      shape: RoundedRectangleBorder(
        side: BorderSide(
          color: Colors.grey.shade500,
          width: 0.5,
        ),
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        padding: const EdgeInsets.all(14),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            const Icon(Icons.drag_handle, color: Colors.grey),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  createTextMain(stock.name, Colors.black, 16, FontWeight.bold),
                  const SizedBox(height: 4),
                  createTextMain(
                      stock.exch, Colors.grey.shade500, 10, FontWeight.normal),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                createTextMain(stock.price.toStringAsFixed(2), Colors.black, 15,
                    FontWeight.normal),
                const SizedBox(height: 4),
                createTextMain(
                    "${stock.change > 0 ? "+" : ""}${stock.change.toStringAsFixed(2)}%",
                    isPositive ? Colors.green : Colors.red,
                    15,
                    FontWeight.bold),
              ],
            ),
            const SizedBox(width: 15),
            InkWell(
              onTap: () {
                context.read<WatchlistBloc>().add(
                      DeleteStock(stock.id),
                    );
              },
              child: const Icon(
                Icons.delete_outline,
                color: Colors.red,
              ),
            )
          ],
        ),
      ),
    );
  }
}
