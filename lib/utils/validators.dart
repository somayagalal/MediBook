// Each function checks one field.
// It returns null when the value is valid, otherwise the error message.
import'../variant.dart';
String? validatePatientName(String? v) {
  if (v == null || v.trim().isEmpty) {
    return 'Enter the patient name';
  }
  return null;
}

String? validatePhone(String? v) {
  if (v == null || v.trim().isEmpty) {
    return 'Enter a phone number';
  }
  final phone = v.trim();

  if (!phone.startsWith(phonePrefix)) {
    return 'Phone must start with $phonePrefix';
  }
  if (phone.length != 11 || int.tryParse(phone) == null) {
    return 'Phone must be 11 digits';
  }
  return null;
}

String? validateDate(String? v) {
  if (v == null || v.trim().isEmpty) {
    return 'Choose a date';
  }
  return null;
}

String? validateTime(String? v) {
  if (v == null || v.trim().isEmpty) {
    return 'Choose a time';
  }
  return null;
}
