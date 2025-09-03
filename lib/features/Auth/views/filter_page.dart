import 'package:flutter/material.dart';

class FilterPage extends StatefulWidget {
  const FilterPage({super.key});

  @override
  State<FilterPage> createState() => _FilterPageState();
}

class _FilterPageState extends State<FilterPage> {
  String selectedCategory = "All";
  String selectedStatus = "All";
  DateTime? selectedDate;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white.withOpacity(0.95),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          "Tasks",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Center(
        child: Container(
          
          width: 420,
          height: 500,
          margin: const EdgeInsets.all(20),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.shade300,
                blurRadius: 10,
                offset: const Offset(0, 4),
              )
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              // Categories
              Wrap(
                spacing: 10,
                children: [
                  buildChoice("All", true),
                  buildChoice("Work", false),
                  buildChoice("Home", false),
                  buildChoice("Personal", false),
                ],
              ),
              const SizedBox(height: 20),
              // Status
              Wrap(
                spacing: 10,
                children: [
                  buildStatus("All", true),
                  buildStatus("In Progress", false),
                  buildStatus("Missed", false),
                  buildStatus("Done", false),
                ],
              ),
              const SizedBox(height: 30),

              // Date Picker
              InkWell(
                onTap: () async {
                  final picked = await showDatePicker(
                    context: context,
                    firstDate: DateTime(2020),
                    lastDate: DateTime(2030),
                    initialDate: DateTime.now(),
                  );
                  if (picked != null) {
                    setState(() {
                      selectedDate = picked;
                    });
                  }
                },
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.calendar_today, color:  Color(0xFF149954)),
                      const SizedBox(width: 10),
                      Text(
                        selectedDate == null
                            ? "30 June, 2022   10:00 pm"
                            : "${selectedDate!.day}-${selectedDate!.month}-${selectedDate!.year}",
                        style: const TextStyle(fontSize: 14),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // Filter Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  onPressed: () {
                    // TODO: Apply filter logic
                    Navigator.pop(context);
                  },
                  child: const Text(
                    "Filter",
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildChoice(String text, bool selected) {
    return ChoiceChip(
      label: Text(text),
      selected: selectedCategory == text,
      onSelected: (val) {
        setState(() {
          selectedCategory = text;
        });
      },
      selectedColor: Colors.green,
      labelStyle: TextStyle(
        color: selectedCategory == text ? Colors.white : Colors.black,
      ),
    );
  }

  Widget buildStatus(String text, bool selected) {
    return ChoiceChip(
      label: Text(text),
      selected: selectedStatus == text,
      onSelected: (val) {
        setState(() {
          selectedStatus = text;
        });
      },
      selectedColor: Colors.green,
      labelStyle: TextStyle(
        color: selectedStatus == text ? Colors.white : Colors.black,
      ),
    );
  }
}
