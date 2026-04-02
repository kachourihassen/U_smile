import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:usmile/core/colors/app_const.dart';
import 'package:usmile/widgets/dropdown/arrow_clipper.dart';

class SimpleAccountMenu extends StatefulWidget {
  final List<MenuItem> menuItems;
  final BorderRadius borderRadius;
  final Color backgroundColor;
  final ValueChanged<int> onChange;

  const SimpleAccountMenu({
    Key? key,
    required this.menuItems,
    required this.borderRadius,
    this.backgroundColor = const Color(0xFFF67C0B9),
    required this.onChange,
  }) : super(key: key);

  @override
  _SimpleAccountMenuState createState() => _SimpleAccountMenuState();
}

class MenuItem {
  final String text;
  final String imagePath; // Updated to store the image path

  MenuItem({required this.text, required this.imagePath});
}

class _SimpleAccountMenuState extends State<SimpleAccountMenu>
    with SingleTickerProviderStateMixin {
  late GlobalKey _key;
  late bool isMenuOpen = false;
  late Offset buttonPosition;
  late Size buttonSize;
  late OverlayEntry _overlayEntry;
  late BorderRadius _borderRadius;
  late AnimationController _animationController;
  late int selectedMenuItemIndex = 0; // Variable to store the selected index

  @override
  void initState() {
    _animationController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 250),
    );
    _borderRadius = widget.borderRadius;
    _key = GlobalKey();
    super.initState();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  findButton() {
    RenderBox renderBox = _key.currentContext!.findRenderObject() as RenderBox;
    buttonSize = renderBox.size;
    buttonPosition = renderBox.localToGlobal(Offset.zero);
  }

  void closeMenu() {
    _overlayEntry.remove();
    _animationController.reverse();
    isMenuOpen = !isMenuOpen;
  }

  void openMenu() {
    findButton();
    _animationController.forward();
    _overlayEntry = _overlayEntryBuilder();
    Overlay.of(context).insert(_overlayEntry);
    isMenuOpen = !isMenuOpen;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() {
          if (isMenuOpen) {
            closeMenu();
          } else {
            openMenu();
          }
        });
      },
      child: Row(
        children: [
          Container(
            key: _key,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(13.r), color: Colors.white),
            height: 50.h,
            width: 50.w,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: SvgPicture.asset(
                  widget.menuItems[selectedMenuItemIndex].imagePath),
            ),
          ),
          SizedBox(
            width: 10.w,
          ),
          Container(
            decoration: BoxDecoration(
              color: Colors.transparent,
              borderRadius: _borderRadius,
            ),
            child: Text(
              widget.menuItems[selectedMenuItemIndex].text,
              style: TextStyle(color: AppConst.text),
            ),
          ),
          SizedBox(width: 8.w),
          Icon(
            CupertinoIcons.chevron_down,
            color: AppConst.text,
            size: 15,
          ),
        ],
      ),
    );
  }

  OverlayEntry _overlayEntryBuilder() {
    return OverlayEntry(
      builder: (context) {
        return Positioned(
          top: buttonPosition.dy + buttonSize.height,
          left: buttonPosition.dx,
          width: 112.w,
          child: Material(
            color: Colors.transparent,
            child: Stack(
              children: <Widget>[
                Align(
                  alignment: Alignment.topCenter,
                  child: ClipPath(
                    clipper: ArrowClipper(),
                    child: Container(
                      width: 17,
                      height: 17,
                      color: AppConst.echangeContainer,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 15.0),
                  child: Container(
                    height: widget.menuItems.length * buttonSize.height + 10.h,
                    decoration: BoxDecoration(
                      color: AppConst.echangeContainer,
                      borderRadius: _borderRadius,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: List.generate(widget.menuItems.length, (index) {
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedMenuItemIndex =
                                  index; // Update the selected index
                            });
                            widget.onChange(index);
                            closeMenu();
                          },
                          child: Container(
                            //width: buttonSize.width,
                            height: buttonSize.height,

                            child: Padding(
                              padding: EdgeInsets.only(
                                top: 20.h,
                              ),
                              child: Row(
                                children: [
                                  SizedBox(
                                    width: 10.w,
                                  ),
                                  SvgPicture.asset(
                                    width: 20.w,
                                    height: 20.h,
                                    widget.menuItems[index].imagePath,
                                  ),
                                  SizedBox(
                                    width: 10.w,
                                  ),
                                  Text(
                                    widget.menuItems[index].text,
                                    style: TextStyle(
                                        color: AppConst.text, fontSize: 12.sp),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
