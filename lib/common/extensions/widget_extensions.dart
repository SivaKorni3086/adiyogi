import 'package:adiyogi/common/widgets/pressable.dart';
import 'package:flutter/material.dart';

extension WidgetExtension on Widget {
  Widget padAll(double pad) {
    return Padding(
      padding: EdgeInsets.all(pad),
      child: this,
    );
  }

  Widget padSymmetric({double vertical = 0, double horizontal = 0}) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: horizontal, vertical: vertical),
      child: this,
    );
  }

  Widget padHorizontal(double pad) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: pad),
      child: this,
    );
  }

  Widget padVertical(double pad) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: pad),
      child: this,
    );
  }

  Widget marginHorizontal(double margin) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: margin),
      child: this,
    );
  }

  Widget marginVertical(double margin) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: margin),
      child: this,
    );
  }

  Widget marginAll(double margin) {
    return Container(
      margin: EdgeInsets.all(margin),
      child: this,
    );
  }

  Widget marginSymmetric({double vertical = 0, double horizontal = 0}) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: horizontal, vertical: vertical),
      child: this,
    );
  }

  Widget expand([int flex = 1]) {
    return Expanded(
      flex: flex,
      child: this,
    );
  }

  Widget padOnly({
    double left = 0,
    double right = 0,
    double top = 0,
    double bottom = 0,
  }) {
    return Padding(
      padding: EdgeInsets.only(
        left: left,
        right: right,
        top: top,
        bottom: bottom,
      ),
      child: this,
    );
  }

  Widget marginOnly({
    double left = 0,
    double right = 0,
    double top = 0,
    double bottom = 0,
  }) {
    return Container(
      margin: EdgeInsets.only(
        left: left,
        right: right,
        top: top,
        bottom: bottom,
      ),
      child: this,
    );
  }

  Widget toPressable<T extends Object?>(T Function() onPressed,
      {HitTestBehavior gestureBehavior = HitTestBehavior.opaque}) {
    return SPressable(
      onPressed: onPressed,
      gestureBehavior: gestureBehavior,
      child: this,
    );
  }

  Widget center() {
    return Center(
      child: this,
    );
  }
}

extension ColumnExtension on Column {
  @Deprecated('Use "spacing" param in Row/Column for this functionality')
  Column gap(double gap) {
    return Column(
      crossAxisAlignment: crossAxisAlignment,
      key: key,
      mainAxisAlignment: mainAxisAlignment,
      mainAxisSize: mainAxisSize,
      textBaseline: textBaseline,
      verticalDirection: verticalDirection,
      textDirection: textDirection,
      children: List.generate(children.length * 2 - 1, (index) {
        if (index.isEven) {
          return children[index ~/ 2];
        } else {
          return SizedBox(height: gap);
        }
      }),
    );
  }
}

extension RowExtension on Row {
  @Deprecated('Use "spacing" param in Row/Column for this functionality')
  Row gap(double gap) {
    return Row(
      crossAxisAlignment: crossAxisAlignment,
      key: key,
      mainAxisAlignment: mainAxisAlignment,
      mainAxisSize: mainAxisSize,
      textBaseline: textBaseline,
      verticalDirection: verticalDirection,
      textDirection: textDirection,
      children: List.generate(children.length * 2 - 1, (index) {
        if (index.isEven) {
          return children[index ~/ 2];
        } else {
          return SizedBox(width: gap);
        }
      }),
    );
  }
}
