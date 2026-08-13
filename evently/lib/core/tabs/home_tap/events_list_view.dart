import 'package:flutter/material.dart';
import '../../../models/even_model.dart';
import '../../details_event/details_event.dart';
import 'event_itme.dart';

class EventsListView extends StatelessWidget {
  const EventsListView({
    super.key,
    required this.event,
    this.emptyStateImage,
  });

  final List<EvenModel> event;
  final String? emptyStateImage;

  @override
  Widget build(BuildContext context) {
    if (event.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (emptyStateImage != null && emptyStateImage!.isNotEmpty)
              Image.asset(
                emptyStateImage!,
                height: 180,
              ),
            const SizedBox(height: 16),
            const Text("لا يوجد أحداث في هذا القسم"),
          ],
        ),
      );
    }

    return ListView.separated(
      itemBuilder: (context, index) {
        final currentEvent = event[index];

        return EventItem(
          events: currentEvent,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => DetailsEvent(
                  event: currentEvent,
                ),
              ),
            );
          },
        );
      },
      separatorBuilder: (context, index) {
        return const SizedBox(height: 16);
      },
      padding: const EdgeInsets.all(16),
      itemCount: event.length,
    );
  }
}