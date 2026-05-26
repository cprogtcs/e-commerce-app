import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/routs.dart';

class AlreadyHaveAnAccount extends StatelessWidget {
  const AlreadyHaveAnAccount({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text("Already have an account?"),
    
        TextButton(
          onPressed: () {
            context.pushNamed(Routs.login);
          },
    
          child: const Text("Login"),
        ),
      ],
    );
  }
}

