import 'dart:async';

import 'package:flutter/material.dart';

class StreamPage extends StatefulWidget {
   StreamPage({super.key});

  @override
  State<StreamPage> createState() => _StreamPageState();
}

class _StreamPageState extends State<StreamPage> {
  // StreamController _streamController = StreamController();
Stream <int> getData ()async*{

  for(int i=1;i<=10;i++){
    await Future.delayed(Duration(seconds: 5));
    
    if(isPrime(i) ){
      
     yield i ;
    }
    // yield i;
    
  }

}
  

    Stream<int> _countStream() {
    return Stream.periodic(const Duration(seconds: 1), (count) {
      return count;
    })
        .take(15); // End the stream after 10 events.
  }

  // Double the integer in each event.
Stream<int> timedCounter(Duration interval, [int? maxCount]) async* {
  int i = 0;
  while (true) {
    await Future.delayed(interval);
    yield i++;
    if (i == maxCount) break;
  }
}

Stream<T> streamFromFutures<T>(Iterable<Future<T>> futures) async* {
  for (final future in futures) {
    var result = await future;
    yield result;
  }
}

 bool isPrime(int number){
   for (var i = 2; i <= number ~/ 2; i++) {
    if( number % i == 0) {
      
      print('$number is not a prime number');
      return false;
    }
    
  }
  print('$number is a prime number');
  return true;
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(onPressed: (){
        setState(() {
        //  timedCounter(const Duration(seconds: 2), 15);
        getData();
        // print(isPrime(3));
          
        });
      } ,child: Icon(Icons.add),),
      body: Container(color: Colors.amber.shade200,
      child: Center(child: StreamBuilder<int>(
        stream:getData(),
        // stream:streamFromFutures(List.of()),
        // stream:timedCounter(const Duration(seconds: 2), 15),
        initialData: 0,
         builder: (context, snapshot) {
       if (snapshot.connectionState == ConnectionState.waiting) {
              return const CircularProgressIndicator(); // Show a loading spinner.
            } else if (snapshot.hasError) {
              return Text('Error: ${snapshot.error}'); // Display an error message.
            } else if (snapshot.connectionState == ConnectionState.done) {
              return const Text('Stream has finished'); // Show when the stream is complete.
            } else {
              return Text(snapshot.data.toString(),style: TextStyle(fontSize: 50),);
            } 
            //  return Text("Wait...",style: TextStyle(fontSize: 50),);
      },),),
      ),
    );
  }
}