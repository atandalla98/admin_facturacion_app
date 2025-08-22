// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
// class SpinKitDashboard extends StatefulWidget {
//   const SpinKitDashboard({super.key});

//   @override
//   State<SpinKitDashboard> createState() => _SpinKitDashboardState();
// }

// class _SpinKitDashboardState extends State<SpinKitDashboard> {
//   @override
//   Widget build(BuildContext context) {
//     return DefaultTabController(
//       length: 8,
//       child: Scaffold(
//         appBar: AppBar(
//            flexibleSpace: Container(
//             decoration: BoxDecoration(
//           gradient: LinearGradient(
//               begin: Alignment.topLeft,
//               end: Alignment.topRight,
//               colors: [Color(0XFF2c3e50), Color(0XFF3498db)]),
//         )),
//           bottom: TabBar(
//             isScrollable: true,
//             tabs: [
//               Tab(icon: Text('Demo')),
//               Tab(icon: Text('DualRing')),
//               Tab(icon: Text('FadeFour')),
//               Tab(icon: Text('CubeGrid')),
//               Tab(icon: Text('PouringHourGlassRefined')),
//               Tab(icon: Text('FoldingCube')),
//               Tab(icon: Text('ThreeInOut')),
//               Tab(icon: Text('Ripple')),
//             ],
//           ),
//           title: Text("Spinkit Loader's"),
//         ),
//         body: TabBarView(
//           children: [
//             SpinKitDemo(),
//             DualRing(),
//             FadingFour(),
//             CubeGrid(),
//             PouringHourGlassRefined(),
//             FoldingCube(),
//             ThreeInOut(),
//             Ripple(),
//           ],
//         ),
//       ),
//     );
//   }
// }

class SpinKitDemo extends StatelessWidget {
  const SpinKitDemo({
    Key? key,
    required ValueNotifier<bool> loading,
  })  : _loading = loading,
        super(key: key);

  final ValueNotifier<bool> _loading;
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: _loading,
      builder: (BuildContext context, bool value, Widget? child) {
        return SpinKitFadingCircle(
          color: Colors.white,
          size: 50.0,
        );
      },
    );
  }
}

class DualRing extends StatelessWidget {
  const DualRing({
    Key? key,
    required ValueNotifier<bool> loading,
  })  : _loading = loading,
        super(key: key);

  final ValueNotifier<bool> _loading;
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
        valueListenable: _loading,
        builder: (BuildContext context, bool value, Widget? child) {
          return SpinKitDualRing(
            color: Colors.white,
            size: 50.0,
          );
        });
  }
}

class FadingFour extends StatelessWidget {
  const FadingFour({
    Key? key,
    required ValueNotifier<bool> loading,
  })  : _loading = loading,
        super(key: key);

  final ValueNotifier<bool> _loading;
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: _loading,
      builder: (BuildContext context, bool value, Widget? child) {
        return SpinKitFadingFour(
          color: Colors.white,
          size: 50.0,
        );
      },
    );
  }
}

class CubeGrid extends StatelessWidget {
  const CubeGrid({
    Key? key,
    required ValueNotifier<bool> loading,
  })  : _loading = loading,
        super(key: key);

  final ValueNotifier<bool> _loading;
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: _loading,
      builder: (BuildContext context, bool value, Widget? child) {
        return SpinKitCubeGrid(
          color: Colors.white,
          size: 50.0,
        );
      },
    );
  }
}

class PouringHourGlassRefined extends StatelessWidget {
  const PouringHourGlassRefined({
    Key? key,
    required ValueNotifier<bool> loading,
  })  : _loading = loading,
        super(key: key);

  final ValueNotifier<bool> _loading;
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: _loading,
      builder: (BuildContext context, bool value, Widget? child) {
        return SpinKitPouringHourGlassRefined(
          color: Colors.white,
          size: 50.0,
        );
      },
    );
  }
}

class FoldingCube extends StatelessWidget {
  const FoldingCube({
    Key? key,
    required ValueNotifier<bool> loading,
  })  : _loading = loading,
        super(key: key);

