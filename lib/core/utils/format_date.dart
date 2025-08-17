import 'package:intl/intl.dart';

String formattedDateByMMMMYYY(DateTime date) {
  return DateFormat("d MMM, yyyy").format(date);
}
