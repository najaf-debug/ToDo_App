// ignore_for_file: sized_box_for_whitespace, must_be_immutable, prefer_typing_uninitialized_variables, strict_top_level_inference

import 'package:flutter/material.dart';
import 'package:todo_app/utils/buttons.dart';

class DialogeBox extends StatelessWidget {
  final controller;
  VoidCallback onSave;
  VoidCallback onCancel;

  DialogeBox({
    super.key,
    required this.controller,
    required this.onSave,
    required this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.yellow,
      content: Container(
        height: 120,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            TextField(
              controller: controller,
              // get user input
              decoration: InputDecoration(
                disabledBorder: OutlineInputBorder(),
                focusedBorder: OutlineInputBorder(),
                focusColor: Colors.yellow,
                hintText: "Add a new task",
                border: OutlineInputBorder(),
              ),
            ),
            // Buttons -> save + cancel
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                // save button
                Buttons(text: "Save", onPressed: onSave),
                SizedBox(width: 8),
                // cancel button
                Buttons(
                  text: "Cancel",
                  onPressed: () {
                    onCancel();
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
