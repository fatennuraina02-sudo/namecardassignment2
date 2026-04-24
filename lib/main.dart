import 'dart:math';
import 'dart:ui';
import 'package:flutter/material.dart';

void main() {
  runApp( const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp ({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const CardPage(),
    );
  }
}
class CardPage extends StatefulWidget {
  const CardPage({super.key});

  @override
  _CardPageState createState() => _CardPageState();
}
class _CardPageState extends State<CardPage> with SingleTickerProviderStateMixin {
  bool isFront = true;

  late AnimationController _controller;
  late Animation<double> animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
    duration: const Duration(milliseconds: 400),
    );
    animation = Tween<double>(begin: 0, end: 1).animate(_controller);
  }

  @override
  void dispose(){
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('images/backgroud.jpeg'),
              fit: BoxFit.cover,
            ),
          ),
          child: BackdropFilter(
            filter: ImageFilter.blur(
              sigmaX: 3,
              sigmaY: 3,
            ),
            child: Container(
              color: Colors.black.withOpacity(0.2),
              child: Center(

          child: GestureDetector(
            onTap: () {
              setState(() {
                isFront = !isFront;
                isFront ? _controller.reverse() :_controller.forward();
              });
            },

        child: AnimatedBuilder(
            animation: animation,
            builder: (context, child) {
              final angle = animation.value * pi;
              final isBack = angle > pi / 2;

              return Transform(
                alignment: Alignment.center,
                transform: Matrix4.identity()
                  ..setEntry(3, 2, 0.001)
                  ..rotateY(angle),
                child: isBack
                ? Transform(
                    alignment: Alignment.center,
                    transform: Matrix4.rotationY(pi),
                child: backCard(),
                )
                    : frontCard(),
              );
          },
            ),
          ),
        ),
      ),
          ),
        ),
    );
  }

  Widget frontCard() {
    return const FrontCard();
  }
  Widget backCard() {
    return const BackCard();
  }
}

class FrontCard extends StatelessWidget {
  const FrontCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 320,
      height: 520,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        gradient: LinearGradient(
            colors: [Colors.purple.shade900, Colors.pink],
        begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            top: 80,
              child: Container(
                width: 280,
                height: 360,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    const SizedBox(height: 70),
                    const Text(
                      "FATEN NURAINA",
                      style: TextStyle(
                        fontFamily: 'Merriweather',
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.purple),
                      ),
            const SizedBox(height: 5),
            const Text("Junior Mobile Developer"),
            const SizedBox(height: 20),
            Row(
              children: const [
                Icon(Icons.email),
                SizedBox(width: 10),
                Text("fatennuraina02@gmail.com")
              ],
            ),

           const SizedBox(height: 15),

            Row(
              children: const [
                Icon(Icons.phone),
                SizedBox(width: 10),
                Text("0172040928")
              ],
            ),
           const SizedBox(height: 15),
            Row(
              children: [
                Icon(Icons.camera_alt),
                SizedBox(width: 10),
                Text("7.07nf"),
              ],
            ),
                  ],
                ),
              ),
          ),
         const Positioned(
              top: 40,
              child: CircleAvatar(
                radius: 60,
                backgroundImage: AssetImage('images/fainapic.jpeg'),
              ),
          ),
        ],
      ),
    );
  }
}
class BackCard extends StatelessWidget {
  const BackCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 320,
      height: 520,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        gradient: LinearGradient(
            colors: [Colors.purple.shade900, Colors.pink],
        begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Center(
        child: Container(
          width: 260,
          height: 350,
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: Colors.grey.shade300,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
             const Text(
                "Let's Connect!",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.purple),
                ),
         const SizedBox(height: 20),
          Container(
            width: 150,
            height: 150,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              image: DecorationImage(
                  image: AssetImage('images/qrgithub.jpeg'),
                fit: BoxFit.cover,
            ),
            ),
          ),
         const SizedBox(height: 20),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Icon(Icons.code),
              SizedBox(width: 10),
              Text("fatennuraina02")
            ],
          )
            ],
          ),
        ),
      ),
    );
  }
}