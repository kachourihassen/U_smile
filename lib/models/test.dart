import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:usmile/pages/menu_widget/side_menu/navigation_drawer_widget.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: ScrollAnimationDemo(),
    );
  }
}

bool _showContainer = true;

class ScrollAnimationDemo extends StatefulWidget {
  @override
  _ScrollAnimationDemoState createState() => _ScrollAnimationDemoState();
}

class _ScrollAnimationDemoState extends State<ScrollAnimationDemo> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      drawer: NavigationDrawerWidget(),
      extendBodyBehindAppBar: true,
      drawerEnableOpenDragGesture: false,
      drawerEdgeDragWidth: 0,
      drawerDragStartBehavior: DragStartBehavior.start,
      endDrawerEnableOpenDragGesture: false,
      body: NotificationListener<ScrollNotification>(
        onNotification: (notification) {
          if (notification is ScrollUpdateNotification) {
            setState(() {
              _showContainer = !_showContainer;
            });
          }
          return true;
        },
        child: CustomScrollView(
          slivers: [
            _showContainer
                ? SliverAppBar(
                    title: Text('Scroll Animation Demo first'),
                    expandedHeight: 200.0,
                    flexibleSpace: FlexibleSpaceBar(
                      background: Image.network(
                        'https://via.placeholder.com/500x200',
                        fit: BoxFit.cover,
                      ),
                    ),
                  )
                : SliverAppBar(
                    title: Text('Scroll Animation Demo second'),
                    expandedHeight: 200.0,
                    flexibleSpace: FlexibleSpaceBar(
                      background: Image.network(
                        'https://via.placeholder.com/500x200',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  return AnimatedContainer(
                    duration: Duration(milliseconds: 500),
                    color: _showContainer ? Colors.blue : Colors.red,
                    child: _showContainer
                        ? Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'Column Child 1',
                                  style: TextStyle(color: Colors.white),
                                ),
                                Text(
                                  'Column Child 2',
                                  style: TextStyle(color: Colors.white),
                                ),
                                Text(
                                  'Column Child 3',
                                  style: TextStyle(color: Colors.white),
                                ),
                              ],
                            ),
                          )
                        : Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'Column Child 4',
                                style: TextStyle(color: Colors.white),
                              ),
                              Text(
                                'Column Child 5',
                                style: TextStyle(color: Colors.white),
                              ),
                              Text(
                                'Column Child 6',
                                style: TextStyle(color: Colors.white),
                              ),
                            ],
                          ),
                  );
                },
                childCount: 1,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
