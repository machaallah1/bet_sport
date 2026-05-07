import 'package:flutter/material.dart';

enum TransactionType {
  depot,
  retrait,
  pari,
  gain,
}

extension TransactionTypeExtension on TransactionType {
  String get label {
    switch (this) {
      case TransactionType.depot:
        return 'Dépôt';
      case TransactionType.retrait:
        return 'Retrait';
      case TransactionType.pari:
        return 'Pari';
      case TransactionType.gain:
        return 'Gain';
    }
  }

  String get icone {
    switch (this) {
      case TransactionType.depot:
        return '💰';
      case TransactionType.retrait:
        return '🏧';
      case TransactionType.pari:
        return '🎫';
      case TransactionType.gain:
        return '🏆';
    }
  }
}

class Transaction {
  final String id;
  final TransactionType type;
  final double montant;
  final DateTime date;
  final String description;

  Transaction({
    required this.id,
    required this.type,
    required this.montant,
    required this.date,
    required this.description,
  });
}

class WalletProvider with ChangeNotifier {
  double _solde = 25000.0;
  final List<Transaction> _transactions = [
    Transaction(
      id: 'tx_1',
      type: TransactionType.depot,
      montant: 10000,
      date: DateTime.now().subtract(const Duration(days: 5)),
      description: 'Dépôt initial',
    ),
    Transaction(
      id: 'tx_2',
      type: TransactionType.gain,
      montant: 8500,
      date: DateTime.now().subtract(const Duration(days: 3)),
      description: 'Gain - PSG vs OM',
    ),
    Transaction(
      id: 'tx_3',
      type: TransactionType.pari,
      montant: -2000,
      date: DateTime.now().subtract(const Duration(days: 2)),
      description: 'Pari combiné x3',
    ),
    Transaction(
      id: 'tx_4',
      type: TransactionType.depot,
      montant: 5000,
      date: DateTime.now().subtract(const Duration(days: 1)),
      description: 'Dépôt Mobile Money',
    ),
    Transaction(
      id: 'tx_5',
      type: TransactionType.gain,
      montant: 3500,
      date: DateTime.now().subtract(const Duration(hours: 5)),
      description: 'Gain - Real Madrid vs Barça',
    ),
  ];

  double get solde => _solde;
  List<Transaction> get transactions => List.unmodifiable(_transactions);

  List<double> get historiquesolde {
    // Générer un historique de solde pour le graphique
    List<double> historique = [];
    double s = 15000;
    for (int i = 0; i < 7; i++) {
      s += (i % 2 == 0 ? 2000 : -1000) + (i * 500);
      historique.add(s);
    }
    historique.add(_solde);
    return historique;
  }

  void deposer(double montant) {
    _solde += montant;
    _transactions.insert(
      0,
      Transaction(
        id: 'tx_${DateTime.now().millisecondsSinceEpoch}',
        type: TransactionType.depot,
        montant: montant,
        date: DateTime.now(),
        description: 'Dépôt Mobile Money',
      ),
    );
    notifyListeners();
  }

  void retirer(double montant) {
    if (montant <= _solde) {
      _solde -= montant;
      _transactions.insert(
        0,
        Transaction(
          id: 'tx_${DateTime.now().millisecondsSinceEpoch}',
          type: TransactionType.retrait,
          montant: -montant,
          date: DateTime.now(),
          description: 'Retrait Mobile Money',
        ),
      );
      notifyListeners();
    }
  }

  bool placerPari(double montant, String description) {
    if (montant <= _solde) {
      _solde -= montant;
      _transactions.insert(
        0,
        Transaction(
          id: 'tx_${DateTime.now().millisecondsSinceEpoch}',
          type: TransactionType.pari,
          montant: -montant,
          date: DateTime.now(),
          description: description,
        ),
      );
      notifyListeners();
      return true;
    }
    return false;
  }

  void ajouterGain(double montant, String description) {
    _solde += montant;
    _transactions.insert(
      0,
      Transaction(
        id: 'tx_${DateTime.now().millisecondsSinceEpoch}',
        type: TransactionType.gain,
        montant: montant,
        date: DateTime.now(),
        description: description,
      ),
    );
    notifyListeners();
  }
}
