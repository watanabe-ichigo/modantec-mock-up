//home画面UIパーツクラス
import 'package:flutter/material.dart';
import 'package:modantec_app/widgets/vehicle_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

//home画面作成
  @override
  Widget build(BuildContext context){
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),

          //既存のcolumnを子widgetとして指定
          child: SingleChildScrollView(

            child: Column(
             crossAxisAlignment: 
                  CrossAxisAlignment.start,

             children: [
              const Text(
                'myガレージ',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF142D50)
                ),
                
              ),

              const SizedBox(height: 40),

              const Text(
                'マイカー',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color:Color(0xFF142D50),
                ),
              ),

              const SizedBox(height: 6),

              const Text(
                '愛車にかかるお金を、月額で。',
                style: TextStyle(
                  fontSize: 14,
                  color: Color(0xFF64748B),
                ),
              ),

              //車両カードとの間に余白を設ける
              const SizedBox(height: 20),

              //車両カードの最大サイズを制限する
              ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: 400,
                ),
              

                 //vehicleCardクラスのインスタンス
                  child:  VehicleCard(
                        vehicleName: 'トヨタ・ヤリス',
                        vehicleType: 'ガソリン車・1.5L',
                        image: AssetImage('assets/images/vehicles/yaris.jpg'),

                        //維持費のダミー
                        monthlyCost: 35000,
                        annualCost: 420000,
                  ),
              ),

             ],     
            ),
          )

          
          ) ,
        )
    );
  }
}