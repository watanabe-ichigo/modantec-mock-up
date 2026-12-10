//CarCardクラス
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

//車両情報を表示するwidget
class VehicleCard extends StatelessWidget {

  //車両名を保持する変数
  final String vehicleName;

  //車両の詳細を保持する変数
  final String vehicleType;

  //表示する車両画像を保持する変数
  final ImageProvider image;

  //月間維持費
  final int monthlyCost;

  //年間維持費
  final int annualCost;

  //コンストラクタ
  const VehicleCard({
    super.key,
    required this.vehicleName,
    required this.vehicleType,
    required this.image,
    required this.monthlyCost,
    required this.annualCost,
  });

  //UI部分の作成
  @override
  Widget build(BuildContext context) {

    //金額をカンマ区切りにするフォーマッター
    final formatter = NumberFormat('#,##0','ja_JP');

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

                  //車両情報と維持費表示欄の間隔
                  const SizedBox(height: 16),

                  //維持費をまとめて表示する領域
                  Container(
                    
                    //親widgetの許容する横幅いっぱいに広げる
                    width: double.infinity,

                    //内側の余白
                    padding: const EdgeInsets.all(16),

                    //背景色と角丸の設定
                    decoration: BoxDecoration(
                      color: Color(0xFFEDF4FF),
                      borderRadius: BorderRadius.circular(12),
                    ),

                    //維持費の情報を縦方向に配置する
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [

                        //月間維持費のラベル
                        const Text(
                          '月間維持費',
                          style: TextStyle(
                            fontSize: 12,
                            color: Color(0xFF64748B),
                          ),
                        ),

                        const SizedBox(height: 6),

                        //月間維持費と単位を横方向に配置
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.baseline,
                          textBaseline: TextBaseline.alphabetic,

                          children: [

                            //受け取った月間維持費を表示する
                            Text(
                              formatter.format(monthlyCost),
                              style: const TextStyle(
                                fontSize: 30,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF142D50),
                              ),
                            ),

                            const SizedBox(width: 6),

                            //金額の単位
                            const Text('円 / 月'),
                          ],
                        ),

                        //月間維持費と年間維持費を区切る線
                        const Divider(
                          color: Color(0xFFD4E0F0),
                          height: 24,
                        ),

                        //年間維持費を横方向に配置
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,

                          children: [
                            const Text(
                              '年間維持費',
                              style: TextStyle(
                                fontSize: 12,
                                color: Color(0xFF64748B),
                              ),
                            ),

                            //受け取った年間維持費を表示する
                            Text(
                              '${formatter.format(annualCost)}円',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF142D50),
                              )
                            )
                          ],
                        )

                      ]
                    )

                  )

                ]
                )
            )
        ],
        )

    );
  }



}

