class CalculatorLogic {
  String _current = '0';
  String _operator = '';
  double _firstNumber = 0;
  bool _shouldResetDisplay = false;

  String get display => _current;

  void input(String value) {
    if (_isNumber(value) || value == '.') {
      _inputNumber(value);
    } else if (_isOperator(value)) {
      _setOperator(value);
    } else if (value == '=') {
      _calculate();
    } else if (value == 'C') {
      clear();
    } else if (value == '+/-') {
      toggleSign();
    } else if (value == '%') {
      percent();
    } else if (value == '⌫') {
      backspace();
    }
  }

  bool _isNumber(String value) {
    return int.tryParse(value) != null;
  }

  bool _isOperator(String value) {
    return value == '+' || value == '-' || value == '×' || value == '÷';
  }

  void _inputNumber(String value) {
    if (_shouldResetDisplay) {
      _current = '0';
      _shouldResetDisplay = false;
    }

    if (value == '.') {
      if (_current.contains('.')) return;
      _current += '.';
      return;
    }

    if (_current == '0') {
      _current = value;
    } else {
      _current += value;
    }
  }

  void _setOperator(String op) {
    _firstNumber = double.tryParse(_current) ?? 0;
    _operator = op;
    _shouldResetDisplay = true;
  }

  void _calculate() {
    if (_operator.isEmpty) return;

    double secondNumber = double.tryParse(_current) ?? 0;
    double result = 0;

    switch (_operator) {
      case '+':
        result = _firstNumber + secondNumber;
        break;
      case '-':
        result = _firstNumber - secondNumber;
        break;
      case '×':
        result = _firstNumber * secondNumber;
        break;
      case '÷':
        if (secondNumber == 0) {
          _current = 'Error';
          _operator = '';
          return;
        }
        result = _firstNumber / secondNumber;
        break;
    }

    if (result % 1 == 0) {
      _current = result.toInt().toString();
    } else {
      _current = result.toString();
    }

    _operator = '';
    _shouldResetDisplay = true;
  }

  void clear() {
    _current = '0';
    _operator = '';
    _firstNumber = 0;
    _shouldResetDisplay = false;
  }

  void toggleSign() {
    if (_current == '0' || _current == 'Error') return;

    double number = double.tryParse(_current) ?? 0;
    number = -number;

    if (number % 1 == 0) {
      _current = number.toInt().toString();
    } else {
      _current = number.toString();
    }
  }

  void percent() {
    if (_current == 'Error') return;

    double number = double.tryParse(_current) ?? 0;
    number = number / 100;

    if (number % 1 == 0) {
      _current = number.toInt().toString();
    } else {
      _current = number.toString();
    }
  }

  void backspace() {
    if (_current == 'Error') {
      clear();
      return;
    }

    if (_current.length > 1) {
      _current = _current.substring(0, _current.length - 1);
    } else {
      _current = '0';
    }
  }
}