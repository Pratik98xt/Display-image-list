import 'package:flutter/material.dart';

void main(){
  runApp(myApp());
}
class myApp extends StatefulWidget{
  const myApp({Key? key}) : super(key: key);
  @override
  State<myApp> createState()=>_MyAppState();
}
class _MyAppState extends State<myApp>{
  List imagelist=["https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSDN_x3qsMAqlbRhBpGwv44hqQphdGCvCQkGD4hTuAww4EhMOVJyT2l55-hj2WMNBfit5ExLhwCdozA9eD-Ae2yCsqtFAoTvzu23yt80uCWrQ&s=10",
  "https://encrypted-tbn0.gstatic.com/licensed-image?q=tbn:ANd9GcRGfXSU5sf2OudfeELYJ79yCGxIJwWPPHPxDHwzhmos7o8Y9ZeaJzZ4lRFAIl1DgzOR993lHiulmqehEVHS62B5h_HahI86v8ILiXfsmfi0wAfexEWpppdr0kYDpSJjNdluFpZ4iLTbBLA&s=19"];
  int curr=1;
  Map obj={"name":"Pratik","Age":21};
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: Column(
            children: [
              SizedBox(height: 200,),
              Image.network(
                imagelist[curr],
                height: 300,
                width: 300,

              ),
              ElevatedButton(
              //  style: ButtonStyle(backgroundColor: Color()),
                onPressed:(){
                  if(curr<imagelist.length-1){
                    curr++;
                  }
                  else{
                    curr=0;
                  }
                  setState(() {
                    
                  });
                } , child: Text("Next", style: TextStyle(fontSize: 30),)),
                Text("my name is ${obj["name"]} and age is ${obj["Age"]}", style:TextStyle(fontSize: 25) )
            ],
          ),
        ),
         
      ),
    );
  }
}