  final ValueNotifier<bool> _loading;
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: _loading,
      builder: (BuildContext context, bool value, Widget? child) {
        return SpinKitFoldingCube(
          color: Colors.white,
          size: 50.0,
        );
      },
    );
  }
}

class ThreeInOut extends StatelessWidget {
  const ThreeInOut({
    Key? key,
    required ValueNotifier<bool> loading,
  })  : _loading = loading,
        super(key: key);

  final ValueNotifier<bool> _loading;
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: _loading,
      builder: (BuildContext context, bool value, Widget? child) {
        return SpinKitThreeInOut(
          color: Colors.white,
          size: 50.0,
        );
      },
    );
  }
}

class Ripple extends StatelessWidget {
  const Ripple({
    Key? key,
    required ValueNotifier<bool> loading,
  })  : _loading = loading,
        super(key: key);

  final ValueNotifier<bool> _loading;
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: _loading,
      builder: (BuildContext context, bool value, Widget? child) {
        return SpinKitRipple(
          color: Colors.white,
          size: 50.0,
        );
      },
    );
  }
}

class Wave extends StatelessWidget {
  const Wave({
    Key? key,
    required ValueNotifier<bool> loading,
  })  : _loading = loading,
        super(key: key);

  final ValueNotifier<bool> _loading;
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: _loading,
      builder: (BuildContext context, bool value, Widget? child) {
        return SpinKitWave(
          color: Colors.white,
          size: 50.0,
        );
      },
    );
  }
}

class DancingSquare extends StatelessWidget {
  const DancingSquare({
    Key? key,
    required ValueNotifier<bool> loading,
  })  : _loading = loading,
        super(key: key);

  final ValueNotifier<bool> _loading;
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: _loading,
      builder: (BuildContext context, bool value, Widget? child) {
        return SpinKitDancingSquare(
          color:Color.fromARGB(255, 255, 255, 255),
          size: 70.0,
        );
      },
    );
  }
}
class HourGlass extends StatelessWidget {
  const HourGlass({
    Key? key,
    required ValueNotifier<bool> loading,
  })  : _loading = loading,
        super(key: key);

  final ValueNotifier<bool> _loading;
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: _loading,
      builder: (BuildContext context, bool value, Widget? child) {
        return SpinKitHourGlass(
          color: Colors.white,
          size: 50.0,
        );
      },
    );
  }
}

class FadingGrid extends StatelessWidget {
  const FadingGrid({
    Key? key,
    required ValueNotifier<bool> loading,
  })  : _loading = loading,
        super(key: key);

  final ValueNotifier<bool> _loading;
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: _loading,
      builder: (BuildContext context, bool value, Widget? child) {
        return SpinKitFadingGrid(
          color: Colors.white,
          size: 50.0,
        );
      },
    );
  }
}
class Palse extends StatelessWidget {
  const Palse({
    Key? key,
    required ValueNotifier<bool> loading,
  })  : _loading = loading,
        super(key: key);

  final ValueNotifier<bool> _loading;
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: _loading,
      builder: (BuildContext context, bool value, Widget? child) {
        return SpinKitPulse(
          color: Colors.white,
          size: 50.0,
        );
      },
    );
  }
}
class RotatingPlain extends StatelessWidget {
  const RotatingPlain({
    Key? key,
    required ValueNotifier<bool> loading,
  })  : _loading = loading,
        super(key: key);

  final ValueNotifier<bool> _loading;
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: _loading,
      builder: (BuildContext context, bool value, Widget? child) {
        return SpinKitRotatingPlain(
          color: Colors.white,
          size: 50.0,
        );
      },
    );
  }
}
class SpinningLines extends StatelessWidget {
  const SpinningLines({
    Key? key,
    required ValueNotifier<bool> loading,
  })  : _loading = loading,
        super(key: key);

  final ValueNotifier<bool> _loading;
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: _loading,
      builder: (BuildContext context, bool value, Widget? child) {
        return SpinKitSpinningLines(
          color: Colors.white,
          size: 50.0,
        );
      },
    );
  }
}