import 'package:flutter/material.dart';
import 'package:flutter_application_transaction/moneyController.dart';
import 'package:get/get.dart';

class Addpage extends StatelessWidget {
  const Addpage({super.key});

  @override
  Widget build(BuildContext context) {
    Moneycontroller moneyController = Get.put(Moneycontroller());

    return Scaffold(
      backgroundColor: Colors.purple.shade50,
      appBar: AppBar(
        title: const Text("Add Transaction"),
        backgroundColor: Colors.purple.shade100,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),

              child: Obx(() => DropdownButton<String>(
                    value: moneyController.TransactionType.value,
                    items: const [
                      DropdownMenuItem(
                        child: Text("Income"),
                        value: "Income",
                      ),
                      DropdownMenuItem(
                        child: Text("Expense"),
                        value: "Expense",
                      ),
                    ],
                    onChanged: (value) {
                      print(value);
                      moneyController.TransactionType.value = value!;
                    },
                  )),
            ),

            const SizedBox(height: 20),

            // Amount
            SizedBox(
              width: double.infinity,
              child: TextFormField(
                controller: moneyController.amountController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  labelText: "Amount",
                  prefixIcon: const Icon(Icons.attach_money),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 15),

            // Title
            SizedBox(
              width: double.infinity,
              child: TextFormField(
                controller: moneyController.titleController,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  labelText: "Title",
                  prefixIcon: const Icon(Icons.title),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 15),

            TextFormField(
              controller: moneyController.noteController,
              keyboardType: TextInputType.text,
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                hintText: "Note",
                prefixIcon: const Icon(Icons.note),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Button
            Center(
              child: SizedBox(
                width: 250,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple.shade200,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: () {
                    moneyController.addTransaction();
                  },
                  child: const Text(
                    "Add Transaction",
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

