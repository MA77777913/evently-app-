import 'package:evently/models/even_model.dart';
import 'package:evently/utlis/app_color.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../../provider/event_provider.dart';

class EventItem extends StatelessWidget {
  const EventItem({super.key, required this.events, this.onTap});
  final VoidCallback? onTap;
  final EvenModel events;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 203,
        padding: const EdgeInsets.all(8),
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.lightPrimary),
          image: events.imagePath.isEmpty
              ? null
              : DecorationImage(
            image: AssetImage(events.imagePath),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _DateBadge(dateTime: events.dateTime),
            _TitleBar(
              event: events,
              onFavouriteToggle: () {
                context.read<HomeProvider>().toggleFavourite(events);
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _DateBadge extends StatelessWidget {
  final DateTime dateTime;

  const _DateBadge({required this.dateTime});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Theme.of(context).colorScheme.surface,
      ),
      child: Column(
        children: [
          Text(dateTime.day.toString()),
          Text(DateFormat("MM").format(dateTime)),
        ],
      ),
    );
  }
}

class _TitleBar extends StatelessWidget {
  final EvenModel event;
  final VoidCallback onFavouriteToggle;

  const _TitleBar({
    required this.event,
    required this.onFavouriteToggle,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(8),
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: theme.colorScheme.surface,
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              event.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(width: 8),
          InkWell(
            onTap: onFavouriteToggle,
            child: Icon(
              event.isFavourite ? Icons.favorite : Icons.favorite_border,
              color: AppColors.lightPrimary,
            ),
          ),
        ],
      ),
    );
  }
}