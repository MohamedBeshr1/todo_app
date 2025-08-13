import 'package:flutter/material.dart';

class ViewTasks extends StatelessWidget {
  const ViewTasks({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        
        backgroundColor: Colors.grey
        ,
        elevation: 20,
        toolbarHeight: 110, 
        title: Column(

          children: [
            const Text(
              "Tasks",
              style: TextStyle(
                color: Colors.black,
                fontSize: 22,
                fontWeight: FontWeight.bold,
            )),
            SizedBox(height: 10,),

            const SizedBox(height: 10),
           
               Padding(
                 padding: const EdgeInsets.all(8.0),
                 child: TextField(
                  textAlign: TextAlign.start,
                  decoration: const InputDecoration(
                    hintText: "Search . . .",
                    suffixIcon: Icon(Icons.search),
                    border: InputBorder.none, 
                  ),
                               
                             ),
               ),
          ],
        ),
        centerTitle: true, 
      ),
      body: const Center(
        child: Text("Your content here"),
      ),
    );
  }
}
