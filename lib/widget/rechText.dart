import 'package:flutter/material.dart';

class rechtext extends StatelessWidget {
  const rechtext({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: 'News',
            style: TextStyle(
              fontSize: 27,
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
          TextSpan(
            text: 'Cloud',
            style: TextStyle(
              fontSize: 27,
              color: const Color.fromARGB(255, 12, 178, 193),
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
