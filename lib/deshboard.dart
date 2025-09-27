import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:my_app/login.dart';

class Deshboard extends StatefulWidget {
  const Deshboard({super.key});

  @override
  State<Deshboard> createState() => _DeshboardState();
}

class _DeshboardState extends State<Deshboard> {
  final user = FirebaseAuth.instance.currentUser;
  String? userName;
  double totalIncome = 0;
  double totalExpense = 0;

  @override
  void initState() {
    super.initState();
    fetchUserData();
    fetchSummary();
  }

  // Fetch user full name from Firestore
  Future<void> fetchUserData() async {
    if (user == null) return;
    final doc = await FirebaseFirestore.instance
        .collection("users")
        .doc(user!.uid)
        .get();

    setState(() {
      userName = (doc.data()?['fullName'] as String?) ?? user!.email;
    });
  }

  // Fetch income and expense totals
  Future<void> fetchSummary() async {
    if (user == null) return;
    final snapshot = await FirebaseFirestore.instance
        .collection("transactions")
        .where("uid", isEqualTo: user!.uid)
        .get();

    double income = 0;
    double expense = 0;

    for (var doc in snapshot.docs) {
      final data = doc.data();
      final type = data["type"];
      final amount = (data["amount"] ?? 0).toDouble();

      if (type == "income") {
        income += amount;
      } else if (type == "expense") {
        expense += amount;
      }
    }

    setState(() {
      totalIncome = income;
      totalExpense = expense;
    });
  }

  @override
  Widget build(BuildContext context) {
    double balance = totalIncome - totalExpense;

    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Greeting
              Text(
                "Good Morning,",
                style: TextStyle(fontSize: 20, color: Colors.grey[600]),
              ),
              Text(
                userName ?? "Loading...",
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),

              // Balance Card
              Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.black87,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Balance",
                      style: TextStyle(color: Colors.white70, fontSize: 16),
                    ),
                    SizedBox(height: 10),
                    Text(
                      "\$${balance.toStringAsFixed(2)}",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "**** **** **** 302",
                          style: TextStyle(color: Colors.white70),
                        ),
                        Icon(Icons.credit_card, color: Colors.white70),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Income & Expense
              Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.blue[50],
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        children: [
                          Icon(Icons.arrow_downward, color: Colors.blue),
                          SizedBox(height: 8),
                          Text(
                            "Income",
                            style: TextStyle(color: Colors.blueGrey),
                          ),
                          Text(
                            "\$${totalIncome.toStringAsFixed(2)}",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.orange[50],
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        children: [
                          Icon(Icons.arrow_upward, color: Colors.orange),
                          SizedBox(height: 8),
                          Text(
                            "Expense",
                            style: TextStyle(color: Colors.orangeAccent),
                          ),
                          Text(
                            "\$${totalExpense.toStringAsFixed(2)}",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // Recent Transactions
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Recent Transactions",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  TextButton(onPressed: () {}, child: Text("View All")),
                ],
              ),

              Expanded(
                child: StreamBuilder(
                  stream: FirebaseFirestore.instance
                      .collection("transactions")
                      .where("uid", isEqualTo: user!.uid)
                      .orderBy("date", descending: true)
                      .limit(5)
                      .snapshots(),
                  builder: (context, snapshot) {
                    if (!snapshot.hasData) {
                      return Center(child: CircularProgressIndicator());
                    }
                    final docs = snapshot.data!.docs;
                    if (docs.isEmpty) {
                      return Center(child: Text("No transactions yet."));
                    }
                    return ListView.builder(
                      itemCount: docs.length,
                      itemBuilder: (context, index) {
                        final data = docs[index].data();
                        final type = data["type"];
                        final amount = (data["amount"] ?? 0).toDouble();
                        final title = data["title"] ?? "";
                        final date = data["date"]?.toDate();

                        return ListTile(
                          leading: Icon(
                            type == "income"
                                ? Icons.arrow_downward
                                : Icons.arrow_upward,
                            color: type == "income"
                                ? Colors.green
                                : Colors.redAccent,
                          ),
                          title: Text(title),
                          subtitle: Text(
                            date != null ? date.toString() : "No date",
                          ),
                          trailing: Text(
                            (type == "income" ? "+" : "-") +
                                "\$${amount.toStringAsFixed(2)}",
                            style: TextStyle(
                              color: type == "income"
                                  ? Colors.green
                                  : Colors.redAccent,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),

      // Floating Action Button
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Add Income / Expense screen navigation
        },
        child: Icon(Icons.add),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      // Bottom Navigation
      bottomNavigationBar: BottomAppBar(
        shape: CircularNotchedRectangle(),
        notchMargin: 8,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            IconButton(onPressed: () {}, icon: Icon(Icons.home)),
            IconButton(onPressed: () {}, icon: Icon(Icons.settings)),
          ],
        ),
      ),
    );
  }
}
