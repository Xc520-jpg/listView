import 'package:flutter/material.dart';
void main(){
  runApp(Homepage());
}
class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '首页',
      home: Scaffold(
        appBar: Headerhdr(),
        body: Column(
          children: [
            Text('123')
          ],
        ),
      ),
    );
  }
}

// 自定义顶部导航栏
class Headerhdr extends StatefulWidget implements PreferredSizeWidget {
  const Headerhdr({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(60);

  @override
  State<Headerhdr> createState() => HeaderhdrState();
}

class HeaderhdrState extends State<Headerhdr> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      color: const Color(0xFF512C1F),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            child: Row(
              children: [
                Image.asset('assets/images/header_kf.png',width: 50,height: 50,),
                Text('Brew Haven',style: TextStyle(color: Colors.white,fontWeight: FontWeight.w800,fontSize: 20))
              ],
            ),
          ),
          Container(
            width: 200,
            height: 40,
  child: TextField(
    style: TextStyle(
      color: Colors.white  //设置用户输入的字体颜色
    ),
    decoration: InputDecoration(
      hintText: 'Search coffee shops...',  //设置提示字体
      hintStyle: TextStyle(     //设置提示字体颜色
        color: Colors.white,
        fontSize: 14
      ),
      prefixIcon: Padding(  //设置文本框左边图片
        padding: EdgeInsetsGeometry.all(10),
        child: Image.asset('assets/images/search.png',width: 20,height: 20),
      ),
      border: OutlineInputBorder( //设置文本框边框
        borderRadius: BorderRadius.circular(20),
        borderSide: BorderSide(
          color: Colors.white,
          width: 1
        )
      ),
      focusedBorder: OutlineInputBorder( //设置文本框的边框聚焦状态
        borderSide: BorderSide(
          color: Colors.white,
          width: 2
        ),
        borderRadius: BorderRadius.circular(20)
      )
    )
  ),
)
        ],
      )

    );
  }
}






