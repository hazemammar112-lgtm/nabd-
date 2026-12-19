String? valitadeWeight(String? value) {
  if (value == null || value.trim().isEmpty) {
    return "Please enter a weight";
  }
  final widget = double.tryParse(value);
  if (widget == null) {
    return " Please enter a weight";
  }
  if (widget <= 0) {
    return "Weight must be greater than zero";
  }

  return null;
}

String? valitadetime(String? value) {
  if (value == null || value.isEmpty) {
    return " Please enter a Date of birth";
  }
  final time = value.split('/');

  if (time.length != 3) {
    return "Use this format: 14 / 03 / 2001";
  }

  final day = int.tryParse(time[0].trim());
  final month = int.tryParse(time[1].trim());
  final year = int.tryParse(time[2].trim());

  if (day == null || month == null || year == null) {
    return "Please enter a valid date";
  }

  if (day < 1 || day > 31 || month < 1 || month > 12) {
    return "Please enter a valid date";
  }

  return null;
}
