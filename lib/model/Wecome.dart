

import 'package:flutter/material.dart';
import 'FoodMenu.dart';
class WelcomeScreen extends StatelessWidget{
  List<FoodMenu> menu=[
      FoodMenu("กุ้งเผา", "500","assets/images/picture1.jpg"),
      FoodMenu("กะเพราหมู", "50","assets/images/picture2.jpg"),
      FoodMenu("ส้มตำ", "60","assets/images/picture3.jpg"),
      FoodMenu("ผัดไทย", "50","assets/images/picture4.jpg")
  ];
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: Text("เลือกเมนูอาหาร"),
      ),
      body: ListView.builder(
          itemCount: menu.length,
          itemBuilder: (BuildContext context, int index) {
            FoodMenu food=menu[index];
                      return ListTile(
                        leading: Image.asset(food.img),
                        title: Text(food.name,style: TextStyle(fontSize: 35),),
                        subtitle: Text("ราคา"+food.price+" บาท"),
                        onTap: (){
                          print("เลือกเมนู= "+food.name);
                        },
                      );
                    }
                  ),
      );
  }
}