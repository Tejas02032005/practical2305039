import 'package:flutter/material.dart';
import 'addpage.dart';
import 'moneyController.dart';
import 'package:get/get.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    Moneycontroller moneycontroller=Get.put(Moneycontroller());
    return Scaffold(
      backgroundColor: Colors.deepPurple.shade200,

      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        title: const Text(
          'Money Manager',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),

      floatingActionButton: FloatingActionButton(onPressed: (){
        Get.to(Addpage());
      },child: Icon(Icons.add),),

      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(30),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      children: [
                        Text("Available Balance"),
                        Obx(()=>Text("Rs. ${moneycontroller.availableBalance.value} "),),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 20),

            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.green,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Center(
                            child: Icon(
                              Icons.arrow_downward,
                              color: Colors.white,
                            ),
                          ),
                        ),

                        SizedBox(width: 20),

                        Column(
                          children: [Text("Income"), Obx(()=>Text("Rs. ${moneycontroller.incomeBalance.value}",))],
                        ),
                      ],
                    ),
                  ),
                ),

                SizedBox(width: 20),

                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Center(
                            child: Icon(
                              Icons.arrow_upward,
                              color: Colors.white,
                            ),
                          ),
                        ),

                        SizedBox(width: 20),

                        Column(
                          children: [Text("Expense"), Obx(()=>Text("Rs. ${moneycontroller.expenseBalance.value}",))],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 20),
            Row(children: [Text("Recent Transactions")]),
            SizedBox(height: 20),

            Expanded(
              child:Obx(()=> ListView.builder(
                itemCount: moneycontroller.transactions.value.length,
                itemBuilder: (context, index) {
                  return Container(
                    margin: EdgeInsets.only(bottom: 10),
                    //height:70,
                    decoration: BoxDecoration(
                      // color: Colors.deepPurple.shade300,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 70,
                              height: 70,
                              decoration: BoxDecoration(
                                color: Colors.deepPurple.shade300,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              padding: EdgeInsets.all(10),
                              child: Center(
                                child: Icon(
                                  Icons.receipt,
                                  color: Colors.deepPurple.shade400,
                                  size: 35,
                                ),
                              ),
                            ),
                            SizedBox(width: 20),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  moneycontroller.transactions.value[index].title!,
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text( moneycontroller.transactions.value[index].note!,),
                              ],
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Text(moneycontroller.transactions.value[index].transactionType==
                                            "Expense"?"-": "+",
                                            style: TextStyle(fontSize: 18,
                                            color: moneycontroller.transactions.value[index].transactionType==
                                            "Expense"?Colors.red: Colors.green,),),
                            
                            Icon(Icons.currency_rupee, 
                            color: moneycontroller.transactions.value[index].transactionType==
                                            "Expense"?Colors.red: Colors.green,),
                            Text(
                               moneycontroller.transactions.value[index].amount.toString(),
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: moneycontroller.transactions.value[index].transactionType==
                                            "Expense"?Colors.red: Colors.green,),
                              ),
                            
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


