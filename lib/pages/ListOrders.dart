import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutterpgsql/utils/ConnSQL.dart';
import 'package:flutterpgsql/constants.dart';
import 'package:postgres/postgres.dart';

class ListOrders extends StatefulWidget {
  const ListOrders({super.key});

  @override
  State<ListOrders> createState() => _ListOrdersState();
}

class _ListOrdersState extends State<ListOrders> {
  bool loaded = false;
  Result? results;
  int resultsCount = 0;
  int maxPages = 0;
  int currentPage = 1;

  @override
  void initState() {
    super.initState();
    initData();
  }

  initData({int page = 1}) async {
    final connection = await DatabaseService.getInstance();
    final sqlString =
        """
select p.product_name, o.order_date, e.first_name, e.last_name
from orders o
JOIN employees e ON e.employee_id = o.employee_id
JOIN order_details od ON od.order_id = o.order_id
JOIN products p ON p.product_id = od.product_id
order by o.order_date desc
OFFSET ${PAGE_SIZE * (page - 1)}
LIMIT $PAGE_SIZE
""";
    results = await connection.connection.execute(sqlString);
    final sqlCountString = """
select count(*)
from orders o
JOIN employees e ON e.employee_id = o.employee_id
JOIN order_details od ON od.order_id = o.order_id
JOIN products p ON p.product_id = od.product_id
""";
    final resultsQuery = await connection.connection.execute(sqlCountString);
    resultsCount = resultsQuery.first[0] as int;
    maxPages = (resultsCount / PAGE_SIZE).ceil();
    loaded = true;
    currentPage = page;
    setState(() {});
    print('cambniado a pagina ' + currentPage.toString());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          spacing: 20,
          children: [
            Text(
              'Listado de pedidos',
              style: Theme.of(context).textTheme.displayMedium,
            ),
            if (!loaded)
              Text('Cargando datos')
            else
              ListView.builder(
                shrinkWrap: true,
                itemCount: results!.length,
                itemBuilder: (BuildContext context, int index) {
                  var itemMap = results![index].toColumnMap();
                  return ListTile(title: Text(itemMap['product_name']));
                },
              ),
            Row(
              spacing: 10,
              children: [
                ElevatedButton(
                  child: const Text('Anterior'),
                  onPressed: () {
                    initData(page: max(1, currentPage - 1));
                  },
                ),
                Row(
                  spacing: 5,
                  children: <Widget>[
                    Text(currentPage.toString()),
                    const Text('/'),
                    Text(maxPages.toString()),
                  ],
                ),
                ElevatedButton(
                  child: const Text('Siguiente'),
                  onPressed: () async {
                    await initData(page: currentPage + 1);
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
