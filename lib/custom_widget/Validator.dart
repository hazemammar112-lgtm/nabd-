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
  if (value == null) {
    return " Please enter a Date of birth";
  }
  final time = int.tryParse(value);

  if (time == null) {
    return " Please enter a Date of birth";
  }

  if (time > 15 && time < 0) {
    return " Please enter a Date of birth";
  }

  return null;
}
