import 'package:flutter/material.dart';

class AnimatedProgressBar extends StatefulWidget {
  final double targetValue; // The value the progress indicator should reach
  final double height; // Height of the progress bar
  final double width; // Width of the progress bar
  final Duration startDelay; // Delay before starting the animation

  AnimatedProgressBar({
    Key? key,
    required this.targetValue,
    required this.height,
    required this.width,
    this.startDelay = const Duration(seconds: 5), // Default delay is 5 seconds
  }) : super(key: key);

  @override
  _AnimatedProgressBarState createState() => _AnimatedProgressBarState();
}

class _AnimatedProgressBarState extends State<AnimatedProgressBar>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _progressAnimation;
  late int _textValue;

  @override
  void initState() {
    super.initState();

    
    _textValue = 0;

   
    _animationController =
        AnimationController(duration: Duration(seconds: 2), vsync: this);

    
    _progressAnimation =
        Tween<double>(begin: 0, end: widget.targetValue / 100).animate(_animationController);

    
    _animationController.addListener(() {
      setState(() {
        _textValue = (_progressAnimation.value * 100).toInt();
      });
    });

    
    Future.delayed(widget.startDelay, () {
    
      _animationController.forward(from: 0.0);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: widget.height,
          width: widget.width,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(widget.height / 2),
            child: LinearProgressIndicator(
              value: _progressAnimation.value,
              backgroundColor: Colors.black.withOpacity(0.14),
              valueColor: AlwaysStoppedAnimation<Color>(
                gradientColor(_progressAnimation.value),
              ),
            ),
          ),
        ),
      
         Padding(
              padding: const EdgeInsets.only(right: 12, top: 5),
              child: Align(
                alignment: Alignment.bottomRight,
                child: Text(
                 '$_textValue%',
                  style: TextStyle(
                    color: Color(0xffA845F4),
                    fontFamily: 'Montserrat',
                    fontSize: 14,
                    decoration: TextDecoration.none,
                  ),
                ),
              ),
            ),
        
      ],
    );
  }

  Color gradientColor(double value) {
    return ColorTween(
      begin:Theme.of(context).brightness == Brightness.dark ? Color(0xff511DE3) : Color(0xffFFD25F) ,
      end:Theme.of(context).brightness == Brightness.dark ?  Color(0xffA845F4) : Color(0xffD87400),
    ).lerp(value)!;
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }
}