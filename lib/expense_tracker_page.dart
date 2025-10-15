import 'package:flutter/material.dart';

class ExpenseTrackerPage extends StatelessWidget {
  const ExpenseTrackerPage({super.key});

  @override
  Widget build(BuildContext context) {
    final expenses = [
      {'title': 'Coffee', 'amount': 120, 'date': 'Oct 8, 2025'},
      {'title': 'Groceries', 'amount': 800, 'date': 'Oct 7, 2025'},
      {'title': 'Netflix', 'amount': 499, 'date': 'Oct 6, 2025'},
      {'title': 'Amazon Prime', 'amount': 499, 'date': 'Oct 8, 2025'},
      {'title': 'Petrol', 'amount': 500, 'date': 'Oct 8, 2025'},
    ];
    final titleController = TextEditingController();
    final amountController = TextEditingController();

    void showAlertDialog() {
      showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: Text('Add Expense', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: titleController,
                  decoration: InputDecoration(
                      hintText: 'Enter the title',
                      labelText: 'Title',
                      prefixIcon: Icon(Icons.title),
                      border: OutlineInputBorder()
                  ),
                ),
                SizedBox(height: 15,),
                TextFormField(
                  controller: amountController,
                  decoration: InputDecoration(
                      hintText: 'Enter the amount',
                      labelText: 'Amount',
                      prefixIcon: Icon(Icons.money),
                      border: OutlineInputBorder()
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
              ],
            ),
            actions: [
             TextButton(onPressed: () {
               Navigator.pop(context);
             }, child: Text('Cancel')),
              ElevatedButton(onPressed: () {}, child: Text('Add'))
            ],
          ));
    }


    return Scaffold(
      appBar: AppBar(
        title: Text('Expense Tracker'),
        actions: [
          IconButton(
              onPressed: () {

              },
              icon: Icon(Icons.add))
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showAlertDialog();
        },
        child: Icon(Icons.add),
      ),
      body: Column(
        children: [
          Card(
            color: Colors.blue,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Total Balance',
                    style: TextStyle(color: Colors.white70, fontSize: 16),
                  ),
                  SizedBox(
                    height: 8,
                  ),
                  Text("₹ 1,419",
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ),
          const SizedBox(
            height: 20,
          ),
          Text(
            'Recent Expenses',
            style: TextStyle(
                fontSize: 18, fontWeight: FontWeight.bold, height: 1.5),
          ),
          SizedBox(
            height: 10,
          ),
          Expanded(
            child: ListView.separated(
              itemCount: expenses.length,
              separatorBuilder: (context, index) {
                return const Divider();
              },
              itemBuilder: (BuildContext context, int index) {
                final expense = expenses[index];
                return ListTile(
                  leading: Icon(
                    Icons.shopping_bag_outlined,
                    color: Colors.blue,
                  ),
                  title: Text(expense['title'].toString()),
                  subtitle: Text(expense['date'].toString()),
                  trailing: Text(
                    "₹ ${expense['amount']}",
                    style: const TextStyle(
                        color: Colors.green, fontWeight: FontWeight.bold),
                  ),
                );
              },
            ),
          )
        ],
      ),
    );
  }
}
