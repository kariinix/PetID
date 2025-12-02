typedef FieldValidator = String? Function(String? value);

FieldValidator combineValidators(List<FieldValidator> validators) {
  return (value) {
    for (final v in validators) {
      final res = v(value);
      if (res != null) return res;
    }
    return null;
  };
}

class Validators {
  static FieldValidator required([String message = 'Це поле є обовʼязковим']) {
    return (value) {
      if (value == null || value.trim().isEmpty) {
        return message;
      }
      return null;
    };
  }

  static FieldValidator email([
    String message = 'Введи коректну електронну пошту',
  ]) {
    final regex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

    return (value) {
      final v = value?.trim() ?? '';
      if (v.isEmpty) return null;
      if (!regex.hasMatch(v)) return message;
      return null;
    };
  }

  static FieldValidator password([
    int minLength = 6,
    String message = 'Пароль занадто короткий',
  ]) {
    return (value) {
      final v = value ?? '';
      if (v.isEmpty) return null;
      if (v.length < minLength) {
        return '$message (мінімум $minLength символів)';
      }
      return null;
    };
  }

  static FieldValidator personName([
    String message = 'Введи коректне значення',
  ]) {
    final regex = RegExp(r'^[^\d]{2,}$');

    return (value) {
      final v = value?.trim() ?? '';
      if (v.isEmpty) return null;
      if (!regex.hasMatch(v)) return message;
      return null;
    };
  }
}
