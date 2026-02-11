import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mystore/constans/Color.dart';
import 'package:intl/intl.dart'; // لتنسيق الوقت

class TimePickerField extends StatefulWidget {
  final TextEditingController textEditingController;
  final String title;
  final String hint;

  const TimePickerField({
    required this.textEditingController,
    required this.title,
    required this.hint,
    Key? key,
  }) : super(key: key);

  @override
  _TimePickerFieldState createState() => _TimePickerFieldState();
}

class _TimePickerFieldState extends State<TimePickerField> {
  Duration selectedTime = const Duration(hours: 0, minutes: 0);

  void _showTimePicker() {
    FocusScope.of(context).unfocus(); // إغلاق لوحة المفاتيح إن وُجدت

    showCupertinoModalPopup(
      context: context,
      builder: (context) => Container(
        height: 300,
        decoration: const BoxDecoration(
          color: CupertinoColors.systemBackground,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          children: [
            // شريط الأدوات أعلى الـ picker
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CupertinoButton(
                  child: const Text('Cancel'),
                  onPressed: () => Navigator.of(context).pop(),
                ),

                CupertinoButton(
                  child: const Text('Done'),
                  onPressed: () {
                    //تحويل الوقت إلى صيغة نصية
                    final formatted = _formatDuration(selectedTime);
                    widget.textEditingController.text = formatted;
                    Navigator.of(context).pop();
                  },
                ),
              ],
            ),
            Expanded(
              child: CupertinoTimerPicker(
                mode: CupertinoTimerPickerMode.hm,
                initialTimerDuration: selectedTime,
                onTimerDurationChanged: (Duration newTime) {
                  setState(() {
                    selectedTime = newTime;
                  });
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatDuration(Duration duration) {
    final now = DateTime.now();
    final time = DateTime(now.year, now.month, now.day, duration.inHours,
        duration.inMinutes.remainder(60));
    return DateFormat.jm().format(time); // مثل: 8:45 PM
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: TextFormField(
            controller: widget.textEditingController,
            readOnly: true,
            cursorColor: Colors.black,
            onTap: _showTimePicker,
            decoration: InputDecoration(
              label: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Text(widget.title),
              ),
              suffixIcon: const Icon(Icons.access_time),
              suffixIconColor: MyColors.primary,
              hintText: widget.textEditingController.text.isEmpty
                  ? widget.hint
                  : widget.textEditingController.text,
              labelStyle: TextStyle(color: MyColors.primary),
              floatingLabelBehavior: FloatingLabelBehavior.always,
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: MyColors.primary, width: 2),
                borderRadius: BorderRadius.circular(20),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ),
        ),
        const SizedBox(height: 15.0),
      ],
    );
  }
}
