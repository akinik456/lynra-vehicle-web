import 'package:intl/intl.dart';

class TimeHelper {
  TimeHelper._();

		static String formatDateTime(
			int? timestamp,
		) {
			if (timestamp == null) return '';

			final dt = DateTime.fromMillisecondsSinceEpoch(timestamp).toLocal();

			return DateFormat('dd.MM.yyyy HH:mm').format(dt);
		}
 
	
		static String formatOfflineSince(int? offlineSince) {
			if (offlineSince == null) return 'Offline';

			final diff = DateTime.now().difference(
				DateTime.fromMillisecondsSinceEpoch(offlineSince),
			);

			if (diff.inMinutes < 1) return 'Offline • now';
			if (diff.inHours < 1) return 'Offline • ${diff.inMinutes} min';
			if (diff.inDays < 1) return 'Offline • ${diff.inHours} h';

			return 'Offline • ${diff.inDays} d';
		}

}