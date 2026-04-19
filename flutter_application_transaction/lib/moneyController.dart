import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_application_transaction/transactionModel.dart';

class Moneycontroller extends GetxController {

  TextEditingController titleController = TextEditingController();
  TextEditingController amountController = TextEditingController();
  TextEditingController noteController = TextEditingController();

  RxString TransactionType = "Expense".obs;
  RxInt availableBalance = 0.obs;
  RxInt incomeBalance = 0.obs;
  RxInt expenseBalance = 0.obs;
  RxList<Transactionmodel> transactions = <Transactionmodel>[].obs;

  void addTransaction(){
    final int? amount = int.tryParse(amountController.text);
    if(amount == null || titleController.text.isEmpty ){
      print("Invalid Input");
      return;
    }
    final newTransaction = Transactionmodel(
      id:DateTime.now().toIso8601String(),
      amount:amount,
      title: titleController.text,
      note: noteController.text,
      transactionType : TransactionType.value,
    );

    if (TransactionType.value == "Expense") {
      expenseBalance.value += amount;
      availableBalance.value -= amount;
      
    }
    else{
      incomeBalance.value += amount;
      availableBalance.value += amount;
    }
    transactions.add(newTransaction);
    
    titleController.clear();
    noteController.clear();
    amountController.clear();

    print("--------transaction added --------------");

  }

  void printData(){
    print(transactions[0].title);
  }
}