import 'package:flutter/material.dart';

class BusPage extends StatefulWidget {
  const BusPage({super.key});

  @override
  State<BusPage> createState() => _BusPageState();
}

class _BusPageState extends State<BusPage> {
  late PageController _pageController;
  int _currentStep = 0;
  int _selectedTickets = 1;
  String _selectedPayment = 'wallet';

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextStep() {
    if (_currentStep < 3) {
      _pageController.animateToPage(
        _currentStep + 1,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _previousStep() {
    if (_currentStep > 0) {
      _pageController.animateToPage(
        _currentStep - 1,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pageController,
        physics: const NeverScrollableScrollPhysics(),
        onPageChanged: (index) {
          setState(() {
            _currentStep = index;
          });
        },
        children: [
          SelectTicketsScreen(
            title: 'Bus',
            selectedTickets: _selectedTickets,
            onTicketsChanged: (value) {
              _selectedTickets = value;
            },
            onNext: _nextStep,
            onBack: () => Navigator.pop(context),
          ),
          SelectPaymentScreen(
            title: 'Bus',
            selectedPayment: _selectedPayment,
            onPaymentChanged: (value) {
              _selectedPayment = value;
            },
            onNext: _nextStep,
            onBack: _previousStep,
            ticketCount: _selectedTickets,
            onPaymentMethodSelected: (method) {
              if (method == 'card') {
                // Mostrar pantalla de tarjeta
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => CreditCardScreen(
                      onCardVerified: () {
                        _nextStep();
                        Navigator.pop(context);
                      },
                    ),
                  ),
                );
              } else {
                _nextStep();
              }
            },
          ),
          QrCodeScreen(
            title: 'Bus',
            ticketCount: _selectedTickets,
            paymentMethod: _selectedPayment,
            onContinue: _nextStep,
            onBack: _previousStep,
          ),
          TicketConfirmationScreen(
            title: 'Bus',
            ticketCount: _selectedTickets,
            onBack: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }
}

class MetroPage extends StatefulWidget {
  const MetroPage({super.key});

  @override
  State<MetroPage> createState() => _MetroPageState();
}

class _MetroPageState extends State<MetroPage> {
  late PageController _pageController;
  int _currentStep = 0;
  int _selectedTickets = 1;
  String _selectedPayment = 'wallet';

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextStep() {
    if (_currentStep < 3) {
      _pageController.animateToPage(
        _currentStep + 1,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _previousStep() {
    if (_currentStep > 0) {
      _pageController.animateToPage(
        _currentStep - 1,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pageController,
        physics: const NeverScrollableScrollPhysics(),
        onPageChanged: (index) {
          setState(() {
            _currentStep = index;
          });
        },
        children: [
          SelectTicketsScreen(
            title: 'Metro',
            selectedTickets: _selectedTickets,
            onTicketsChanged: (value) {
              _selectedTickets = value;
            },
            onNext: _nextStep,
            onBack: () => Navigator.pop(context),
          ),
          SelectPaymentScreen(
            title: 'Metro',
            selectedPayment: _selectedPayment,
            onPaymentChanged: (value) {
              _selectedPayment = value;
            },
            onNext: _nextStep,
            onBack: _previousStep,
            ticketCount: _selectedTickets,
            onPaymentMethodSelected: (method) {
              if (method == 'card') {
                // Mostrar pantalla de tarjeta
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => CreditCardScreen(
                      onCardVerified: () {
                        _nextStep();
                        Navigator.pop(context);
                      },
                    ),
                  ),
                );
              } else {
                _nextStep();
              }
            },
          ),
          QrCodeScreen(
            title: 'Metro',
            ticketCount: _selectedTickets,
            paymentMethod: _selectedPayment,
            onContinue: _nextStep,
            onBack: _previousStep,
          ),
          TicketConfirmationScreen(
            title: 'Metro',
            ticketCount: _selectedTickets,
            onBack: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }
}

class SelectTicketsScreen extends StatefulWidget {
  final String title;
  final int selectedTickets;
  final Function(int) onTicketsChanged;
  final VoidCallback onNext;
  final VoidCallback onBack;

  const SelectTicketsScreen({
    super.key,
    required this.title,
    required this.selectedTickets,
    required this.onTicketsChanged,
    required this.onNext,
    required this.onBack,
  });

  @override
  State<SelectTicketsScreen> createState() => _SelectTicketsScreenState();
}

class _SelectTicketsScreenState extends State<SelectTicketsScreen> {
  late int _tickets;

  @override
  void initState() {
    super.initState();
    _tickets = widget.selectedTickets;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: widget.onBack,
          icon: const Icon(Icons.arrow_back),
        ),
        title: Text('${widget.title} Tickets'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                '¿Cuántos boletos necesitas?',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 32),
              Center(
                child: Column(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
                        borderRadius: BorderRadius.circular(16),
                      ),
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          Text(
                            '$_tickets',
                            style: const TextStyle(
                              fontSize: 64,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF2563EB),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '${_tickets == 1 ? 'Ticket' : 'Tickets'}',
                            style: const TextStyle(
                              fontSize: 18,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 32),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _QuantityButton(
                          icon: Icons.remove,
                          onPressed: () {
                            if (_tickets > 1) {
                              setState(() {
                                _tickets--;
                                widget.onTicketsChanged(_tickets);
                              });
                            }
                          },
                        ),
                        const SizedBox(width: 32),
                        _QuantityButton(
                          icon: Icons.add,
                          onPressed: () {
                            if (_tickets < 10) {
                              setState(() {
                                _tickets++;
                                widget.onTicketsChanged(_tickets);
                              });
                            }
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: widget.onNext,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2563EB),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(50),
                    ),
                  ),
                  child: const Text(
                    'Continue',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SelectPaymentScreen extends StatefulWidget {
  final String title;
  final String selectedPayment;
  final Function(String) onPaymentChanged;
  final VoidCallback onNext;
  final VoidCallback onBack;
  final int ticketCount;
  final Function(String) onPaymentMethodSelected;

  const SelectPaymentScreen({
    super.key,
    required this.title,
    required this.selectedPayment,
    required this.onPaymentChanged,
    required this.onNext,
    required this.onBack,
    required this.ticketCount,
    required this.onPaymentMethodSelected,
  });

  @override
  State<SelectPaymentScreen> createState() => _SelectPaymentScreenState();
}

class _SelectPaymentScreenState extends State<SelectPaymentScreen> {
  late String _selectedPayment;
  late int _totalPrice;

  @override
  void initState() {
    super.initState();
    _selectedPayment = widget.selectedPayment;
    _totalPrice = widget.ticketCount * 50; // 50 per ticket
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: widget.onBack,
          icon: const Icon(Icons.arrow_back),
        ),
        title: Text('${widget.title} Payment'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${widget.ticketCount} ${widget.ticketCount == 1 ? 'Boleto' : 'Boletos'} × \$50 MXN = \$${_totalPrice} MXN',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'Select Payment Method',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              _PaymentOption(
                title: 'Mi Cartera',
                subtitle: '\$5,000.00 MXN',
                icon: Icons.account_balance_wallet,
                value: 'wallet',
                isSelected: _selectedPayment == 'wallet',
                onTap: () {
                  setState(() {
                    _selectedPayment = 'wallet';
                    widget.onPaymentChanged('wallet');
                  });
                },
              ),
              const SizedBox(height: 12),
              _PaymentOption(
                title: 'Añadir Saldo',
                subtitle: 'Recarga tu cartera',
                icon: Icons.add_circle_outline,
                value: 'topup',
                isSelected: _selectedPayment == 'topup',
                onTap: () {
                  setState(() {
                    _selectedPayment = 'topup';
                    widget.onPaymentChanged('topup');
                  });
                },
              ),
              const SizedBox(height: 12),
              _PaymentOption(
                title: 'Tarjeta de Débito',
                subtitle: 'Visa/Mastercard',
                icon: Icons.credit_card,
                value: 'card',
                isSelected: _selectedPayment == 'card',
                onTap: () {
                  setState(() {
                    _selectedPayment = 'card';
                    widget.onPaymentChanged('card');
                  });
                },
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    widget.onPaymentMethodSelected(_selectedPayment);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2563EB),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(50),
                    ),
                  ),
                  child: const Text(
                    'Continue to Payment',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CreditCardScreen extends StatefulWidget {
  final VoidCallback onCardVerified;

  const CreditCardScreen({
    super.key,
    required this.onCardVerified,
  });

  @override
  State<CreditCardScreen> createState() => _CreditCardScreenState();
}

class _CreditCardScreenState extends State<CreditCardScreen> {
  final _cardNumberController = TextEditingController();
  final _cardHolderController = TextEditingController();
  final _expiryController = TextEditingController();
  final _cvvController = TextEditingController();
  bool _isProcessing = false;
  String? _errorMessage;

  @override
  void dispose() {
    _cardNumberController.dispose();
    _cardHolderController.dispose();
    _expiryController.dispose();
    _cvvController.dispose();
    super.dispose();
  }

  bool _validateCardNumber(String cardNumber) {
    // Luhn algorithm
    cardNumber = cardNumber.replaceAll(' ', '');
    if (cardNumber.length < 13 || cardNumber.length > 19) return false;

    int sum = 0;
    bool isEven = false;

    for (int i = cardNumber.length - 1; i >= 0; i--) {
      int digit = int.parse(cardNumber[i]);

      if (isEven) {
        digit *= 2;
        if (digit > 9) {
          digit -= 9;
        }
      }

      sum += digit;
      isEven = !isEven;
    }

    return sum % 10 == 0;
  }

  bool _validateExpiry(String expiry) {
    if (!expiry.contains('/')) return false;
    final parts = expiry.split('/');
    if (parts.length != 2) return false;

    try {
      final month = int.parse(parts[0]);
      final year = int.parse(parts[1]);

      if (month < 1 || month > 12) return false;
      // Allow years from 2024 (24) to 2099 (99)
      if (year < 24 || year > 99) return false;

      return true;
    } catch (e) {
      return false;
    }
  }

  void _submitCard() {
    setState(() {
      _errorMessage = null;
    });

    // Validations
    if (_cardNumberController.text.isEmpty) {
      setState(() {
        _errorMessage = 'Please enter card number';
      });
      return;
    }

    if (!_validateCardNumber(_cardNumberController.text)) {
      setState(() {
        _errorMessage = 'Invalid card number';
      });
      return;
    }

    if (_cardHolderController.text.isEmpty) {
      setState(() {
        _errorMessage = 'Please enter cardholder name';
      });
      return;
    }

    if (_expiryController.text.isEmpty) {
      setState(() {
        _errorMessage = 'Please enter expiry date (MM/YY)';
      });
      return;
    }

    if (!_validateExpiry(_expiryController.text)) {
      setState(() {
        _errorMessage = 'Invalid expiry date';
      });
      return;
    }

    if (_cvvController.text.isEmpty || _cvvController.text.length != 3) {
      setState(() {
        _errorMessage = 'Invalid CVV';
      });
      return;
    }

    // Process payment
    setState(() {
      _isProcessing = true;
    });

    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        widget.onCardVerified();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back),
        ),
        title: const Text('Detalles de Tarjeta'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (_errorMessage != null)
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.red[100],
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.error, color: Colors.red[700]),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  _errorMessage!,
                                  style: TextStyle(
                                    color: Colors.red[700],
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      if (_errorMessage != null) const SizedBox(height: 16),
                      const Text(
                        'Card Number',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: _cardNumberController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          hintText: 'Número de Tarjeta',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                        ),
                        onChanged: (value) {
                          // Format with spaces
                          final cleaned = value.replaceAll(' ', '');
                          if (cleaned.length <= 16) {
                            final formatted = cleaned.replaceAllMapped(
                              RegExp(r'.{1,4}'),
                              (match) => '${match.group(0)} ',
                            );
                            _cardNumberController.value = TextEditingValue(
                              text: formatted.trim(),
                              selection: TextSelection.fromPosition(
                                TextPosition(offset: formatted.length - 1),
                              ),
                            );
                          }
                        },
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'Card Holder Name',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: _cardHolderController,
                        decoration: InputDecoration(
                          hintText: 'Nombre del Titular',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Expiry Date',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                TextField(
                                  controller: _expiryController,
                                  keyboardType: TextInputType.number,
                                  decoration: InputDecoration(
                                    hintText: 'MM/YY',
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    contentPadding:
                                        const EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 12,
                                    ),
                                  ),
                                  onChanged: (value) {
                                    if (value.length == 2 &&
                                        !value.contains('/')) {
                                      _expiryController.text = '${value[0]}${value[1]}/';
                                      _expiryController.selection =
                                          TextSelection.fromPosition(
                                        TextPosition(offset: 3),
                                      );
                                    }
                                  },
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'CVV',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                TextField(
                                  controller: _cvvController,
                                  keyboardType: TextInputType.number,
                                  maxLength: 3,
                                  obscureText: true,
                                  decoration: InputDecoration(
                                    hintText: '123',
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    contentPadding:
                                        const EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 12,
                                    ),
                                    counterText: '',
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _isProcessing ? null : _submitCard,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2563EB),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(50),
                    ),
                  ),
                  child: _isProcessing
                      ? const SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(
                            valueColor:
                                AlwaysStoppedAnimation<Color>(Colors.white),
                            strokeWidth: 2,
                          ),
                        )
                      : const Text(
                          'Verify Card',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class QrCodeScreen extends StatelessWidget {
  final String title;
  final int ticketCount;
  final String paymentMethod;
  final VoidCallback onContinue;
  final VoidCallback onBack;

  const QrCodeScreen({
    super.key,
    required this.title,
    required this.ticketCount,
    required this.paymentMethod,
    required this.onContinue,
    required this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    final totalPrice = ticketCount * 50;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: onBack,
          icon: const Icon(Icons.arrow_back),
        ),
        title: Text('$title QR Code'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                children: [
                  const Text(
                    'Scan this QR code at the gate',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 32),
                  Container(
                    width: 250,
                    height: 250,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Colors.grey[300]!,
                        width: 2,
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Container(
                      margin: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
                      ),
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.qr_code_2,
                              size: 100,
                              color: Colors.grey[400],
                            ),
                            const SizedBox(height: 12),
                            Text(
                              'QR-${DateTime.now().millisecondsSinceEpoch}',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey[500],
                                fontFamily: 'monospace',
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('Número de Boletos'),
                            Text(
                              '$ticketCount',
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('Precio Total'),
                            Text(
                              '\$${totalPrice} MXN',
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('Método de Pago'),
                            Text(
                              paymentMethod.toUpperCase(),
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: onContinue,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2563EB),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(50),
                    ),
                  ),
                  child: const Text(
                    'Listo',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class TicketConfirmationScreen extends StatelessWidget {
  final String title;
  final int ticketCount;
  final VoidCallback onBack;

  const TicketConfirmationScreen({
    super.key,
    required this.title,
    required this.ticketCount,
    required this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    final totalPrice = ticketCount * 50;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: onBack,
          icon: const Icon(Icons.close),
        ),
        title: Text('$title Tickets'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                children: [
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.green[100],
                    ),
                    child: const Icon(
                      Icons.check_circle,
                      size: 60,
                      color: Colors.green,
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    '¡Pago Exitoso!',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Your $title tickets are ready',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 32),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('Boletos'),
                            Text(
                              '$ticketCount',
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('Monto Total'),
                            Text(
                              '\$${totalPrice} MXN',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('ID de Reserva'),
                            Text(
                              '#${DateTime.now().millisecondsSinceEpoch}',
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: onBack,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2563EB),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(50),
                    ),
                  ),
                  child: const Text(
                    'Volver al Inicio',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _QuantityButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;

  const _QuantityButton({
    required this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: const Color(0xFF2563EB),
        ),
        child: Icon(
          icon,
          color: Colors.white,
          size: 28,
        ),
      ),
    );
  }
}

class _PaymentOption extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final String value;
  final bool isSelected;
  final VoidCallback onTap;

  const _PaymentOption({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.value,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          border: Border.all(
            color: isSelected ? const Color(0xFF2563EB) : Colors.grey[300]!,
            width: 2,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.grey[600]),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  ),
                ],
              ),
            ),
            Radio<bool>(
              value: true,
              groupValue: isSelected,
              onChanged: (_) => onTap(),
            ),
          ],
        ),
      ),
    );
  }
}

