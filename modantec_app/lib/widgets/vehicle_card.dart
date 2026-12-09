//CarCardクラス
import 'package:flutter/material.dart';

//車両情報を表示するwidget
class VehicleCard extends StatelessWidget {

  //車両名を保持する変数
  final String vehicleName;

  //車両の詳細を保持する変数
  final String vehicleType;

  //表示する車両画像を保持する変数
  final ImageProvider image;

  //コンストラクタ
  const VehicleCard({
    super.key,
    required this.vehicleName,
    required this.vehicleType,
    required this.image,
  });

  //UI部分の作成
  @override
  Widget build(BuildContext context) {
    //車両情報をまとめるカード
    return Card(
      //カード外側の余白を無くす
      margin: EdgeInsets.zero,

      //カードの背景色
      color: Colors.white,

      //カードの角を丸くする
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),

      //カードの角からはみ出さないように
      clipBehavior: Clip.antiAlias,

      //カード内のwidgetを縦方向に配置
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [

          //ーーー車両画像ーーー

          //画像の横幅と高さの比率を指定する
          AspectRatio(
            aspectRatio: 2.0,

            //コンストラクタで受けとった画像
            child: Image(
              image: image,

              //表示領域全体を画像で埋める
              fit: BoxFit.cover
              ),
            ),

            //ーーー車両情報ーーー

            Padding(
              //文字がカードの端に接しないように
              padding: const EdgeInsets.all(16),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [

                  //車両名
                  Text(
                    vehicleName,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF142D50),
                    ),
                  ),

                  //車両名と詳細情報の間隔
                  const SizedBox(height: 4),

                  //車両の詳細情報
                  Text(
                    vehicleType,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF64748B),
                    ),
                  ),

                ]
                )
            )
        ],
        )

    );
  }



}

