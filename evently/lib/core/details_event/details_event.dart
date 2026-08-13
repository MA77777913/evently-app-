import 'package:evently/core/edit_event/edit_events.dart';
import 'package:evently/models/even_model.dart';
import 'package:evently/provider/logic_event_provider.dart';
import 'package:evently/utlis/app_assets.dart';
import 'package:evently/utlis/app_color.dart';
import 'package:evently/utlis/app_text_style.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class DetailsEvent extends StatefulWidget {
  final EvenModel? event;

  const DetailsEvent({super.key, this.event});

  @override
  State<DetailsEvent> createState() => _DetailsEventState();
}

class _DetailsEventState extends State<DetailsEvent> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundColor,
        title: Text("Event details"),
        centerTitle: true,
        actions: [
          Container(
            child: IconButton(
              onPressed: () {
                if (widget.event == null) return;
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) {
                      return EditEvents(event: widget.event!);
                    },
                  ),
                );
              },
              icon: SvgPicture.asset(AppAssets.backIcon),
            ),
          ),
          Container(
            padding: EdgeInsets.only(right: 20),
            child: IconButton(
              onPressed: () {
                _daletEvent();
              },
              icon: SvgPicture.asset(AppAssets.daletIcon),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Container(
              width: double.infinity,
              height: 220,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),

              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.asset(
                  widget.event!.imagePath,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(height: 20),
            _titleEvent(),
            SizedBox(height: 20),
            _RowDate(widget.event!),
            SizedBox(height: 20),
            Text("Description", style: AppTextStyle.lightHeader),
            SizedBox(height: 20),
            _descriptionEvent(),
          ],
        ),
      ),
    );
  }

  Widget _titleEvent() {
    return Text(widget.event!.title, style: AppTextStyle.lightHeader);
  }

  Widget _descriptionEvent() {
    return Container(
      padding: EdgeInsets.all(20),
      width: double.infinity,
      height: 200,
      child: Text(
        widget.event!.description,
        style: TextStyle(color: Colors.black, fontSize: 16),
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.all(Radius.circular(20)),
      ),
    );
  }

  Widget _RowDate(EvenModel event) {

    return Container(
      width: double.infinity,
      height: 76,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.lightOnPrimary,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SvgPicture.asset(AppAssets.date),

          const SizedBox(width: 12),

          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                DateFormat("d MMM").format(event.dateTime),
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 4),

              Text(
                DateFormat("hh:mm a").format(event.dateTime),
                style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _daletEvent() async {
    try {
      if (widget.event?.id == null) return;

      await context.read<EventProvider>().daletEvent(widget.event!.id!);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Event daleted successfully")),
      );
      Navigator.pop(context);
    } catch (e) {
      print(e);
    }
  }
}
