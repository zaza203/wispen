// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wispen_database.dart';

// ignore_for_file: type=lint
class $FinanceTransactionsTable extends FinanceTransactions
    with TableInfo<$FinanceTransactionsTable, FinanceTransaction> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FinanceTransactionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _accountMeta = const VerificationMeta(
    'account',
  );
  @override
  late final GeneratedColumn<String> account = GeneratedColumn<String>(
    'account',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _currencyMeta = const VerificationMeta(
    'currency',
  );
  @override
  late final GeneratedColumn<String> currency = GeneratedColumn<String>(
    'currency',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('XAF'),
  );
  static const VerificationMeta _amountMinorMeta = const VerificationMeta(
    'amountMinor',
  );
  @override
  late final GeneratedColumn<int> amountMinor = GeneratedColumn<int>(
    'amount_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _transactionDateMeta = const VerificationMeta(
    'transactionDate',
  );
  @override
  late final GeneratedColumn<DateTime> transactionDate =
      GeneratedColumn<DateTime>(
        'transaction_date',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _paymentMethodMeta = const VerificationMeta(
    'paymentMethod',
  );
  @override
  late final GeneratedColumn<String> paymentMethod = GeneratedColumn<String>(
    'payment_method',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('Cash'),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _budgetIdMeta = const VerificationMeta(
    'budgetId',
  );
  @override
  late final GeneratedColumn<String> budgetId = GeneratedColumn<String>(
    'budget_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _attachmentMeta = const VerificationMeta(
    'attachment',
  );
  @override
  late final GeneratedColumn<Uint8List> attachment = GeneratedColumn<Uint8List>(
    'attachment',
    aliasedName,
    true,
    type: DriftSqlType.blob,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _attachmentNameMeta = const VerificationMeta(
    'attachmentName',
  );
  @override
  late final GeneratedColumn<String> attachmentName = GeneratedColumn<String>(
    'attachment_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deletedMeta = const VerificationMeta(
    'deleted',
  );
  @override
  late final GeneratedColumn<bool> deleted = GeneratedColumn<bool>(
    'deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    kind,
    description,
    source,
    category,
    account,
    currency,
    amountMinor,
    transactionDate,
    paymentMethod,
    notes,
    budgetId,
    attachment,
    attachmentName,
    deleted,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'finance_transactions';
  @override
  VerificationContext validateIntegrity(
    Insertable<FinanceTransaction> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('account')) {
      context.handle(
        _accountMeta,
        account.isAcceptableOrUnknown(data['account']!, _accountMeta),
      );
    } else if (isInserting) {
      context.missing(_accountMeta);
    }
    if (data.containsKey('currency')) {
      context.handle(
        _currencyMeta,
        currency.isAcceptableOrUnknown(data['currency']!, _currencyMeta),
      );
    }
    if (data.containsKey('amount_minor')) {
      context.handle(
        _amountMinorMeta,
        amountMinor.isAcceptableOrUnknown(
          data['amount_minor']!,
          _amountMinorMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_amountMinorMeta);
    }
    if (data.containsKey('transaction_date')) {
      context.handle(
        _transactionDateMeta,
        transactionDate.isAcceptableOrUnknown(
          data['transaction_date']!,
          _transactionDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_transactionDateMeta);
    }
    if (data.containsKey('payment_method')) {
      context.handle(
        _paymentMethodMeta,
        paymentMethod.isAcceptableOrUnknown(
          data['payment_method']!,
          _paymentMethodMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('budget_id')) {
      context.handle(
        _budgetIdMeta,
        budgetId.isAcceptableOrUnknown(data['budget_id']!, _budgetIdMeta),
      );
    }
    if (data.containsKey('attachment')) {
      context.handle(
        _attachmentMeta,
        attachment.isAcceptableOrUnknown(data['attachment']!, _attachmentMeta),
      );
    }
    if (data.containsKey('attachment_name')) {
      context.handle(
        _attachmentNameMeta,
        attachmentName.isAcceptableOrUnknown(
          data['attachment_name']!,
          _attachmentNameMeta,
        ),
      );
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FinanceTransaction map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FinanceTransaction(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      ),
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      account: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}account'],
      )!,
      currency: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency'],
      )!,
      amountMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_minor'],
      )!,
      transactionDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}transaction_date'],
      )!,
      paymentMethod: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payment_method'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      budgetId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}budget_id'],
      ),
      attachment: attachedDatabase.typeMapping.read(
        DriftSqlType.blob,
        data['${effectivePrefix}attachment'],
      ),
      attachmentName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}attachment_name'],
      ),
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $FinanceTransactionsTable createAlias(String alias) {
    return $FinanceTransactionsTable(attachedDatabase, alias);
  }
}

class FinanceTransaction extends DataClass
    implements Insertable<FinanceTransaction> {
  final String id;
  final String kind;
  final String description;
  final String? source;
  final String category;
  final String account;
  final String currency;
  final int amountMinor;
  final DateTime transactionDate;
  final String paymentMethod;
  final String? notes;
  final String? budgetId;
  final Uint8List? attachment;
  final String? attachmentName;
  final bool deleted;
  final DateTime createdAt;
  final DateTime updatedAt;
  const FinanceTransaction({
    required this.id,
    required this.kind,
    required this.description,
    this.source,
    required this.category,
    required this.account,
    required this.currency,
    required this.amountMinor,
    required this.transactionDate,
    required this.paymentMethod,
    this.notes,
    this.budgetId,
    this.attachment,
    this.attachmentName,
    required this.deleted,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['kind'] = Variable<String>(kind);
    map['description'] = Variable<String>(description);
    if (!nullToAbsent || source != null) {
      map['source'] = Variable<String>(source);
    }
    map['category'] = Variable<String>(category);
    map['account'] = Variable<String>(account);
    map['currency'] = Variable<String>(currency);
    map['amount_minor'] = Variable<int>(amountMinor);
    map['transaction_date'] = Variable<DateTime>(transactionDate);
    map['payment_method'] = Variable<String>(paymentMethod);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    if (!nullToAbsent || budgetId != null) {
      map['budget_id'] = Variable<String>(budgetId);
    }
    if (!nullToAbsent || attachment != null) {
      map['attachment'] = Variable<Uint8List>(attachment);
    }
    if (!nullToAbsent || attachmentName != null) {
      map['attachment_name'] = Variable<String>(attachmentName);
    }
    map['deleted'] = Variable<bool>(deleted);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  FinanceTransactionsCompanion toCompanion(bool nullToAbsent) {
    return FinanceTransactionsCompanion(
      id: Value(id),
      kind: Value(kind),
      description: Value(description),
      source: source == null && nullToAbsent
          ? const Value.absent()
          : Value(source),
      category: Value(category),
      account: Value(account),
      currency: Value(currency),
      amountMinor: Value(amountMinor),
      transactionDate: Value(transactionDate),
      paymentMethod: Value(paymentMethod),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      budgetId: budgetId == null && nullToAbsent
          ? const Value.absent()
          : Value(budgetId),
      attachment: attachment == null && nullToAbsent
          ? const Value.absent()
          : Value(attachment),
      attachmentName: attachmentName == null && nullToAbsent
          ? const Value.absent()
          : Value(attachmentName),
      deleted: Value(deleted),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory FinanceTransaction.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FinanceTransaction(
      id: serializer.fromJson<String>(json['id']),
      kind: serializer.fromJson<String>(json['kind']),
      description: serializer.fromJson<String>(json['description']),
      source: serializer.fromJson<String?>(json['source']),
      category: serializer.fromJson<String>(json['category']),
      account: serializer.fromJson<String>(json['account']),
      currency: serializer.fromJson<String>(json['currency']),
      amountMinor: serializer.fromJson<int>(json['amountMinor']),
      transactionDate: serializer.fromJson<DateTime>(json['transactionDate']),
      paymentMethod: serializer.fromJson<String>(json['paymentMethod']),
      notes: serializer.fromJson<String?>(json['notes']),
      budgetId: serializer.fromJson<String?>(json['budgetId']),
      attachment: serializer.fromJson<Uint8List?>(json['attachment']),
      attachmentName: serializer.fromJson<String?>(json['attachmentName']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'kind': serializer.toJson<String>(kind),
      'description': serializer.toJson<String>(description),
      'source': serializer.toJson<String?>(source),
      'category': serializer.toJson<String>(category),
      'account': serializer.toJson<String>(account),
      'currency': serializer.toJson<String>(currency),
      'amountMinor': serializer.toJson<int>(amountMinor),
      'transactionDate': serializer.toJson<DateTime>(transactionDate),
      'paymentMethod': serializer.toJson<String>(paymentMethod),
      'notes': serializer.toJson<String?>(notes),
      'budgetId': serializer.toJson<String?>(budgetId),
      'attachment': serializer.toJson<Uint8List?>(attachment),
      'attachmentName': serializer.toJson<String?>(attachmentName),
      'deleted': serializer.toJson<bool>(deleted),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  FinanceTransaction copyWith({
    String? id,
    String? kind,
    String? description,
    Value<String?> source = const Value.absent(),
    String? category,
    String? account,
    String? currency,
    int? amountMinor,
    DateTime? transactionDate,
    String? paymentMethod,
    Value<String?> notes = const Value.absent(),
    Value<String?> budgetId = const Value.absent(),
    Value<Uint8List?> attachment = const Value.absent(),
    Value<String?> attachmentName = const Value.absent(),
    bool? deleted,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => FinanceTransaction(
    id: id ?? this.id,
    kind: kind ?? this.kind,
    description: description ?? this.description,
    source: source.present ? source.value : this.source,
    category: category ?? this.category,
    account: account ?? this.account,
    currency: currency ?? this.currency,
    amountMinor: amountMinor ?? this.amountMinor,
    transactionDate: transactionDate ?? this.transactionDate,
    paymentMethod: paymentMethod ?? this.paymentMethod,
    notes: notes.present ? notes.value : this.notes,
    budgetId: budgetId.present ? budgetId.value : this.budgetId,
    attachment: attachment.present ? attachment.value : this.attachment,
    attachmentName: attachmentName.present
        ? attachmentName.value
        : this.attachmentName,
    deleted: deleted ?? this.deleted,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  FinanceTransaction copyWithCompanion(FinanceTransactionsCompanion data) {
    return FinanceTransaction(
      id: data.id.present ? data.id.value : this.id,
      kind: data.kind.present ? data.kind.value : this.kind,
      description: data.description.present
          ? data.description.value
          : this.description,
      source: data.source.present ? data.source.value : this.source,
      category: data.category.present ? data.category.value : this.category,
      account: data.account.present ? data.account.value : this.account,
      currency: data.currency.present ? data.currency.value : this.currency,
      amountMinor: data.amountMinor.present
          ? data.amountMinor.value
          : this.amountMinor,
      transactionDate: data.transactionDate.present
          ? data.transactionDate.value
          : this.transactionDate,
      paymentMethod: data.paymentMethod.present
          ? data.paymentMethod.value
          : this.paymentMethod,
      notes: data.notes.present ? data.notes.value : this.notes,
      budgetId: data.budgetId.present ? data.budgetId.value : this.budgetId,
      attachment: data.attachment.present
          ? data.attachment.value
          : this.attachment,
      attachmentName: data.attachmentName.present
          ? data.attachmentName.value
          : this.attachmentName,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FinanceTransaction(')
          ..write('id: $id, ')
          ..write('kind: $kind, ')
          ..write('description: $description, ')
          ..write('source: $source, ')
          ..write('category: $category, ')
          ..write('account: $account, ')
          ..write('currency: $currency, ')
          ..write('amountMinor: $amountMinor, ')
          ..write('transactionDate: $transactionDate, ')
          ..write('paymentMethod: $paymentMethod, ')
          ..write('notes: $notes, ')
          ..write('budgetId: $budgetId, ')
          ..write('attachment: $attachment, ')
          ..write('attachmentName: $attachmentName, ')
          ..write('deleted: $deleted, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    kind,
    description,
    source,
    category,
    account,
    currency,
    amountMinor,
    transactionDate,
    paymentMethod,
    notes,
    budgetId,
    $driftBlobEquality.hash(attachment),
    attachmentName,
    deleted,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FinanceTransaction &&
          other.id == this.id &&
          other.kind == this.kind &&
          other.description == this.description &&
          other.source == this.source &&
          other.category == this.category &&
          other.account == this.account &&
          other.currency == this.currency &&
          other.amountMinor == this.amountMinor &&
          other.transactionDate == this.transactionDate &&
          other.paymentMethod == this.paymentMethod &&
          other.notes == this.notes &&
          other.budgetId == this.budgetId &&
          $driftBlobEquality.equals(other.attachment, this.attachment) &&
          other.attachmentName == this.attachmentName &&
          other.deleted == this.deleted &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class FinanceTransactionsCompanion extends UpdateCompanion<FinanceTransaction> {
  final Value<String> id;
  final Value<String> kind;
  final Value<String> description;
  final Value<String?> source;
  final Value<String> category;
  final Value<String> account;
  final Value<String> currency;
  final Value<int> amountMinor;
  final Value<DateTime> transactionDate;
  final Value<String> paymentMethod;
  final Value<String?> notes;
  final Value<String?> budgetId;
  final Value<Uint8List?> attachment;
  final Value<String?> attachmentName;
  final Value<bool> deleted;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const FinanceTransactionsCompanion({
    this.id = const Value.absent(),
    this.kind = const Value.absent(),
    this.description = const Value.absent(),
    this.source = const Value.absent(),
    this.category = const Value.absent(),
    this.account = const Value.absent(),
    this.currency = const Value.absent(),
    this.amountMinor = const Value.absent(),
    this.transactionDate = const Value.absent(),
    this.paymentMethod = const Value.absent(),
    this.notes = const Value.absent(),
    this.budgetId = const Value.absent(),
    this.attachment = const Value.absent(),
    this.attachmentName = const Value.absent(),
    this.deleted = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FinanceTransactionsCompanion.insert({
    required String id,
    required String kind,
    required String description,
    this.source = const Value.absent(),
    required String category,
    required String account,
    this.currency = const Value.absent(),
    required int amountMinor,
    required DateTime transactionDate,
    this.paymentMethod = const Value.absent(),
    this.notes = const Value.absent(),
    this.budgetId = const Value.absent(),
    this.attachment = const Value.absent(),
    this.attachmentName = const Value.absent(),
    this.deleted = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       kind = Value(kind),
       description = Value(description),
       category = Value(category),
       account = Value(account),
       amountMinor = Value(amountMinor),
       transactionDate = Value(transactionDate),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<FinanceTransaction> custom({
    Expression<String>? id,
    Expression<String>? kind,
    Expression<String>? description,
    Expression<String>? source,
    Expression<String>? category,
    Expression<String>? account,
    Expression<String>? currency,
    Expression<int>? amountMinor,
    Expression<DateTime>? transactionDate,
    Expression<String>? paymentMethod,
    Expression<String>? notes,
    Expression<String>? budgetId,
    Expression<Uint8List>? attachment,
    Expression<String>? attachmentName,
    Expression<bool>? deleted,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (kind != null) 'kind': kind,
      if (description != null) 'description': description,
      if (source != null) 'source': source,
      if (category != null) 'category': category,
      if (account != null) 'account': account,
      if (currency != null) 'currency': currency,
      if (amountMinor != null) 'amount_minor': amountMinor,
      if (transactionDate != null) 'transaction_date': transactionDate,
      if (paymentMethod != null) 'payment_method': paymentMethod,
      if (notes != null) 'notes': notes,
      if (budgetId != null) 'budget_id': budgetId,
      if (attachment != null) 'attachment': attachment,
      if (attachmentName != null) 'attachment_name': attachmentName,
      if (deleted != null) 'deleted': deleted,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FinanceTransactionsCompanion copyWith({
    Value<String>? id,
    Value<String>? kind,
    Value<String>? description,
    Value<String?>? source,
    Value<String>? category,
    Value<String>? account,
    Value<String>? currency,
    Value<int>? amountMinor,
    Value<DateTime>? transactionDate,
    Value<String>? paymentMethod,
    Value<String?>? notes,
    Value<String?>? budgetId,
    Value<Uint8List?>? attachment,
    Value<String?>? attachmentName,
    Value<bool>? deleted,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return FinanceTransactionsCompanion(
      id: id ?? this.id,
      kind: kind ?? this.kind,
      description: description ?? this.description,
      source: source ?? this.source,
      category: category ?? this.category,
      account: account ?? this.account,
      currency: currency ?? this.currency,
      amountMinor: amountMinor ?? this.amountMinor,
      transactionDate: transactionDate ?? this.transactionDate,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      notes: notes ?? this.notes,
      budgetId: budgetId ?? this.budgetId,
      attachment: attachment ?? this.attachment,
      attachmentName: attachmentName ?? this.attachmentName,
      deleted: deleted ?? this.deleted,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (account.present) {
      map['account'] = Variable<String>(account.value);
    }
    if (currency.present) {
      map['currency'] = Variable<String>(currency.value);
    }
    if (amountMinor.present) {
      map['amount_minor'] = Variable<int>(amountMinor.value);
    }
    if (transactionDate.present) {
      map['transaction_date'] = Variable<DateTime>(transactionDate.value);
    }
    if (paymentMethod.present) {
      map['payment_method'] = Variable<String>(paymentMethod.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (budgetId.present) {
      map['budget_id'] = Variable<String>(budgetId.value);
    }
    if (attachment.present) {
      map['attachment'] = Variable<Uint8List>(attachment.value);
    }
    if (attachmentName.present) {
      map['attachment_name'] = Variable<String>(attachmentName.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FinanceTransactionsCompanion(')
          ..write('id: $id, ')
          ..write('kind: $kind, ')
          ..write('description: $description, ')
          ..write('source: $source, ')
          ..write('category: $category, ')
          ..write('account: $account, ')
          ..write('currency: $currency, ')
          ..write('amountMinor: $amountMinor, ')
          ..write('transactionDate: $transactionDate, ')
          ..write('paymentMethod: $paymentMethod, ')
          ..write('notes: $notes, ')
          ..write('budgetId: $budgetId, ')
          ..write('attachment: $attachment, ')
          ..write('attachmentName: $attachmentName, ')
          ..write('deleted: $deleted, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FinanceBudgetsTable extends FinanceBudgets
    with TableInfo<$FinanceBudgetsTable, FinanceBudget> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FinanceBudgetsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _currencyMeta = const VerificationMeta(
    'currency',
  );
  @override
  late final GeneratedColumn<String> currency = GeneratedColumn<String>(
    'currency',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('XAF'),
  );
  static const VerificationMeta _amountMinorMeta = const VerificationMeta(
    'amountMinor',
  );
  @override
  late final GeneratedColumn<int> amountMinor = GeneratedColumn<int>(
    'amount_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _periodMeta = const VerificationMeta('period');
  @override
  late final GeneratedColumn<String> period = GeneratedColumn<String>(
    'period',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _alertPercentMeta = const VerificationMeta(
    'alertPercent',
  );
  @override
  late final GeneratedColumn<int> alertPercent = GeneratedColumn<int>(
    'alert_percent',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(80),
  );
  static const VerificationMeta _activeMeta = const VerificationMeta('active');
  @override
  late final GeneratedColumn<bool> active = GeneratedColumn<bool>(
    'active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('active'),
  );
  static const VerificationMeta _startDateMeta = const VerificationMeta(
    'startDate',
  );
  @override
  late final GeneratedColumn<DateTime> startDate = GeneratedColumn<DateTime>(
    'start_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endDateMeta = const VerificationMeta(
    'endDate',
  );
  @override
  late final GeneratedColumn<DateTime> endDate = GeneratedColumn<DateTime>(
    'end_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _rolloverMeta = const VerificationMeta(
    'rollover',
  );
  @override
  late final GeneratedColumn<bool> rollover = GeneratedColumn<bool>(
    'rollover',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("rollover" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _rolloverCapMinorMeta = const VerificationMeta(
    'rolloverCapMinor',
  );
  @override
  late final GeneratedColumn<int> rolloverCapMinor = GeneratedColumn<int>(
    'rollover_cap_minor',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _periodAnchorRuleMeta = const VerificationMeta(
    'periodAnchorRule',
  );
  @override
  late final GeneratedColumn<String> periodAnchorRule = GeneratedColumn<String>(
    'period_anchor_rule',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('anchored'),
  );
  static const VerificationMeta _alertThresholdsMeta = const VerificationMeta(
    'alertThresholds',
  );
  @override
  late final GeneratedColumn<String> alertThresholds = GeneratedColumn<String>(
    'alert_thresholds',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[80]'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    category,
    currency,
    amountMinor,
    period,
    alertPercent,
    active,
    status,
    startDate,
    endDate,
    description,
    rollover,
    rolloverCapMinor,
    periodAnchorRule,
    alertThresholds,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'finance_budgets';
  @override
  VerificationContext validateIntegrity(
    Insertable<FinanceBudget> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('currency')) {
      context.handle(
        _currencyMeta,
        currency.isAcceptableOrUnknown(data['currency']!, _currencyMeta),
      );
    }
    if (data.containsKey('amount_minor')) {
      context.handle(
        _amountMinorMeta,
        amountMinor.isAcceptableOrUnknown(
          data['amount_minor']!,
          _amountMinorMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_amountMinorMeta);
    }
    if (data.containsKey('period')) {
      context.handle(
        _periodMeta,
        period.isAcceptableOrUnknown(data['period']!, _periodMeta),
      );
    } else if (isInserting) {
      context.missing(_periodMeta);
    }
    if (data.containsKey('alert_percent')) {
      context.handle(
        _alertPercentMeta,
        alertPercent.isAcceptableOrUnknown(
          data['alert_percent']!,
          _alertPercentMeta,
        ),
      );
    }
    if (data.containsKey('active')) {
      context.handle(
        _activeMeta,
        active.isAcceptableOrUnknown(data['active']!, _activeMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('start_date')) {
      context.handle(
        _startDateMeta,
        startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta),
      );
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('end_date')) {
      context.handle(
        _endDateMeta,
        endDate.isAcceptableOrUnknown(data['end_date']!, _endDateMeta),
      );
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('rollover')) {
      context.handle(
        _rolloverMeta,
        rollover.isAcceptableOrUnknown(data['rollover']!, _rolloverMeta),
      );
    }
    if (data.containsKey('rollover_cap_minor')) {
      context.handle(
        _rolloverCapMinorMeta,
        rolloverCapMinor.isAcceptableOrUnknown(
          data['rollover_cap_minor']!,
          _rolloverCapMinorMeta,
        ),
      );
    }
    if (data.containsKey('period_anchor_rule')) {
      context.handle(
        _periodAnchorRuleMeta,
        periodAnchorRule.isAcceptableOrUnknown(
          data['period_anchor_rule']!,
          _periodAnchorRuleMeta,
        ),
      );
    }
    if (data.containsKey('alert_thresholds')) {
      context.handle(
        _alertThresholdsMeta,
        alertThresholds.isAcceptableOrUnknown(
          data['alert_thresholds']!,
          _alertThresholdsMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FinanceBudget map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FinanceBudget(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      currency: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency'],
      )!,
      amountMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_minor'],
      )!,
      period: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}period'],
      )!,
      alertPercent: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}alert_percent'],
      )!,
      active: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}active'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      startDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start_date'],
      )!,
      endDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}end_date'],
      ),
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      rollover: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}rollover'],
      )!,
      rolloverCapMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rollover_cap_minor'],
      ),
      periodAnchorRule: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}period_anchor_rule'],
      )!,
      alertThresholds: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}alert_thresholds'],
      )!,
    );
  }

  @override
  $FinanceBudgetsTable createAlias(String alias) {
    return $FinanceBudgetsTable(attachedDatabase, alias);
  }
}

class FinanceBudget extends DataClass implements Insertable<FinanceBudget> {
  final String id;
  final String name;
  final String category;
  final String currency;
  final int amountMinor;
  final String period;
  final int alertPercent;
  final bool active;
  final String status;
  final DateTime startDate;
  final DateTime? endDate;
  final String? description;
  final bool rollover;
  final int? rolloverCapMinor;
  final String periodAnchorRule;
  final String alertThresholds;
  const FinanceBudget({
    required this.id,
    required this.name,
    required this.category,
    required this.currency,
    required this.amountMinor,
    required this.period,
    required this.alertPercent,
    required this.active,
    required this.status,
    required this.startDate,
    this.endDate,
    this.description,
    required this.rollover,
    this.rolloverCapMinor,
    required this.periodAnchorRule,
    required this.alertThresholds,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['category'] = Variable<String>(category);
    map['currency'] = Variable<String>(currency);
    map['amount_minor'] = Variable<int>(amountMinor);
    map['period'] = Variable<String>(period);
    map['alert_percent'] = Variable<int>(alertPercent);
    map['active'] = Variable<bool>(active);
    map['status'] = Variable<String>(status);
    map['start_date'] = Variable<DateTime>(startDate);
    if (!nullToAbsent || endDate != null) {
      map['end_date'] = Variable<DateTime>(endDate);
    }
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    map['rollover'] = Variable<bool>(rollover);
    if (!nullToAbsent || rolloverCapMinor != null) {
      map['rollover_cap_minor'] = Variable<int>(rolloverCapMinor);
    }
    map['period_anchor_rule'] = Variable<String>(periodAnchorRule);
    map['alert_thresholds'] = Variable<String>(alertThresholds);
    return map;
  }

  FinanceBudgetsCompanion toCompanion(bool nullToAbsent) {
    return FinanceBudgetsCompanion(
      id: Value(id),
      name: Value(name),
      category: Value(category),
      currency: Value(currency),
      amountMinor: Value(amountMinor),
      period: Value(period),
      alertPercent: Value(alertPercent),
      active: Value(active),
      status: Value(status),
      startDate: Value(startDate),
      endDate: endDate == null && nullToAbsent
          ? const Value.absent()
          : Value(endDate),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      rollover: Value(rollover),
      rolloverCapMinor: rolloverCapMinor == null && nullToAbsent
          ? const Value.absent()
          : Value(rolloverCapMinor),
      periodAnchorRule: Value(periodAnchorRule),
      alertThresholds: Value(alertThresholds),
    );
  }

  factory FinanceBudget.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FinanceBudget(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      category: serializer.fromJson<String>(json['category']),
      currency: serializer.fromJson<String>(json['currency']),
      amountMinor: serializer.fromJson<int>(json['amountMinor']),
      period: serializer.fromJson<String>(json['period']),
      alertPercent: serializer.fromJson<int>(json['alertPercent']),
      active: serializer.fromJson<bool>(json['active']),
      status: serializer.fromJson<String>(json['status']),
      startDate: serializer.fromJson<DateTime>(json['startDate']),
      endDate: serializer.fromJson<DateTime?>(json['endDate']),
      description: serializer.fromJson<String?>(json['description']),
      rollover: serializer.fromJson<bool>(json['rollover']),
      rolloverCapMinor: serializer.fromJson<int?>(json['rolloverCapMinor']),
      periodAnchorRule: serializer.fromJson<String>(json['periodAnchorRule']),
      alertThresholds: serializer.fromJson<String>(json['alertThresholds']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'category': serializer.toJson<String>(category),
      'currency': serializer.toJson<String>(currency),
      'amountMinor': serializer.toJson<int>(amountMinor),
      'period': serializer.toJson<String>(period),
      'alertPercent': serializer.toJson<int>(alertPercent),
      'active': serializer.toJson<bool>(active),
      'status': serializer.toJson<String>(status),
      'startDate': serializer.toJson<DateTime>(startDate),
      'endDate': serializer.toJson<DateTime?>(endDate),
      'description': serializer.toJson<String?>(description),
      'rollover': serializer.toJson<bool>(rollover),
      'rolloverCapMinor': serializer.toJson<int?>(rolloverCapMinor),
      'periodAnchorRule': serializer.toJson<String>(periodAnchorRule),
      'alertThresholds': serializer.toJson<String>(alertThresholds),
    };
  }

  FinanceBudget copyWith({
    String? id,
    String? name,
    String? category,
    String? currency,
    int? amountMinor,
    String? period,
    int? alertPercent,
    bool? active,
    String? status,
    DateTime? startDate,
    Value<DateTime?> endDate = const Value.absent(),
    Value<String?> description = const Value.absent(),
    bool? rollover,
    Value<int?> rolloverCapMinor = const Value.absent(),
    String? periodAnchorRule,
    String? alertThresholds,
  }) => FinanceBudget(
    id: id ?? this.id,
    name: name ?? this.name,
    category: category ?? this.category,
    currency: currency ?? this.currency,
    amountMinor: amountMinor ?? this.amountMinor,
    period: period ?? this.period,
    alertPercent: alertPercent ?? this.alertPercent,
    active: active ?? this.active,
    status: status ?? this.status,
    startDate: startDate ?? this.startDate,
    endDate: endDate.present ? endDate.value : this.endDate,
    description: description.present ? description.value : this.description,
    rollover: rollover ?? this.rollover,
    rolloverCapMinor: rolloverCapMinor.present
        ? rolloverCapMinor.value
        : this.rolloverCapMinor,
    periodAnchorRule: periodAnchorRule ?? this.periodAnchorRule,
    alertThresholds: alertThresholds ?? this.alertThresholds,
  );
  FinanceBudget copyWithCompanion(FinanceBudgetsCompanion data) {
    return FinanceBudget(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      category: data.category.present ? data.category.value : this.category,
      currency: data.currency.present ? data.currency.value : this.currency,
      amountMinor: data.amountMinor.present
          ? data.amountMinor.value
          : this.amountMinor,
      period: data.period.present ? data.period.value : this.period,
      alertPercent: data.alertPercent.present
          ? data.alertPercent.value
          : this.alertPercent,
      active: data.active.present ? data.active.value : this.active,
      status: data.status.present ? data.status.value : this.status,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      endDate: data.endDate.present ? data.endDate.value : this.endDate,
      description: data.description.present
          ? data.description.value
          : this.description,
      rollover: data.rollover.present ? data.rollover.value : this.rollover,
      rolloverCapMinor: data.rolloverCapMinor.present
          ? data.rolloverCapMinor.value
          : this.rolloverCapMinor,
      periodAnchorRule: data.periodAnchorRule.present
          ? data.periodAnchorRule.value
          : this.periodAnchorRule,
      alertThresholds: data.alertThresholds.present
          ? data.alertThresholds.value
          : this.alertThresholds,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FinanceBudget(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('category: $category, ')
          ..write('currency: $currency, ')
          ..write('amountMinor: $amountMinor, ')
          ..write('period: $period, ')
          ..write('alertPercent: $alertPercent, ')
          ..write('active: $active, ')
          ..write('status: $status, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('description: $description, ')
          ..write('rollover: $rollover, ')
          ..write('rolloverCapMinor: $rolloverCapMinor, ')
          ..write('periodAnchorRule: $periodAnchorRule, ')
          ..write('alertThresholds: $alertThresholds')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    category,
    currency,
    amountMinor,
    period,
    alertPercent,
    active,
    status,
    startDate,
    endDate,
    description,
    rollover,
    rolloverCapMinor,
    periodAnchorRule,
    alertThresholds,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FinanceBudget &&
          other.id == this.id &&
          other.name == this.name &&
          other.category == this.category &&
          other.currency == this.currency &&
          other.amountMinor == this.amountMinor &&
          other.period == this.period &&
          other.alertPercent == this.alertPercent &&
          other.active == this.active &&
          other.status == this.status &&
          other.startDate == this.startDate &&
          other.endDate == this.endDate &&
          other.description == this.description &&
          other.rollover == this.rollover &&
          other.rolloverCapMinor == this.rolloverCapMinor &&
          other.periodAnchorRule == this.periodAnchorRule &&
          other.alertThresholds == this.alertThresholds);
}

class FinanceBudgetsCompanion extends UpdateCompanion<FinanceBudget> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> category;
  final Value<String> currency;
  final Value<int> amountMinor;
  final Value<String> period;
  final Value<int> alertPercent;
  final Value<bool> active;
  final Value<String> status;
  final Value<DateTime> startDate;
  final Value<DateTime?> endDate;
  final Value<String?> description;
  final Value<bool> rollover;
  final Value<int?> rolloverCapMinor;
  final Value<String> periodAnchorRule;
  final Value<String> alertThresholds;
  final Value<int> rowid;
  const FinanceBudgetsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.category = const Value.absent(),
    this.currency = const Value.absent(),
    this.amountMinor = const Value.absent(),
    this.period = const Value.absent(),
    this.alertPercent = const Value.absent(),
    this.active = const Value.absent(),
    this.status = const Value.absent(),
    this.startDate = const Value.absent(),
    this.endDate = const Value.absent(),
    this.description = const Value.absent(),
    this.rollover = const Value.absent(),
    this.rolloverCapMinor = const Value.absent(),
    this.periodAnchorRule = const Value.absent(),
    this.alertThresholds = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FinanceBudgetsCompanion.insert({
    required String id,
    required String name,
    required String category,
    this.currency = const Value.absent(),
    required int amountMinor,
    required String period,
    this.alertPercent = const Value.absent(),
    this.active = const Value.absent(),
    this.status = const Value.absent(),
    required DateTime startDate,
    this.endDate = const Value.absent(),
    this.description = const Value.absent(),
    this.rollover = const Value.absent(),
    this.rolloverCapMinor = const Value.absent(),
    this.periodAnchorRule = const Value.absent(),
    this.alertThresholds = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       category = Value(category),
       amountMinor = Value(amountMinor),
       period = Value(period),
       startDate = Value(startDate);
  static Insertable<FinanceBudget> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? category,
    Expression<String>? currency,
    Expression<int>? amountMinor,
    Expression<String>? period,
    Expression<int>? alertPercent,
    Expression<bool>? active,
    Expression<String>? status,
    Expression<DateTime>? startDate,
    Expression<DateTime>? endDate,
    Expression<String>? description,
    Expression<bool>? rollover,
    Expression<int>? rolloverCapMinor,
    Expression<String>? periodAnchorRule,
    Expression<String>? alertThresholds,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (category != null) 'category': category,
      if (currency != null) 'currency': currency,
      if (amountMinor != null) 'amount_minor': amountMinor,
      if (period != null) 'period': period,
      if (alertPercent != null) 'alert_percent': alertPercent,
      if (active != null) 'active': active,
      if (status != null) 'status': status,
      if (startDate != null) 'start_date': startDate,
      if (endDate != null) 'end_date': endDate,
      if (description != null) 'description': description,
      if (rollover != null) 'rollover': rollover,
      if (rolloverCapMinor != null) 'rollover_cap_minor': rolloverCapMinor,
      if (periodAnchorRule != null) 'period_anchor_rule': periodAnchorRule,
      if (alertThresholds != null) 'alert_thresholds': alertThresholds,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FinanceBudgetsCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? category,
    Value<String>? currency,
    Value<int>? amountMinor,
    Value<String>? period,
    Value<int>? alertPercent,
    Value<bool>? active,
    Value<String>? status,
    Value<DateTime>? startDate,
    Value<DateTime?>? endDate,
    Value<String?>? description,
    Value<bool>? rollover,
    Value<int?>? rolloverCapMinor,
    Value<String>? periodAnchorRule,
    Value<String>? alertThresholds,
    Value<int>? rowid,
  }) {
    return FinanceBudgetsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      currency: currency ?? this.currency,
      amountMinor: amountMinor ?? this.amountMinor,
      period: period ?? this.period,
      alertPercent: alertPercent ?? this.alertPercent,
      active: active ?? this.active,
      status: status ?? this.status,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      description: description ?? this.description,
      rollover: rollover ?? this.rollover,
      rolloverCapMinor: rolloverCapMinor ?? this.rolloverCapMinor,
      periodAnchorRule: periodAnchorRule ?? this.periodAnchorRule,
      alertThresholds: alertThresholds ?? this.alertThresholds,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (currency.present) {
      map['currency'] = Variable<String>(currency.value);
    }
    if (amountMinor.present) {
      map['amount_minor'] = Variable<int>(amountMinor.value);
    }
    if (period.present) {
      map['period'] = Variable<String>(period.value);
    }
    if (alertPercent.present) {
      map['alert_percent'] = Variable<int>(alertPercent.value);
    }
    if (active.present) {
      map['active'] = Variable<bool>(active.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<DateTime>(startDate.value);
    }
    if (endDate.present) {
      map['end_date'] = Variable<DateTime>(endDate.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (rollover.present) {
      map['rollover'] = Variable<bool>(rollover.value);
    }
    if (rolloverCapMinor.present) {
      map['rollover_cap_minor'] = Variable<int>(rolloverCapMinor.value);
    }
    if (periodAnchorRule.present) {
      map['period_anchor_rule'] = Variable<String>(periodAnchorRule.value);
    }
    if (alertThresholds.present) {
      map['alert_thresholds'] = Variable<String>(alertThresholds.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FinanceBudgetsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('category: $category, ')
          ..write('currency: $currency, ')
          ..write('amountMinor: $amountMinor, ')
          ..write('period: $period, ')
          ..write('alertPercent: $alertPercent, ')
          ..write('active: $active, ')
          ..write('status: $status, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('description: $description, ')
          ..write('rollover: $rollover, ')
          ..write('rolloverCapMinor: $rolloverCapMinor, ')
          ..write('periodAnchorRule: $periodAnchorRule, ')
          ..write('alertThresholds: $alertThresholds, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FinanceGoalsTable extends FinanceGoals
    with TableInfo<$FinanceGoalsTable, FinanceGoal> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FinanceGoalsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _currencyMeta = const VerificationMeta(
    'currency',
  );
  @override
  late final GeneratedColumn<String> currency = GeneratedColumn<String>(
    'currency',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('XAF'),
  );
  static const VerificationMeta _targetMinorMeta = const VerificationMeta(
    'targetMinor',
  );
  @override
  late final GeneratedColumn<int> targetMinor = GeneratedColumn<int>(
    'target_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _savedMinorMeta = const VerificationMeta(
    'savedMinor',
  );
  @override
  late final GeneratedColumn<int> savedMinor = GeneratedColumn<int>(
    'saved_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _targetDateMeta = const VerificationMeta(
    'targetDate',
  );
  @override
  late final GeneratedColumn<DateTime> targetDate = GeneratedColumn<DateTime>(
    'target_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _priorityMeta = const VerificationMeta(
    'priority',
  );
  @override
  late final GeneratedColumn<String> priority = GeneratedColumn<String>(
    'priority',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('Normal'),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    currency,
    targetMinor,
    savedMinor,
    targetDate,
    priority,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'finance_goals';
  @override
  VerificationContext validateIntegrity(
    Insertable<FinanceGoal> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('currency')) {
      context.handle(
        _currencyMeta,
        currency.isAcceptableOrUnknown(data['currency']!, _currencyMeta),
      );
    }
    if (data.containsKey('target_minor')) {
      context.handle(
        _targetMinorMeta,
        targetMinor.isAcceptableOrUnknown(
          data['target_minor']!,
          _targetMinorMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_targetMinorMeta);
    }
    if (data.containsKey('saved_minor')) {
      context.handle(
        _savedMinorMeta,
        savedMinor.isAcceptableOrUnknown(data['saved_minor']!, _savedMinorMeta),
      );
    }
    if (data.containsKey('target_date')) {
      context.handle(
        _targetDateMeta,
        targetDate.isAcceptableOrUnknown(data['target_date']!, _targetDateMeta),
      );
    }
    if (data.containsKey('priority')) {
      context.handle(
        _priorityMeta,
        priority.isAcceptableOrUnknown(data['priority']!, _priorityMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FinanceGoal map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FinanceGoal(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      currency: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency'],
      )!,
      targetMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}target_minor'],
      )!,
      savedMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}saved_minor'],
      )!,
      targetDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}target_date'],
      ),
      priority: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}priority'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
    );
  }

  @override
  $FinanceGoalsTable createAlias(String alias) {
    return $FinanceGoalsTable(attachedDatabase, alias);
  }
}

class FinanceGoal extends DataClass implements Insertable<FinanceGoal> {
  final String id;
  final String name;
  final String currency;
  final int targetMinor;
  final int savedMinor;
  final DateTime? targetDate;
  final String priority;
  final String? notes;
  const FinanceGoal({
    required this.id,
    required this.name,
    required this.currency,
    required this.targetMinor,
    required this.savedMinor,
    this.targetDate,
    required this.priority,
    this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['currency'] = Variable<String>(currency);
    map['target_minor'] = Variable<int>(targetMinor);
    map['saved_minor'] = Variable<int>(savedMinor);
    if (!nullToAbsent || targetDate != null) {
      map['target_date'] = Variable<DateTime>(targetDate);
    }
    map['priority'] = Variable<String>(priority);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  FinanceGoalsCompanion toCompanion(bool nullToAbsent) {
    return FinanceGoalsCompanion(
      id: Value(id),
      name: Value(name),
      currency: Value(currency),
      targetMinor: Value(targetMinor),
      savedMinor: Value(savedMinor),
      targetDate: targetDate == null && nullToAbsent
          ? const Value.absent()
          : Value(targetDate),
      priority: Value(priority),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
    );
  }

  factory FinanceGoal.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FinanceGoal(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      currency: serializer.fromJson<String>(json['currency']),
      targetMinor: serializer.fromJson<int>(json['targetMinor']),
      savedMinor: serializer.fromJson<int>(json['savedMinor']),
      targetDate: serializer.fromJson<DateTime?>(json['targetDate']),
      priority: serializer.fromJson<String>(json['priority']),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'currency': serializer.toJson<String>(currency),
      'targetMinor': serializer.toJson<int>(targetMinor),
      'savedMinor': serializer.toJson<int>(savedMinor),
      'targetDate': serializer.toJson<DateTime?>(targetDate),
      'priority': serializer.toJson<String>(priority),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  FinanceGoal copyWith({
    String? id,
    String? name,
    String? currency,
    int? targetMinor,
    int? savedMinor,
    Value<DateTime?> targetDate = const Value.absent(),
    String? priority,
    Value<String?> notes = const Value.absent(),
  }) => FinanceGoal(
    id: id ?? this.id,
    name: name ?? this.name,
    currency: currency ?? this.currency,
    targetMinor: targetMinor ?? this.targetMinor,
    savedMinor: savedMinor ?? this.savedMinor,
    targetDate: targetDate.present ? targetDate.value : this.targetDate,
    priority: priority ?? this.priority,
    notes: notes.present ? notes.value : this.notes,
  );
  FinanceGoal copyWithCompanion(FinanceGoalsCompanion data) {
    return FinanceGoal(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      currency: data.currency.present ? data.currency.value : this.currency,
      targetMinor: data.targetMinor.present
          ? data.targetMinor.value
          : this.targetMinor,
      savedMinor: data.savedMinor.present
          ? data.savedMinor.value
          : this.savedMinor,
      targetDate: data.targetDate.present
          ? data.targetDate.value
          : this.targetDate,
      priority: data.priority.present ? data.priority.value : this.priority,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FinanceGoal(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('currency: $currency, ')
          ..write('targetMinor: $targetMinor, ')
          ..write('savedMinor: $savedMinor, ')
          ..write('targetDate: $targetDate, ')
          ..write('priority: $priority, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    currency,
    targetMinor,
    savedMinor,
    targetDate,
    priority,
    notes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FinanceGoal &&
          other.id == this.id &&
          other.name == this.name &&
          other.currency == this.currency &&
          other.targetMinor == this.targetMinor &&
          other.savedMinor == this.savedMinor &&
          other.targetDate == this.targetDate &&
          other.priority == this.priority &&
          other.notes == this.notes);
}

class FinanceGoalsCompanion extends UpdateCompanion<FinanceGoal> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> currency;
  final Value<int> targetMinor;
  final Value<int> savedMinor;
  final Value<DateTime?> targetDate;
  final Value<String> priority;
  final Value<String?> notes;
  final Value<int> rowid;
  const FinanceGoalsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.currency = const Value.absent(),
    this.targetMinor = const Value.absent(),
    this.savedMinor = const Value.absent(),
    this.targetDate = const Value.absent(),
    this.priority = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FinanceGoalsCompanion.insert({
    required String id,
    required String name,
    this.currency = const Value.absent(),
    required int targetMinor,
    this.savedMinor = const Value.absent(),
    this.targetDate = const Value.absent(),
    this.priority = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       targetMinor = Value(targetMinor);
  static Insertable<FinanceGoal> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? currency,
    Expression<int>? targetMinor,
    Expression<int>? savedMinor,
    Expression<DateTime>? targetDate,
    Expression<String>? priority,
    Expression<String>? notes,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (currency != null) 'currency': currency,
      if (targetMinor != null) 'target_minor': targetMinor,
      if (savedMinor != null) 'saved_minor': savedMinor,
      if (targetDate != null) 'target_date': targetDate,
      if (priority != null) 'priority': priority,
      if (notes != null) 'notes': notes,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FinanceGoalsCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? currency,
    Value<int>? targetMinor,
    Value<int>? savedMinor,
    Value<DateTime?>? targetDate,
    Value<String>? priority,
    Value<String?>? notes,
    Value<int>? rowid,
  }) {
    return FinanceGoalsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      currency: currency ?? this.currency,
      targetMinor: targetMinor ?? this.targetMinor,
      savedMinor: savedMinor ?? this.savedMinor,
      targetDate: targetDate ?? this.targetDate,
      priority: priority ?? this.priority,
      notes: notes ?? this.notes,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (currency.present) {
      map['currency'] = Variable<String>(currency.value);
    }
    if (targetMinor.present) {
      map['target_minor'] = Variable<int>(targetMinor.value);
    }
    if (savedMinor.present) {
      map['saved_minor'] = Variable<int>(savedMinor.value);
    }
    if (targetDate.present) {
      map['target_date'] = Variable<DateTime>(targetDate.value);
    }
    if (priority.present) {
      map['priority'] = Variable<String>(priority.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FinanceGoalsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('currency: $currency, ')
          ..write('targetMinor: $targetMinor, ')
          ..write('savedMinor: $savedMinor, ')
          ..write('targetDate: $targetDate, ')
          ..write('priority: $priority, ')
          ..write('notes: $notes, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FinanceAccountsTable extends FinanceAccounts
    with TableInfo<$FinanceAccountsTable, FinanceAccount> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FinanceAccountsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _currencyMeta = const VerificationMeta(
    'currency',
  );
  @override
  late final GeneratedColumn<String> currency = GeneratedColumn<String>(
    'currency',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('XAF'),
  );
  static const VerificationMeta _openingBalanceMinorMeta =
      const VerificationMeta('openingBalanceMinor');
  @override
  late final GeneratedColumn<int> openingBalanceMinor = GeneratedColumn<int>(
    'opening_balance_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _reconciledBalanceMinorMeta =
      const VerificationMeta('reconciledBalanceMinor');
  @override
  late final GeneratedColumn<int> reconciledBalanceMinor = GeneratedColumn<int>(
    'reconciled_balance_minor',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _reconciledAtMeta = const VerificationMeta(
    'reconciledAt',
  );
  @override
  late final GeneratedColumn<DateTime> reconciledAt = GeneratedColumn<DateTime>(
    'reconciled_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    kind,
    currency,
    openingBalanceMinor,
    reconciledBalanceMinor,
    reconciledAt,
    description,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'finance_accounts';
  @override
  VerificationContext validateIntegrity(
    Insertable<FinanceAccount> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('currency')) {
      context.handle(
        _currencyMeta,
        currency.isAcceptableOrUnknown(data['currency']!, _currencyMeta),
      );
    }
    if (data.containsKey('opening_balance_minor')) {
      context.handle(
        _openingBalanceMinorMeta,
        openingBalanceMinor.isAcceptableOrUnknown(
          data['opening_balance_minor']!,
          _openingBalanceMinorMeta,
        ),
      );
    }
    if (data.containsKey('reconciled_balance_minor')) {
      context.handle(
        _reconciledBalanceMinorMeta,
        reconciledBalanceMinor.isAcceptableOrUnknown(
          data['reconciled_balance_minor']!,
          _reconciledBalanceMinorMeta,
        ),
      );
    }
    if (data.containsKey('reconciled_at')) {
      context.handle(
        _reconciledAtMeta,
        reconciledAt.isAcceptableOrUnknown(
          data['reconciled_at']!,
          _reconciledAtMeta,
        ),
      );
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FinanceAccount map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FinanceAccount(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      currency: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency'],
      )!,
      openingBalanceMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}opening_balance_minor'],
      )!,
      reconciledBalanceMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reconciled_balance_minor'],
      ),
      reconciledAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}reconciled_at'],
      ),
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
    );
  }

  @override
  $FinanceAccountsTable createAlias(String alias) {
    return $FinanceAccountsTable(attachedDatabase, alias);
  }
}

class FinanceAccount extends DataClass implements Insertable<FinanceAccount> {
  final String id;
  final String name;
  final String kind;
  final String currency;
  final int openingBalanceMinor;
  final int? reconciledBalanceMinor;
  final DateTime? reconciledAt;
  final String? description;
  const FinanceAccount({
    required this.id,
    required this.name,
    required this.kind,
    required this.currency,
    required this.openingBalanceMinor,
    this.reconciledBalanceMinor,
    this.reconciledAt,
    this.description,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['kind'] = Variable<String>(kind);
    map['currency'] = Variable<String>(currency);
    map['opening_balance_minor'] = Variable<int>(openingBalanceMinor);
    if (!nullToAbsent || reconciledBalanceMinor != null) {
      map['reconciled_balance_minor'] = Variable<int>(reconciledBalanceMinor);
    }
    if (!nullToAbsent || reconciledAt != null) {
      map['reconciled_at'] = Variable<DateTime>(reconciledAt);
    }
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    return map;
  }

  FinanceAccountsCompanion toCompanion(bool nullToAbsent) {
    return FinanceAccountsCompanion(
      id: Value(id),
      name: Value(name),
      kind: Value(kind),
      currency: Value(currency),
      openingBalanceMinor: Value(openingBalanceMinor),
      reconciledBalanceMinor: reconciledBalanceMinor == null && nullToAbsent
          ? const Value.absent()
          : Value(reconciledBalanceMinor),
      reconciledAt: reconciledAt == null && nullToAbsent
          ? const Value.absent()
          : Value(reconciledAt),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
    );
  }

  factory FinanceAccount.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FinanceAccount(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      kind: serializer.fromJson<String>(json['kind']),
      currency: serializer.fromJson<String>(json['currency']),
      openingBalanceMinor: serializer.fromJson<int>(
        json['openingBalanceMinor'],
      ),
      reconciledBalanceMinor: serializer.fromJson<int?>(
        json['reconciledBalanceMinor'],
      ),
      reconciledAt: serializer.fromJson<DateTime?>(json['reconciledAt']),
      description: serializer.fromJson<String?>(json['description']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'kind': serializer.toJson<String>(kind),
      'currency': serializer.toJson<String>(currency),
      'openingBalanceMinor': serializer.toJson<int>(openingBalanceMinor),
      'reconciledBalanceMinor': serializer.toJson<int?>(reconciledBalanceMinor),
      'reconciledAt': serializer.toJson<DateTime?>(reconciledAt),
      'description': serializer.toJson<String?>(description),
    };
  }

  FinanceAccount copyWith({
    String? id,
    String? name,
    String? kind,
    String? currency,
    int? openingBalanceMinor,
    Value<int?> reconciledBalanceMinor = const Value.absent(),
    Value<DateTime?> reconciledAt = const Value.absent(),
    Value<String?> description = const Value.absent(),
  }) => FinanceAccount(
    id: id ?? this.id,
    name: name ?? this.name,
    kind: kind ?? this.kind,
    currency: currency ?? this.currency,
    openingBalanceMinor: openingBalanceMinor ?? this.openingBalanceMinor,
    reconciledBalanceMinor: reconciledBalanceMinor.present
        ? reconciledBalanceMinor.value
        : this.reconciledBalanceMinor,
    reconciledAt: reconciledAt.present ? reconciledAt.value : this.reconciledAt,
    description: description.present ? description.value : this.description,
  );
  FinanceAccount copyWithCompanion(FinanceAccountsCompanion data) {
    return FinanceAccount(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      kind: data.kind.present ? data.kind.value : this.kind,
      currency: data.currency.present ? data.currency.value : this.currency,
      openingBalanceMinor: data.openingBalanceMinor.present
          ? data.openingBalanceMinor.value
          : this.openingBalanceMinor,
      reconciledBalanceMinor: data.reconciledBalanceMinor.present
          ? data.reconciledBalanceMinor.value
          : this.reconciledBalanceMinor,
      reconciledAt: data.reconciledAt.present
          ? data.reconciledAt.value
          : this.reconciledAt,
      description: data.description.present
          ? data.description.value
          : this.description,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FinanceAccount(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('kind: $kind, ')
          ..write('currency: $currency, ')
          ..write('openingBalanceMinor: $openingBalanceMinor, ')
          ..write('reconciledBalanceMinor: $reconciledBalanceMinor, ')
          ..write('reconciledAt: $reconciledAt, ')
          ..write('description: $description')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    kind,
    currency,
    openingBalanceMinor,
    reconciledBalanceMinor,
    reconciledAt,
    description,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FinanceAccount &&
          other.id == this.id &&
          other.name == this.name &&
          other.kind == this.kind &&
          other.currency == this.currency &&
          other.openingBalanceMinor == this.openingBalanceMinor &&
          other.reconciledBalanceMinor == this.reconciledBalanceMinor &&
          other.reconciledAt == this.reconciledAt &&
          other.description == this.description);
}

class FinanceAccountsCompanion extends UpdateCompanion<FinanceAccount> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> kind;
  final Value<String> currency;
  final Value<int> openingBalanceMinor;
  final Value<int?> reconciledBalanceMinor;
  final Value<DateTime?> reconciledAt;
  final Value<String?> description;
  final Value<int> rowid;
  const FinanceAccountsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.kind = const Value.absent(),
    this.currency = const Value.absent(),
    this.openingBalanceMinor = const Value.absent(),
    this.reconciledBalanceMinor = const Value.absent(),
    this.reconciledAt = const Value.absent(),
    this.description = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FinanceAccountsCompanion.insert({
    required String id,
    required String name,
    required String kind,
    this.currency = const Value.absent(),
    this.openingBalanceMinor = const Value.absent(),
    this.reconciledBalanceMinor = const Value.absent(),
    this.reconciledAt = const Value.absent(),
    this.description = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       kind = Value(kind);
  static Insertable<FinanceAccount> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? kind,
    Expression<String>? currency,
    Expression<int>? openingBalanceMinor,
    Expression<int>? reconciledBalanceMinor,
    Expression<DateTime>? reconciledAt,
    Expression<String>? description,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (kind != null) 'kind': kind,
      if (currency != null) 'currency': currency,
      if (openingBalanceMinor != null)
        'opening_balance_minor': openingBalanceMinor,
      if (reconciledBalanceMinor != null)
        'reconciled_balance_minor': reconciledBalanceMinor,
      if (reconciledAt != null) 'reconciled_at': reconciledAt,
      if (description != null) 'description': description,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FinanceAccountsCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? kind,
    Value<String>? currency,
    Value<int>? openingBalanceMinor,
    Value<int?>? reconciledBalanceMinor,
    Value<DateTime?>? reconciledAt,
    Value<String?>? description,
    Value<int>? rowid,
  }) {
    return FinanceAccountsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      kind: kind ?? this.kind,
      currency: currency ?? this.currency,
      openingBalanceMinor: openingBalanceMinor ?? this.openingBalanceMinor,
      reconciledBalanceMinor:
          reconciledBalanceMinor ?? this.reconciledBalanceMinor,
      reconciledAt: reconciledAt ?? this.reconciledAt,
      description: description ?? this.description,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (currency.present) {
      map['currency'] = Variable<String>(currency.value);
    }
    if (openingBalanceMinor.present) {
      map['opening_balance_minor'] = Variable<int>(openingBalanceMinor.value);
    }
    if (reconciledBalanceMinor.present) {
      map['reconciled_balance_minor'] = Variable<int>(
        reconciledBalanceMinor.value,
      );
    }
    if (reconciledAt.present) {
      map['reconciled_at'] = Variable<DateTime>(reconciledAt.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FinanceAccountsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('kind: $kind, ')
          ..write('currency: $currency, ')
          ..write('openingBalanceMinor: $openingBalanceMinor, ')
          ..write('reconciledBalanceMinor: $reconciledBalanceMinor, ')
          ..write('reconciledAt: $reconciledAt, ')
          ..write('description: $description, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AppPreferencesTable extends AppPreferences
    with TableInfo<$AppPreferencesTable, AppPreference> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppPreferencesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [key, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_preferences';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppPreference> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  AppPreference map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppPreference(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
    );
  }

  @override
  $AppPreferencesTable createAlias(String alias) {
    return $AppPreferencesTable(attachedDatabase, alias);
  }
}

class AppPreference extends DataClass implements Insertable<AppPreference> {
  final String key;
  final String value;
  const AppPreference({required this.key, required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    return map;
  }

  AppPreferencesCompanion toCompanion(bool nullToAbsent) {
    return AppPreferencesCompanion(key: Value(key), value: Value(value));
  }

  factory AppPreference.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppPreference(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
    };
  }

  AppPreference copyWith({String? key, String? value}) =>
      AppPreference(key: key ?? this.key, value: value ?? this.value);
  AppPreference copyWithCompanion(AppPreferencesCompanion data) {
    return AppPreference(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppPreference(')
          ..write('key: $key, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppPreference &&
          other.key == this.key &&
          other.value == this.value);
}

class AppPreferencesCompanion extends UpdateCompanion<AppPreference> {
  final Value<String> key;
  final Value<String> value;
  final Value<int> rowid;
  const AppPreferencesCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AppPreferencesCompanion.insert({
    required String key,
    required String value,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       value = Value(value);
  static Insertable<AppPreference> custom({
    Expression<String>? key,
    Expression<String>? value,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AppPreferencesCompanion copyWith({
    Value<String>? key,
    Value<String>? value,
    Value<int>? rowid,
  }) {
    return AppPreferencesCompanion(
      key: key ?? this.key,
      value: value ?? this.value,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppPreferencesCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FinanceTransfersTable extends FinanceTransfers
    with TableInfo<$FinanceTransfersTable, FinanceTransfer> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FinanceTransfersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fromAccountMeta = const VerificationMeta(
    'fromAccount',
  );
  @override
  late final GeneratedColumn<String> fromAccount = GeneratedColumn<String>(
    'from_account',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _toAccountMeta = const VerificationMeta(
    'toAccount',
  );
  @override
  late final GeneratedColumn<String> toAccount = GeneratedColumn<String>(
    'to_account',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _currencyMeta = const VerificationMeta(
    'currency',
  );
  @override
  late final GeneratedColumn<String> currency = GeneratedColumn<String>(
    'currency',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amountMinorMeta = const VerificationMeta(
    'amountMinor',
  );
  @override
  late final GeneratedColumn<int> amountMinor = GeneratedColumn<int>(
    'amount_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _transferDateMeta = const VerificationMeta(
    'transferDate',
  );
  @override
  late final GeneratedColumn<DateTime> transferDate = GeneratedColumn<DateTime>(
    'transfer_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    fromAccount,
    toAccount,
    currency,
    amountMinor,
    transferDate,
    note,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'finance_transfers';
  @override
  VerificationContext validateIntegrity(
    Insertable<FinanceTransfer> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('from_account')) {
      context.handle(
        _fromAccountMeta,
        fromAccount.isAcceptableOrUnknown(
          data['from_account']!,
          _fromAccountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_fromAccountMeta);
    }
    if (data.containsKey('to_account')) {
      context.handle(
        _toAccountMeta,
        toAccount.isAcceptableOrUnknown(data['to_account']!, _toAccountMeta),
      );
    } else if (isInserting) {
      context.missing(_toAccountMeta);
    }
    if (data.containsKey('currency')) {
      context.handle(
        _currencyMeta,
        currency.isAcceptableOrUnknown(data['currency']!, _currencyMeta),
      );
    } else if (isInserting) {
      context.missing(_currencyMeta);
    }
    if (data.containsKey('amount_minor')) {
      context.handle(
        _amountMinorMeta,
        amountMinor.isAcceptableOrUnknown(
          data['amount_minor']!,
          _amountMinorMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_amountMinorMeta);
    }
    if (data.containsKey('transfer_date')) {
      context.handle(
        _transferDateMeta,
        transferDate.isAcceptableOrUnknown(
          data['transfer_date']!,
          _transferDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_transferDateMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FinanceTransfer map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FinanceTransfer(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      fromAccount: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}from_account'],
      )!,
      toAccount: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}to_account'],
      )!,
      currency: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency'],
      )!,
      amountMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_minor'],
      )!,
      transferDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}transfer_date'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
    );
  }

  @override
  $FinanceTransfersTable createAlias(String alias) {
    return $FinanceTransfersTable(attachedDatabase, alias);
  }
}

class FinanceTransfer extends DataClass implements Insertable<FinanceTransfer> {
  final String id;
  final String fromAccount;
  final String toAccount;
  final String currency;
  final int amountMinor;
  final DateTime transferDate;
  final String? note;
  const FinanceTransfer({
    required this.id,
    required this.fromAccount,
    required this.toAccount,
    required this.currency,
    required this.amountMinor,
    required this.transferDate,
    this.note,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['from_account'] = Variable<String>(fromAccount);
    map['to_account'] = Variable<String>(toAccount);
    map['currency'] = Variable<String>(currency);
    map['amount_minor'] = Variable<int>(amountMinor);
    map['transfer_date'] = Variable<DateTime>(transferDate);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    return map;
  }

  FinanceTransfersCompanion toCompanion(bool nullToAbsent) {
    return FinanceTransfersCompanion(
      id: Value(id),
      fromAccount: Value(fromAccount),
      toAccount: Value(toAccount),
      currency: Value(currency),
      amountMinor: Value(amountMinor),
      transferDate: Value(transferDate),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
    );
  }

  factory FinanceTransfer.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FinanceTransfer(
      id: serializer.fromJson<String>(json['id']),
      fromAccount: serializer.fromJson<String>(json['fromAccount']),
      toAccount: serializer.fromJson<String>(json['toAccount']),
      currency: serializer.fromJson<String>(json['currency']),
      amountMinor: serializer.fromJson<int>(json['amountMinor']),
      transferDate: serializer.fromJson<DateTime>(json['transferDate']),
      note: serializer.fromJson<String?>(json['note']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'fromAccount': serializer.toJson<String>(fromAccount),
      'toAccount': serializer.toJson<String>(toAccount),
      'currency': serializer.toJson<String>(currency),
      'amountMinor': serializer.toJson<int>(amountMinor),
      'transferDate': serializer.toJson<DateTime>(transferDate),
      'note': serializer.toJson<String?>(note),
    };
  }

  FinanceTransfer copyWith({
    String? id,
    String? fromAccount,
    String? toAccount,
    String? currency,
    int? amountMinor,
    DateTime? transferDate,
    Value<String?> note = const Value.absent(),
  }) => FinanceTransfer(
    id: id ?? this.id,
    fromAccount: fromAccount ?? this.fromAccount,
    toAccount: toAccount ?? this.toAccount,
    currency: currency ?? this.currency,
    amountMinor: amountMinor ?? this.amountMinor,
    transferDate: transferDate ?? this.transferDate,
    note: note.present ? note.value : this.note,
  );
  FinanceTransfer copyWithCompanion(FinanceTransfersCompanion data) {
    return FinanceTransfer(
      id: data.id.present ? data.id.value : this.id,
      fromAccount: data.fromAccount.present
          ? data.fromAccount.value
          : this.fromAccount,
      toAccount: data.toAccount.present ? data.toAccount.value : this.toAccount,
      currency: data.currency.present ? data.currency.value : this.currency,
      amountMinor: data.amountMinor.present
          ? data.amountMinor.value
          : this.amountMinor,
      transferDate: data.transferDate.present
          ? data.transferDate.value
          : this.transferDate,
      note: data.note.present ? data.note.value : this.note,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FinanceTransfer(')
          ..write('id: $id, ')
          ..write('fromAccount: $fromAccount, ')
          ..write('toAccount: $toAccount, ')
          ..write('currency: $currency, ')
          ..write('amountMinor: $amountMinor, ')
          ..write('transferDate: $transferDate, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    fromAccount,
    toAccount,
    currency,
    amountMinor,
    transferDate,
    note,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FinanceTransfer &&
          other.id == this.id &&
          other.fromAccount == this.fromAccount &&
          other.toAccount == this.toAccount &&
          other.currency == this.currency &&
          other.amountMinor == this.amountMinor &&
          other.transferDate == this.transferDate &&
          other.note == this.note);
}

class FinanceTransfersCompanion extends UpdateCompanion<FinanceTransfer> {
  final Value<String> id;
  final Value<String> fromAccount;
  final Value<String> toAccount;
  final Value<String> currency;
  final Value<int> amountMinor;
  final Value<DateTime> transferDate;
  final Value<String?> note;
  final Value<int> rowid;
  const FinanceTransfersCompanion({
    this.id = const Value.absent(),
    this.fromAccount = const Value.absent(),
    this.toAccount = const Value.absent(),
    this.currency = const Value.absent(),
    this.amountMinor = const Value.absent(),
    this.transferDate = const Value.absent(),
    this.note = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FinanceTransfersCompanion.insert({
    required String id,
    required String fromAccount,
    required String toAccount,
    required String currency,
    required int amountMinor,
    required DateTime transferDate,
    this.note = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       fromAccount = Value(fromAccount),
       toAccount = Value(toAccount),
       currency = Value(currency),
       amountMinor = Value(amountMinor),
       transferDate = Value(transferDate);
  static Insertable<FinanceTransfer> custom({
    Expression<String>? id,
    Expression<String>? fromAccount,
    Expression<String>? toAccount,
    Expression<String>? currency,
    Expression<int>? amountMinor,
    Expression<DateTime>? transferDate,
    Expression<String>? note,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (fromAccount != null) 'from_account': fromAccount,
      if (toAccount != null) 'to_account': toAccount,
      if (currency != null) 'currency': currency,
      if (amountMinor != null) 'amount_minor': amountMinor,
      if (transferDate != null) 'transfer_date': transferDate,
      if (note != null) 'note': note,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FinanceTransfersCompanion copyWith({
    Value<String>? id,
    Value<String>? fromAccount,
    Value<String>? toAccount,
    Value<String>? currency,
    Value<int>? amountMinor,
    Value<DateTime>? transferDate,
    Value<String?>? note,
    Value<int>? rowid,
  }) {
    return FinanceTransfersCompanion(
      id: id ?? this.id,
      fromAccount: fromAccount ?? this.fromAccount,
      toAccount: toAccount ?? this.toAccount,
      currency: currency ?? this.currency,
      amountMinor: amountMinor ?? this.amountMinor,
      transferDate: transferDate ?? this.transferDate,
      note: note ?? this.note,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (fromAccount.present) {
      map['from_account'] = Variable<String>(fromAccount.value);
    }
    if (toAccount.present) {
      map['to_account'] = Variable<String>(toAccount.value);
    }
    if (currency.present) {
      map['currency'] = Variable<String>(currency.value);
    }
    if (amountMinor.present) {
      map['amount_minor'] = Variable<int>(amountMinor.value);
    }
    if (transferDate.present) {
      map['transfer_date'] = Variable<DateTime>(transferDate.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FinanceTransfersCompanion(')
          ..write('id: $id, ')
          ..write('fromAccount: $fromAccount, ')
          ..write('toAccount: $toAccount, ')
          ..write('currency: $currency, ')
          ..write('amountMinor: $amountMinor, ')
          ..write('transferDate: $transferDate, ')
          ..write('note: $note, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FinanceCategoriesTable extends FinanceCategories
    with TableInfo<$FinanceCategoriesTable, FinanceCategory> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FinanceCategoriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _colorValueMeta = const VerificationMeta(
    'colorValue',
  );
  @override
  late final GeneratedColumn<int> colorValue = GeneratedColumn<int>(
    'color_value',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0xFF5A9A78),
  );
  static const VerificationMeta _archivedMeta = const VerificationMeta(
    'archived',
  );
  @override
  late final GeneratedColumn<bool> archived = GeneratedColumn<bool>(
    'archived',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("archived" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _iconNameMeta = const VerificationMeta(
    'iconName',
  );
  @override
  late final GeneratedColumn<String> iconName = GeneratedColumn<String>(
    'icon_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('category'),
  );
  static const VerificationMeta _parentNameMeta = const VerificationMeta(
    'parentName',
  );
  @override
  late final GeneratedColumn<String> parentName = GeneratedColumn<String>(
    'parent_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _defaultBudgetIdMeta = const VerificationMeta(
    'defaultBudgetId',
  );
  @override
  late final GeneratedColumn<String> defaultBudgetId = GeneratedColumn<String>(
    'default_budget_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    type,
    description,
    colorValue,
    archived,
    iconName,
    parentName,
    defaultBudgetId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'finance_categories';
  @override
  VerificationContext validateIntegrity(
    Insertable<FinanceCategory> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('color_value')) {
      context.handle(
        _colorValueMeta,
        colorValue.isAcceptableOrUnknown(data['color_value']!, _colorValueMeta),
      );
    }
    if (data.containsKey('archived')) {
      context.handle(
        _archivedMeta,
        archived.isAcceptableOrUnknown(data['archived']!, _archivedMeta),
      );
    }
    if (data.containsKey('icon_name')) {
      context.handle(
        _iconNameMeta,
        iconName.isAcceptableOrUnknown(data['icon_name']!, _iconNameMeta),
      );
    }
    if (data.containsKey('parent_name')) {
      context.handle(
        _parentNameMeta,
        parentName.isAcceptableOrUnknown(data['parent_name']!, _parentNameMeta),
      );
    }
    if (data.containsKey('default_budget_id')) {
      context.handle(
        _defaultBudgetIdMeta,
        defaultBudgetId.isAcceptableOrUnknown(
          data['default_budget_id']!,
          _defaultBudgetIdMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FinanceCategory map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FinanceCategory(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      colorValue: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}color_value'],
      )!,
      archived: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}archived'],
      )!,
      iconName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon_name'],
      )!,
      parentName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}parent_name'],
      ),
      defaultBudgetId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}default_budget_id'],
      ),
    );
  }

  @override
  $FinanceCategoriesTable createAlias(String alias) {
    return $FinanceCategoriesTable(attachedDatabase, alias);
  }
}

class FinanceCategory extends DataClass implements Insertable<FinanceCategory> {
  final String id;
  final String name;
  final String type;
  final String? description;
  final int colorValue;
  final bool archived;
  final String iconName;
  final String? parentName;
  final String? defaultBudgetId;
  const FinanceCategory({
    required this.id,
    required this.name,
    required this.type,
    this.description,
    required this.colorValue,
    required this.archived,
    required this.iconName,
    this.parentName,
    this.defaultBudgetId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['type'] = Variable<String>(type);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    map['color_value'] = Variable<int>(colorValue);
    map['archived'] = Variable<bool>(archived);
    map['icon_name'] = Variable<String>(iconName);
    if (!nullToAbsent || parentName != null) {
      map['parent_name'] = Variable<String>(parentName);
    }
    if (!nullToAbsent || defaultBudgetId != null) {
      map['default_budget_id'] = Variable<String>(defaultBudgetId);
    }
    return map;
  }

  FinanceCategoriesCompanion toCompanion(bool nullToAbsent) {
    return FinanceCategoriesCompanion(
      id: Value(id),
      name: Value(name),
      type: Value(type),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      colorValue: Value(colorValue),
      archived: Value(archived),
      iconName: Value(iconName),
      parentName: parentName == null && nullToAbsent
          ? const Value.absent()
          : Value(parentName),
      defaultBudgetId: defaultBudgetId == null && nullToAbsent
          ? const Value.absent()
          : Value(defaultBudgetId),
    );
  }

  factory FinanceCategory.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FinanceCategory(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      type: serializer.fromJson<String>(json['type']),
      description: serializer.fromJson<String?>(json['description']),
      colorValue: serializer.fromJson<int>(json['colorValue']),
      archived: serializer.fromJson<bool>(json['archived']),
      iconName: serializer.fromJson<String>(json['iconName']),
      parentName: serializer.fromJson<String?>(json['parentName']),
      defaultBudgetId: serializer.fromJson<String?>(json['defaultBudgetId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'type': serializer.toJson<String>(type),
      'description': serializer.toJson<String?>(description),
      'colorValue': serializer.toJson<int>(colorValue),
      'archived': serializer.toJson<bool>(archived),
      'iconName': serializer.toJson<String>(iconName),
      'parentName': serializer.toJson<String?>(parentName),
      'defaultBudgetId': serializer.toJson<String?>(defaultBudgetId),
    };
  }

  FinanceCategory copyWith({
    String? id,
    String? name,
    String? type,
    Value<String?> description = const Value.absent(),
    int? colorValue,
    bool? archived,
    String? iconName,
    Value<String?> parentName = const Value.absent(),
    Value<String?> defaultBudgetId = const Value.absent(),
  }) => FinanceCategory(
    id: id ?? this.id,
    name: name ?? this.name,
    type: type ?? this.type,
    description: description.present ? description.value : this.description,
    colorValue: colorValue ?? this.colorValue,
    archived: archived ?? this.archived,
    iconName: iconName ?? this.iconName,
    parentName: parentName.present ? parentName.value : this.parentName,
    defaultBudgetId: defaultBudgetId.present
        ? defaultBudgetId.value
        : this.defaultBudgetId,
  );
  FinanceCategory copyWithCompanion(FinanceCategoriesCompanion data) {
    return FinanceCategory(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      type: data.type.present ? data.type.value : this.type,
      description: data.description.present
          ? data.description.value
          : this.description,
      colorValue: data.colorValue.present
          ? data.colorValue.value
          : this.colorValue,
      archived: data.archived.present ? data.archived.value : this.archived,
      iconName: data.iconName.present ? data.iconName.value : this.iconName,
      parentName: data.parentName.present
          ? data.parentName.value
          : this.parentName,
      defaultBudgetId: data.defaultBudgetId.present
          ? data.defaultBudgetId.value
          : this.defaultBudgetId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FinanceCategory(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('description: $description, ')
          ..write('colorValue: $colorValue, ')
          ..write('archived: $archived, ')
          ..write('iconName: $iconName, ')
          ..write('parentName: $parentName, ')
          ..write('defaultBudgetId: $defaultBudgetId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    type,
    description,
    colorValue,
    archived,
    iconName,
    parentName,
    defaultBudgetId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FinanceCategory &&
          other.id == this.id &&
          other.name == this.name &&
          other.type == this.type &&
          other.description == this.description &&
          other.colorValue == this.colorValue &&
          other.archived == this.archived &&
          other.iconName == this.iconName &&
          other.parentName == this.parentName &&
          other.defaultBudgetId == this.defaultBudgetId);
}

class FinanceCategoriesCompanion extends UpdateCompanion<FinanceCategory> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> type;
  final Value<String?> description;
  final Value<int> colorValue;
  final Value<bool> archived;
  final Value<String> iconName;
  final Value<String?> parentName;
  final Value<String?> defaultBudgetId;
  final Value<int> rowid;
  const FinanceCategoriesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.type = const Value.absent(),
    this.description = const Value.absent(),
    this.colorValue = const Value.absent(),
    this.archived = const Value.absent(),
    this.iconName = const Value.absent(),
    this.parentName = const Value.absent(),
    this.defaultBudgetId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FinanceCategoriesCompanion.insert({
    required String id,
    required String name,
    required String type,
    this.description = const Value.absent(),
    this.colorValue = const Value.absent(),
    this.archived = const Value.absent(),
    this.iconName = const Value.absent(),
    this.parentName = const Value.absent(),
    this.defaultBudgetId = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       type = Value(type);
  static Insertable<FinanceCategory> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? type,
    Expression<String>? description,
    Expression<int>? colorValue,
    Expression<bool>? archived,
    Expression<String>? iconName,
    Expression<String>? parentName,
    Expression<String>? defaultBudgetId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (type != null) 'type': type,
      if (description != null) 'description': description,
      if (colorValue != null) 'color_value': colorValue,
      if (archived != null) 'archived': archived,
      if (iconName != null) 'icon_name': iconName,
      if (parentName != null) 'parent_name': parentName,
      if (defaultBudgetId != null) 'default_budget_id': defaultBudgetId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FinanceCategoriesCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? type,
    Value<String?>? description,
    Value<int>? colorValue,
    Value<bool>? archived,
    Value<String>? iconName,
    Value<String?>? parentName,
    Value<String?>? defaultBudgetId,
    Value<int>? rowid,
  }) {
    return FinanceCategoriesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      description: description ?? this.description,
      colorValue: colorValue ?? this.colorValue,
      archived: archived ?? this.archived,
      iconName: iconName ?? this.iconName,
      parentName: parentName ?? this.parentName,
      defaultBudgetId: defaultBudgetId ?? this.defaultBudgetId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (colorValue.present) {
      map['color_value'] = Variable<int>(colorValue.value);
    }
    if (archived.present) {
      map['archived'] = Variable<bool>(archived.value);
    }
    if (iconName.present) {
      map['icon_name'] = Variable<String>(iconName.value);
    }
    if (parentName.present) {
      map['parent_name'] = Variable<String>(parentName.value);
    }
    if (defaultBudgetId.present) {
      map['default_budget_id'] = Variable<String>(defaultBudgetId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FinanceCategoriesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('description: $description, ')
          ..write('colorValue: $colorValue, ')
          ..write('archived: $archived, ')
          ..write('iconName: $iconName, ')
          ..write('parentName: $parentName, ')
          ..write('defaultBudgetId: $defaultBudgetId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FinanceBudgetAlertEventsTable extends FinanceBudgetAlertEvents
    with TableInfo<$FinanceBudgetAlertEventsTable, FinanceBudgetAlertEvent> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FinanceBudgetAlertEventsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _budgetIdMeta = const VerificationMeta(
    'budgetId',
  );
  @override
  late final GeneratedColumn<String> budgetId = GeneratedColumn<String>(
    'budget_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _periodStartMeta = const VerificationMeta(
    'periodStart',
  );
  @override
  late final GeneratedColumn<DateTime> periodStart = GeneratedColumn<DateTime>(
    'period_start',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, budgetId, periodStart, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'finance_budget_alert_events';
  @override
  VerificationContext validateIntegrity(
    Insertable<FinanceBudgetAlertEvent> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('budget_id')) {
      context.handle(
        _budgetIdMeta,
        budgetId.isAcceptableOrUnknown(data['budget_id']!, _budgetIdMeta),
      );
    } else if (isInserting) {
      context.missing(_budgetIdMeta);
    }
    if (data.containsKey('period_start')) {
      context.handle(
        _periodStartMeta,
        periodStart.isAcceptableOrUnknown(
          data['period_start']!,
          _periodStartMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_periodStartMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FinanceBudgetAlertEvent map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FinanceBudgetAlertEvent(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      budgetId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}budget_id'],
      )!,
      periodStart: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}period_start'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $FinanceBudgetAlertEventsTable createAlias(String alias) {
    return $FinanceBudgetAlertEventsTable(attachedDatabase, alias);
  }
}

class FinanceBudgetAlertEvent extends DataClass
    implements Insertable<FinanceBudgetAlertEvent> {
  final String id;
  final String budgetId;
  final DateTime periodStart;
  final DateTime createdAt;
  const FinanceBudgetAlertEvent({
    required this.id,
    required this.budgetId,
    required this.periodStart,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['budget_id'] = Variable<String>(budgetId);
    map['period_start'] = Variable<DateTime>(periodStart);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  FinanceBudgetAlertEventsCompanion toCompanion(bool nullToAbsent) {
    return FinanceBudgetAlertEventsCompanion(
      id: Value(id),
      budgetId: Value(budgetId),
      periodStart: Value(periodStart),
      createdAt: Value(createdAt),
    );
  }

  factory FinanceBudgetAlertEvent.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FinanceBudgetAlertEvent(
      id: serializer.fromJson<String>(json['id']),
      budgetId: serializer.fromJson<String>(json['budgetId']),
      periodStart: serializer.fromJson<DateTime>(json['periodStart']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'budgetId': serializer.toJson<String>(budgetId),
      'periodStart': serializer.toJson<DateTime>(periodStart),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  FinanceBudgetAlertEvent copyWith({
    String? id,
    String? budgetId,
    DateTime? periodStart,
    DateTime? createdAt,
  }) => FinanceBudgetAlertEvent(
    id: id ?? this.id,
    budgetId: budgetId ?? this.budgetId,
    periodStart: periodStart ?? this.periodStart,
    createdAt: createdAt ?? this.createdAt,
  );
  FinanceBudgetAlertEvent copyWithCompanion(
    FinanceBudgetAlertEventsCompanion data,
  ) {
    return FinanceBudgetAlertEvent(
      id: data.id.present ? data.id.value : this.id,
      budgetId: data.budgetId.present ? data.budgetId.value : this.budgetId,
      periodStart: data.periodStart.present
          ? data.periodStart.value
          : this.periodStart,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FinanceBudgetAlertEvent(')
          ..write('id: $id, ')
          ..write('budgetId: $budgetId, ')
          ..write('periodStart: $periodStart, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, budgetId, periodStart, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FinanceBudgetAlertEvent &&
          other.id == this.id &&
          other.budgetId == this.budgetId &&
          other.periodStart == this.periodStart &&
          other.createdAt == this.createdAt);
}

class FinanceBudgetAlertEventsCompanion
    extends UpdateCompanion<FinanceBudgetAlertEvent> {
  final Value<String> id;
  final Value<String> budgetId;
  final Value<DateTime> periodStart;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const FinanceBudgetAlertEventsCompanion({
    this.id = const Value.absent(),
    this.budgetId = const Value.absent(),
    this.periodStart = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FinanceBudgetAlertEventsCompanion.insert({
    required String id,
    required String budgetId,
    required DateTime periodStart,
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       budgetId = Value(budgetId),
       periodStart = Value(periodStart),
       createdAt = Value(createdAt);
  static Insertable<FinanceBudgetAlertEvent> custom({
    Expression<String>? id,
    Expression<String>? budgetId,
    Expression<DateTime>? periodStart,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (budgetId != null) 'budget_id': budgetId,
      if (periodStart != null) 'period_start': periodStart,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FinanceBudgetAlertEventsCompanion copyWith({
    Value<String>? id,
    Value<String>? budgetId,
    Value<DateTime>? periodStart,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return FinanceBudgetAlertEventsCompanion(
      id: id ?? this.id,
      budgetId: budgetId ?? this.budgetId,
      periodStart: periodStart ?? this.periodStart,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (budgetId.present) {
      map['budget_id'] = Variable<String>(budgetId.value);
    }
    if (periodStart.present) {
      map['period_start'] = Variable<DateTime>(periodStart.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FinanceBudgetAlertEventsCompanion(')
          ..write('id: $id, ')
          ..write('budgetId: $budgetId, ')
          ..write('periodStart: $periodStart, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FinanceRecurringRulesTable extends FinanceRecurringRules
    with TableInfo<$FinanceRecurringRulesTable, FinanceRecurringRule> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FinanceRecurringRulesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _accountMeta = const VerificationMeta(
    'account',
  );
  @override
  late final GeneratedColumn<String> account = GeneratedColumn<String>(
    'account',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _currencyMeta = const VerificationMeta(
    'currency',
  );
  @override
  late final GeneratedColumn<String> currency = GeneratedColumn<String>(
    'currency',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amountMinorMeta = const VerificationMeta(
    'amountMinor',
  );
  @override
  late final GeneratedColumn<int> amountMinor = GeneratedColumn<int>(
    'amount_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _paymentMethodMeta = const VerificationMeta(
    'paymentMethod',
  );
  @override
  late final GeneratedColumn<String> paymentMethod = GeneratedColumn<String>(
    'payment_method',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _frequencyMeta = const VerificationMeta(
    'frequency',
  );
  @override
  late final GeneratedColumn<String> frequency = GeneratedColumn<String>(
    'frequency',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _intervalMeta = const VerificationMeta(
    'interval',
  );
  @override
  late final GeneratedColumn<int> interval = GeneratedColumn<int>(
    'interval',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _nextDateMeta = const VerificationMeta(
    'nextDate',
  );
  @override
  late final GeneratedColumn<DateTime> nextDate = GeneratedColumn<DateTime>(
    'next_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _activeMeta = const VerificationMeta('active');
  @override
  late final GeneratedColumn<bool> active = GeneratedColumn<bool>(
    'active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    kind,
    description,
    category,
    account,
    currency,
    amountMinor,
    paymentMethod,
    notes,
    frequency,
    interval,
    nextDate,
    active,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'finance_recurring_rules';
  @override
  VerificationContext validateIntegrity(
    Insertable<FinanceRecurringRule> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('account')) {
      context.handle(
        _accountMeta,
        account.isAcceptableOrUnknown(data['account']!, _accountMeta),
      );
    } else if (isInserting) {
      context.missing(_accountMeta);
    }
    if (data.containsKey('currency')) {
      context.handle(
        _currencyMeta,
        currency.isAcceptableOrUnknown(data['currency']!, _currencyMeta),
      );
    } else if (isInserting) {
      context.missing(_currencyMeta);
    }
    if (data.containsKey('amount_minor')) {
      context.handle(
        _amountMinorMeta,
        amountMinor.isAcceptableOrUnknown(
          data['amount_minor']!,
          _amountMinorMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_amountMinorMeta);
    }
    if (data.containsKey('payment_method')) {
      context.handle(
        _paymentMethodMeta,
        paymentMethod.isAcceptableOrUnknown(
          data['payment_method']!,
          _paymentMethodMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_paymentMethodMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('frequency')) {
      context.handle(
        _frequencyMeta,
        frequency.isAcceptableOrUnknown(data['frequency']!, _frequencyMeta),
      );
    } else if (isInserting) {
      context.missing(_frequencyMeta);
    }
    if (data.containsKey('interval')) {
      context.handle(
        _intervalMeta,
        interval.isAcceptableOrUnknown(data['interval']!, _intervalMeta),
      );
    }
    if (data.containsKey('next_date')) {
      context.handle(
        _nextDateMeta,
        nextDate.isAcceptableOrUnknown(data['next_date']!, _nextDateMeta),
      );
    } else if (isInserting) {
      context.missing(_nextDateMeta);
    }
    if (data.containsKey('active')) {
      context.handle(
        _activeMeta,
        active.isAcceptableOrUnknown(data['active']!, _activeMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FinanceRecurringRule map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FinanceRecurringRule(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      account: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}account'],
      )!,
      currency: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency'],
      )!,
      amountMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_minor'],
      )!,
      paymentMethod: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payment_method'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      frequency: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}frequency'],
      )!,
      interval: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}interval'],
      )!,
      nextDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}next_date'],
      )!,
      active: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}active'],
      )!,
    );
  }

  @override
  $FinanceRecurringRulesTable createAlias(String alias) {
    return $FinanceRecurringRulesTable(attachedDatabase, alias);
  }
}

class FinanceRecurringRule extends DataClass
    implements Insertable<FinanceRecurringRule> {
  final String id;
  final String kind;
  final String description;
  final String category;
  final String account;
  final String currency;
  final int amountMinor;
  final String paymentMethod;
  final String? notes;
  final String frequency;
  final int interval;
  final DateTime nextDate;
  final bool active;
  const FinanceRecurringRule({
    required this.id,
    required this.kind,
    required this.description,
    required this.category,
    required this.account,
    required this.currency,
    required this.amountMinor,
    required this.paymentMethod,
    this.notes,
    required this.frequency,
    required this.interval,
    required this.nextDate,
    required this.active,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['kind'] = Variable<String>(kind);
    map['description'] = Variable<String>(description);
    map['category'] = Variable<String>(category);
    map['account'] = Variable<String>(account);
    map['currency'] = Variable<String>(currency);
    map['amount_minor'] = Variable<int>(amountMinor);
    map['payment_method'] = Variable<String>(paymentMethod);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['frequency'] = Variable<String>(frequency);
    map['interval'] = Variable<int>(interval);
    map['next_date'] = Variable<DateTime>(nextDate);
    map['active'] = Variable<bool>(active);
    return map;
  }

  FinanceRecurringRulesCompanion toCompanion(bool nullToAbsent) {
    return FinanceRecurringRulesCompanion(
      id: Value(id),
      kind: Value(kind),
      description: Value(description),
      category: Value(category),
      account: Value(account),
      currency: Value(currency),
      amountMinor: Value(amountMinor),
      paymentMethod: Value(paymentMethod),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      frequency: Value(frequency),
      interval: Value(interval),
      nextDate: Value(nextDate),
      active: Value(active),
    );
  }

  factory FinanceRecurringRule.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FinanceRecurringRule(
      id: serializer.fromJson<String>(json['id']),
      kind: serializer.fromJson<String>(json['kind']),
      description: serializer.fromJson<String>(json['description']),
      category: serializer.fromJson<String>(json['category']),
      account: serializer.fromJson<String>(json['account']),
      currency: serializer.fromJson<String>(json['currency']),
      amountMinor: serializer.fromJson<int>(json['amountMinor']),
      paymentMethod: serializer.fromJson<String>(json['paymentMethod']),
      notes: serializer.fromJson<String?>(json['notes']),
      frequency: serializer.fromJson<String>(json['frequency']),
      interval: serializer.fromJson<int>(json['interval']),
      nextDate: serializer.fromJson<DateTime>(json['nextDate']),
      active: serializer.fromJson<bool>(json['active']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'kind': serializer.toJson<String>(kind),
      'description': serializer.toJson<String>(description),
      'category': serializer.toJson<String>(category),
      'account': serializer.toJson<String>(account),
      'currency': serializer.toJson<String>(currency),
      'amountMinor': serializer.toJson<int>(amountMinor),
      'paymentMethod': serializer.toJson<String>(paymentMethod),
      'notes': serializer.toJson<String?>(notes),
      'frequency': serializer.toJson<String>(frequency),
      'interval': serializer.toJson<int>(interval),
      'nextDate': serializer.toJson<DateTime>(nextDate),
      'active': serializer.toJson<bool>(active),
    };
  }

  FinanceRecurringRule copyWith({
    String? id,
    String? kind,
    String? description,
    String? category,
    String? account,
    String? currency,
    int? amountMinor,
    String? paymentMethod,
    Value<String?> notes = const Value.absent(),
    String? frequency,
    int? interval,
    DateTime? nextDate,
    bool? active,
  }) => FinanceRecurringRule(
    id: id ?? this.id,
    kind: kind ?? this.kind,
    description: description ?? this.description,
    category: category ?? this.category,
    account: account ?? this.account,
    currency: currency ?? this.currency,
    amountMinor: amountMinor ?? this.amountMinor,
    paymentMethod: paymentMethod ?? this.paymentMethod,
    notes: notes.present ? notes.value : this.notes,
    frequency: frequency ?? this.frequency,
    interval: interval ?? this.interval,
    nextDate: nextDate ?? this.nextDate,
    active: active ?? this.active,
  );
  FinanceRecurringRule copyWithCompanion(FinanceRecurringRulesCompanion data) {
    return FinanceRecurringRule(
      id: data.id.present ? data.id.value : this.id,
      kind: data.kind.present ? data.kind.value : this.kind,
      description: data.description.present
          ? data.description.value
          : this.description,
      category: data.category.present ? data.category.value : this.category,
      account: data.account.present ? data.account.value : this.account,
      currency: data.currency.present ? data.currency.value : this.currency,
      amountMinor: data.amountMinor.present
          ? data.amountMinor.value
          : this.amountMinor,
      paymentMethod: data.paymentMethod.present
          ? data.paymentMethod.value
          : this.paymentMethod,
      notes: data.notes.present ? data.notes.value : this.notes,
      frequency: data.frequency.present ? data.frequency.value : this.frequency,
      interval: data.interval.present ? data.interval.value : this.interval,
      nextDate: data.nextDate.present ? data.nextDate.value : this.nextDate,
      active: data.active.present ? data.active.value : this.active,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FinanceRecurringRule(')
          ..write('id: $id, ')
          ..write('kind: $kind, ')
          ..write('description: $description, ')
          ..write('category: $category, ')
          ..write('account: $account, ')
          ..write('currency: $currency, ')
          ..write('amountMinor: $amountMinor, ')
          ..write('paymentMethod: $paymentMethod, ')
          ..write('notes: $notes, ')
          ..write('frequency: $frequency, ')
          ..write('interval: $interval, ')
          ..write('nextDate: $nextDate, ')
          ..write('active: $active')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    kind,
    description,
    category,
    account,
    currency,
    amountMinor,
    paymentMethod,
    notes,
    frequency,
    interval,
    nextDate,
    active,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FinanceRecurringRule &&
          other.id == this.id &&
          other.kind == this.kind &&
          other.description == this.description &&
          other.category == this.category &&
          other.account == this.account &&
          other.currency == this.currency &&
          other.amountMinor == this.amountMinor &&
          other.paymentMethod == this.paymentMethod &&
          other.notes == this.notes &&
          other.frequency == this.frequency &&
          other.interval == this.interval &&
          other.nextDate == this.nextDate &&
          other.active == this.active);
}

class FinanceRecurringRulesCompanion
    extends UpdateCompanion<FinanceRecurringRule> {
  final Value<String> id;
  final Value<String> kind;
  final Value<String> description;
  final Value<String> category;
  final Value<String> account;
  final Value<String> currency;
  final Value<int> amountMinor;
  final Value<String> paymentMethod;
  final Value<String?> notes;
  final Value<String> frequency;
  final Value<int> interval;
  final Value<DateTime> nextDate;
  final Value<bool> active;
  final Value<int> rowid;
  const FinanceRecurringRulesCompanion({
    this.id = const Value.absent(),
    this.kind = const Value.absent(),
    this.description = const Value.absent(),
    this.category = const Value.absent(),
    this.account = const Value.absent(),
    this.currency = const Value.absent(),
    this.amountMinor = const Value.absent(),
    this.paymentMethod = const Value.absent(),
    this.notes = const Value.absent(),
    this.frequency = const Value.absent(),
    this.interval = const Value.absent(),
    this.nextDate = const Value.absent(),
    this.active = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FinanceRecurringRulesCompanion.insert({
    required String id,
    required String kind,
    required String description,
    required String category,
    required String account,
    required String currency,
    required int amountMinor,
    required String paymentMethod,
    this.notes = const Value.absent(),
    required String frequency,
    this.interval = const Value.absent(),
    required DateTime nextDate,
    this.active = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       kind = Value(kind),
       description = Value(description),
       category = Value(category),
       account = Value(account),
       currency = Value(currency),
       amountMinor = Value(amountMinor),
       paymentMethod = Value(paymentMethod),
       frequency = Value(frequency),
       nextDate = Value(nextDate);
  static Insertable<FinanceRecurringRule> custom({
    Expression<String>? id,
    Expression<String>? kind,
    Expression<String>? description,
    Expression<String>? category,
    Expression<String>? account,
    Expression<String>? currency,
    Expression<int>? amountMinor,
    Expression<String>? paymentMethod,
    Expression<String>? notes,
    Expression<String>? frequency,
    Expression<int>? interval,
    Expression<DateTime>? nextDate,
    Expression<bool>? active,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (kind != null) 'kind': kind,
      if (description != null) 'description': description,
      if (category != null) 'category': category,
      if (account != null) 'account': account,
      if (currency != null) 'currency': currency,
      if (amountMinor != null) 'amount_minor': amountMinor,
      if (paymentMethod != null) 'payment_method': paymentMethod,
      if (notes != null) 'notes': notes,
      if (frequency != null) 'frequency': frequency,
      if (interval != null) 'interval': interval,
      if (nextDate != null) 'next_date': nextDate,
      if (active != null) 'active': active,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FinanceRecurringRulesCompanion copyWith({
    Value<String>? id,
    Value<String>? kind,
    Value<String>? description,
    Value<String>? category,
    Value<String>? account,
    Value<String>? currency,
    Value<int>? amountMinor,
    Value<String>? paymentMethod,
    Value<String?>? notes,
    Value<String>? frequency,
    Value<int>? interval,
    Value<DateTime>? nextDate,
    Value<bool>? active,
    Value<int>? rowid,
  }) {
    return FinanceRecurringRulesCompanion(
      id: id ?? this.id,
      kind: kind ?? this.kind,
      description: description ?? this.description,
      category: category ?? this.category,
      account: account ?? this.account,
      currency: currency ?? this.currency,
      amountMinor: amountMinor ?? this.amountMinor,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      notes: notes ?? this.notes,
      frequency: frequency ?? this.frequency,
      interval: interval ?? this.interval,
      nextDate: nextDate ?? this.nextDate,
      active: active ?? this.active,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (account.present) {
      map['account'] = Variable<String>(account.value);
    }
    if (currency.present) {
      map['currency'] = Variable<String>(currency.value);
    }
    if (amountMinor.present) {
      map['amount_minor'] = Variable<int>(amountMinor.value);
    }
    if (paymentMethod.present) {
      map['payment_method'] = Variable<String>(paymentMethod.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (frequency.present) {
      map['frequency'] = Variable<String>(frequency.value);
    }
    if (interval.present) {
      map['interval'] = Variable<int>(interval.value);
    }
    if (nextDate.present) {
      map['next_date'] = Variable<DateTime>(nextDate.value);
    }
    if (active.present) {
      map['active'] = Variable<bool>(active.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FinanceRecurringRulesCompanion(')
          ..write('id: $id, ')
          ..write('kind: $kind, ')
          ..write('description: $description, ')
          ..write('category: $category, ')
          ..write('account: $account, ')
          ..write('currency: $currency, ')
          ..write('amountMinor: $amountMinor, ')
          ..write('paymentMethod: $paymentMethod, ')
          ..write('notes: $notes, ')
          ..write('frequency: $frequency, ')
          ..write('interval: $interval, ')
          ..write('nextDate: $nextDate, ')
          ..write('active: $active, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FinanceGoalContributionsTable extends FinanceGoalContributions
    with TableInfo<$FinanceGoalContributionsTable, FinanceGoalContribution> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FinanceGoalContributionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _goalIdMeta = const VerificationMeta('goalId');
  @override
  late final GeneratedColumn<String> goalId = GeneratedColumn<String>(
    'goal_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amountMinorMeta = const VerificationMeta(
    'amountMinor',
  );
  @override
  late final GeneratedColumn<int> amountMinor = GeneratedColumn<int>(
    'amount_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _contributionDateMeta = const VerificationMeta(
    'contributionDate',
  );
  @override
  late final GeneratedColumn<DateTime> contributionDate =
      GeneratedColumn<DateTime>(
        'contribution_date',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _methodMeta = const VerificationMeta('method');
  @override
  late final GeneratedColumn<String> method = GeneratedColumn<String>(
    'method',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('allocation'),
  );
  static const VerificationMeta _transferIdMeta = const VerificationMeta(
    'transferId',
  );
  @override
  late final GeneratedColumn<String> transferId = GeneratedColumn<String>(
    'transfer_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    goalId,
    amountMinor,
    contributionDate,
    notes,
    method,
    transferId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'finance_goal_contributions';
  @override
  VerificationContext validateIntegrity(
    Insertable<FinanceGoalContribution> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('goal_id')) {
      context.handle(
        _goalIdMeta,
        goalId.isAcceptableOrUnknown(data['goal_id']!, _goalIdMeta),
      );
    } else if (isInserting) {
      context.missing(_goalIdMeta);
    }
    if (data.containsKey('amount_minor')) {
      context.handle(
        _amountMinorMeta,
        amountMinor.isAcceptableOrUnknown(
          data['amount_minor']!,
          _amountMinorMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_amountMinorMeta);
    }
    if (data.containsKey('contribution_date')) {
      context.handle(
        _contributionDateMeta,
        contributionDate.isAcceptableOrUnknown(
          data['contribution_date']!,
          _contributionDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_contributionDateMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('method')) {
      context.handle(
        _methodMeta,
        method.isAcceptableOrUnknown(data['method']!, _methodMeta),
      );
    }
    if (data.containsKey('transfer_id')) {
      context.handle(
        _transferIdMeta,
        transferId.isAcceptableOrUnknown(data['transfer_id']!, _transferIdMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FinanceGoalContribution map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FinanceGoalContribution(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      goalId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}goal_id'],
      )!,
      amountMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_minor'],
      )!,
      contributionDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}contribution_date'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      method: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}method'],
      )!,
      transferId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}transfer_id'],
      ),
    );
  }

  @override
  $FinanceGoalContributionsTable createAlias(String alias) {
    return $FinanceGoalContributionsTable(attachedDatabase, alias);
  }
}

class FinanceGoalContribution extends DataClass
    implements Insertable<FinanceGoalContribution> {
  final String id;
  final String goalId;
  final int amountMinor;
  final DateTime contributionDate;
  final String? notes;
  final String method;
  final String? transferId;
  const FinanceGoalContribution({
    required this.id,
    required this.goalId,
    required this.amountMinor,
    required this.contributionDate,
    this.notes,
    required this.method,
    this.transferId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['goal_id'] = Variable<String>(goalId);
    map['amount_minor'] = Variable<int>(amountMinor);
    map['contribution_date'] = Variable<DateTime>(contributionDate);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['method'] = Variable<String>(method);
    if (!nullToAbsent || transferId != null) {
      map['transfer_id'] = Variable<String>(transferId);
    }
    return map;
  }

  FinanceGoalContributionsCompanion toCompanion(bool nullToAbsent) {
    return FinanceGoalContributionsCompanion(
      id: Value(id),
      goalId: Value(goalId),
      amountMinor: Value(amountMinor),
      contributionDate: Value(contributionDate),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      method: Value(method),
      transferId: transferId == null && nullToAbsent
          ? const Value.absent()
          : Value(transferId),
    );
  }

  factory FinanceGoalContribution.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FinanceGoalContribution(
      id: serializer.fromJson<String>(json['id']),
      goalId: serializer.fromJson<String>(json['goalId']),
      amountMinor: serializer.fromJson<int>(json['amountMinor']),
      contributionDate: serializer.fromJson<DateTime>(json['contributionDate']),
      notes: serializer.fromJson<String?>(json['notes']),
      method: serializer.fromJson<String>(json['method']),
      transferId: serializer.fromJson<String?>(json['transferId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'goalId': serializer.toJson<String>(goalId),
      'amountMinor': serializer.toJson<int>(amountMinor),
      'contributionDate': serializer.toJson<DateTime>(contributionDate),
      'notes': serializer.toJson<String?>(notes),
      'method': serializer.toJson<String>(method),
      'transferId': serializer.toJson<String?>(transferId),
    };
  }

  FinanceGoalContribution copyWith({
    String? id,
    String? goalId,
    int? amountMinor,
    DateTime? contributionDate,
    Value<String?> notes = const Value.absent(),
    String? method,
    Value<String?> transferId = const Value.absent(),
  }) => FinanceGoalContribution(
    id: id ?? this.id,
    goalId: goalId ?? this.goalId,
    amountMinor: amountMinor ?? this.amountMinor,
    contributionDate: contributionDate ?? this.contributionDate,
    notes: notes.present ? notes.value : this.notes,
    method: method ?? this.method,
    transferId: transferId.present ? transferId.value : this.transferId,
  );
  FinanceGoalContribution copyWithCompanion(
    FinanceGoalContributionsCompanion data,
  ) {
    return FinanceGoalContribution(
      id: data.id.present ? data.id.value : this.id,
      goalId: data.goalId.present ? data.goalId.value : this.goalId,
      amountMinor: data.amountMinor.present
          ? data.amountMinor.value
          : this.amountMinor,
      contributionDate: data.contributionDate.present
          ? data.contributionDate.value
          : this.contributionDate,
      notes: data.notes.present ? data.notes.value : this.notes,
      method: data.method.present ? data.method.value : this.method,
      transferId: data.transferId.present
          ? data.transferId.value
          : this.transferId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FinanceGoalContribution(')
          ..write('id: $id, ')
          ..write('goalId: $goalId, ')
          ..write('amountMinor: $amountMinor, ')
          ..write('contributionDate: $contributionDate, ')
          ..write('notes: $notes, ')
          ..write('method: $method, ')
          ..write('transferId: $transferId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    goalId,
    amountMinor,
    contributionDate,
    notes,
    method,
    transferId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FinanceGoalContribution &&
          other.id == this.id &&
          other.goalId == this.goalId &&
          other.amountMinor == this.amountMinor &&
          other.contributionDate == this.contributionDate &&
          other.notes == this.notes &&
          other.method == this.method &&
          other.transferId == this.transferId);
}

class FinanceGoalContributionsCompanion
    extends UpdateCompanion<FinanceGoalContribution> {
  final Value<String> id;
  final Value<String> goalId;
  final Value<int> amountMinor;
  final Value<DateTime> contributionDate;
  final Value<String?> notes;
  final Value<String> method;
  final Value<String?> transferId;
  final Value<int> rowid;
  const FinanceGoalContributionsCompanion({
    this.id = const Value.absent(),
    this.goalId = const Value.absent(),
    this.amountMinor = const Value.absent(),
    this.contributionDate = const Value.absent(),
    this.notes = const Value.absent(),
    this.method = const Value.absent(),
    this.transferId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FinanceGoalContributionsCompanion.insert({
    required String id,
    required String goalId,
    required int amountMinor,
    required DateTime contributionDate,
    this.notes = const Value.absent(),
    this.method = const Value.absent(),
    this.transferId = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       goalId = Value(goalId),
       amountMinor = Value(amountMinor),
       contributionDate = Value(contributionDate);
  static Insertable<FinanceGoalContribution> custom({
    Expression<String>? id,
    Expression<String>? goalId,
    Expression<int>? amountMinor,
    Expression<DateTime>? contributionDate,
    Expression<String>? notes,
    Expression<String>? method,
    Expression<String>? transferId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (goalId != null) 'goal_id': goalId,
      if (amountMinor != null) 'amount_minor': amountMinor,
      if (contributionDate != null) 'contribution_date': contributionDate,
      if (notes != null) 'notes': notes,
      if (method != null) 'method': method,
      if (transferId != null) 'transfer_id': transferId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FinanceGoalContributionsCompanion copyWith({
    Value<String>? id,
    Value<String>? goalId,
    Value<int>? amountMinor,
    Value<DateTime>? contributionDate,
    Value<String?>? notes,
    Value<String>? method,
    Value<String?>? transferId,
    Value<int>? rowid,
  }) {
    return FinanceGoalContributionsCompanion(
      id: id ?? this.id,
      goalId: goalId ?? this.goalId,
      amountMinor: amountMinor ?? this.amountMinor,
      contributionDate: contributionDate ?? this.contributionDate,
      notes: notes ?? this.notes,
      method: method ?? this.method,
      transferId: transferId ?? this.transferId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (goalId.present) {
      map['goal_id'] = Variable<String>(goalId.value);
    }
    if (amountMinor.present) {
      map['amount_minor'] = Variable<int>(amountMinor.value);
    }
    if (contributionDate.present) {
      map['contribution_date'] = Variable<DateTime>(contributionDate.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (method.present) {
      map['method'] = Variable<String>(method.value);
    }
    if (transferId.present) {
      map['transfer_id'] = Variable<String>(transferId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FinanceGoalContributionsCompanion(')
          ..write('id: $id, ')
          ..write('goalId: $goalId, ')
          ..write('amountMinor: $amountMinor, ')
          ..write('contributionDate: $contributionDate, ')
          ..write('notes: $notes, ')
          ..write('method: $method, ')
          ..write('transferId: $transferId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FinanceBudgetHistoryTable extends FinanceBudgetHistory
    with TableInfo<$FinanceBudgetHistoryTable, FinanceBudgetHistoryData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FinanceBudgetHistoryTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _budgetIdMeta = const VerificationMeta(
    'budgetId',
  );
  @override
  late final GeneratedColumn<String> budgetId = GeneratedColumn<String>(
    'budget_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _changedAtMeta = const VerificationMeta(
    'changedAt',
  );
  @override
  late final GeneratedColumn<DateTime> changedAt = GeneratedColumn<DateTime>(
    'changed_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _snapshotMeta = const VerificationMeta(
    'snapshot',
  );
  @override
  late final GeneratedColumn<String> snapshot = GeneratedColumn<String>(
    'snapshot',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _changeTypeMeta = const VerificationMeta(
    'changeType',
  );
  @override
  late final GeneratedColumn<String> changeType = GeneratedColumn<String>(
    'change_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    budgetId,
    changedAt,
    snapshot,
    changeType,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'finance_budget_history';
  @override
  VerificationContext validateIntegrity(
    Insertable<FinanceBudgetHistoryData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('budget_id')) {
      context.handle(
        _budgetIdMeta,
        budgetId.isAcceptableOrUnknown(data['budget_id']!, _budgetIdMeta),
      );
    } else if (isInserting) {
      context.missing(_budgetIdMeta);
    }
    if (data.containsKey('changed_at')) {
      context.handle(
        _changedAtMeta,
        changedAt.isAcceptableOrUnknown(data['changed_at']!, _changedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_changedAtMeta);
    }
    if (data.containsKey('snapshot')) {
      context.handle(
        _snapshotMeta,
        snapshot.isAcceptableOrUnknown(data['snapshot']!, _snapshotMeta),
      );
    } else if (isInserting) {
      context.missing(_snapshotMeta);
    }
    if (data.containsKey('change_type')) {
      context.handle(
        _changeTypeMeta,
        changeType.isAcceptableOrUnknown(data['change_type']!, _changeTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_changeTypeMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FinanceBudgetHistoryData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FinanceBudgetHistoryData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      budgetId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}budget_id'],
      )!,
      changedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}changed_at'],
      )!,
      snapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}snapshot'],
      )!,
      changeType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}change_type'],
      )!,
    );
  }

  @override
  $FinanceBudgetHistoryTable createAlias(String alias) {
    return $FinanceBudgetHistoryTable(attachedDatabase, alias);
  }
}

class FinanceBudgetHistoryData extends DataClass
    implements Insertable<FinanceBudgetHistoryData> {
  final String id;
  final String budgetId;
  final DateTime changedAt;
  final String snapshot;
  final String changeType;
  const FinanceBudgetHistoryData({
    required this.id,
    required this.budgetId,
    required this.changedAt,
    required this.snapshot,
    required this.changeType,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['budget_id'] = Variable<String>(budgetId);
    map['changed_at'] = Variable<DateTime>(changedAt);
    map['snapshot'] = Variable<String>(snapshot);
    map['change_type'] = Variable<String>(changeType);
    return map;
  }

  FinanceBudgetHistoryCompanion toCompanion(bool nullToAbsent) {
    return FinanceBudgetHistoryCompanion(
      id: Value(id),
      budgetId: Value(budgetId),
      changedAt: Value(changedAt),
      snapshot: Value(snapshot),
      changeType: Value(changeType),
    );
  }

  factory FinanceBudgetHistoryData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FinanceBudgetHistoryData(
      id: serializer.fromJson<String>(json['id']),
      budgetId: serializer.fromJson<String>(json['budgetId']),
      changedAt: serializer.fromJson<DateTime>(json['changedAt']),
      snapshot: serializer.fromJson<String>(json['snapshot']),
      changeType: serializer.fromJson<String>(json['changeType']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'budgetId': serializer.toJson<String>(budgetId),
      'changedAt': serializer.toJson<DateTime>(changedAt),
      'snapshot': serializer.toJson<String>(snapshot),
      'changeType': serializer.toJson<String>(changeType),
    };
  }

  FinanceBudgetHistoryData copyWith({
    String? id,
    String? budgetId,
    DateTime? changedAt,
    String? snapshot,
    String? changeType,
  }) => FinanceBudgetHistoryData(
    id: id ?? this.id,
    budgetId: budgetId ?? this.budgetId,
    changedAt: changedAt ?? this.changedAt,
    snapshot: snapshot ?? this.snapshot,
    changeType: changeType ?? this.changeType,
  );
  FinanceBudgetHistoryData copyWithCompanion(
    FinanceBudgetHistoryCompanion data,
  ) {
    return FinanceBudgetHistoryData(
      id: data.id.present ? data.id.value : this.id,
      budgetId: data.budgetId.present ? data.budgetId.value : this.budgetId,
      changedAt: data.changedAt.present ? data.changedAt.value : this.changedAt,
      snapshot: data.snapshot.present ? data.snapshot.value : this.snapshot,
      changeType: data.changeType.present
          ? data.changeType.value
          : this.changeType,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FinanceBudgetHistoryData(')
          ..write('id: $id, ')
          ..write('budgetId: $budgetId, ')
          ..write('changedAt: $changedAt, ')
          ..write('snapshot: $snapshot, ')
          ..write('changeType: $changeType')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, budgetId, changedAt, snapshot, changeType);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FinanceBudgetHistoryData &&
          other.id == this.id &&
          other.budgetId == this.budgetId &&
          other.changedAt == this.changedAt &&
          other.snapshot == this.snapshot &&
          other.changeType == this.changeType);
}

class FinanceBudgetHistoryCompanion
    extends UpdateCompanion<FinanceBudgetHistoryData> {
  final Value<String> id;
  final Value<String> budgetId;
  final Value<DateTime> changedAt;
  final Value<String> snapshot;
  final Value<String> changeType;
  final Value<int> rowid;
  const FinanceBudgetHistoryCompanion({
    this.id = const Value.absent(),
    this.budgetId = const Value.absent(),
    this.changedAt = const Value.absent(),
    this.snapshot = const Value.absent(),
    this.changeType = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FinanceBudgetHistoryCompanion.insert({
    required String id,
    required String budgetId,
    required DateTime changedAt,
    required String snapshot,
    required String changeType,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       budgetId = Value(budgetId),
       changedAt = Value(changedAt),
       snapshot = Value(snapshot),
       changeType = Value(changeType);
  static Insertable<FinanceBudgetHistoryData> custom({
    Expression<String>? id,
    Expression<String>? budgetId,
    Expression<DateTime>? changedAt,
    Expression<String>? snapshot,
    Expression<String>? changeType,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (budgetId != null) 'budget_id': budgetId,
      if (changedAt != null) 'changed_at': changedAt,
      if (snapshot != null) 'snapshot': snapshot,
      if (changeType != null) 'change_type': changeType,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FinanceBudgetHistoryCompanion copyWith({
    Value<String>? id,
    Value<String>? budgetId,
    Value<DateTime>? changedAt,
    Value<String>? snapshot,
    Value<String>? changeType,
    Value<int>? rowid,
  }) {
    return FinanceBudgetHistoryCompanion(
      id: id ?? this.id,
      budgetId: budgetId ?? this.budgetId,
      changedAt: changedAt ?? this.changedAt,
      snapshot: snapshot ?? this.snapshot,
      changeType: changeType ?? this.changeType,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (budgetId.present) {
      map['budget_id'] = Variable<String>(budgetId.value);
    }
    if (changedAt.present) {
      map['changed_at'] = Variable<DateTime>(changedAt.value);
    }
    if (snapshot.present) {
      map['snapshot'] = Variable<String>(snapshot.value);
    }
    if (changeType.present) {
      map['change_type'] = Variable<String>(changeType.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FinanceBudgetHistoryCompanion(')
          ..write('id: $id, ')
          ..write('budgetId: $budgetId, ')
          ..write('changedAt: $changedAt, ')
          ..write('snapshot: $snapshot, ')
          ..write('changeType: $changeType, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FinanceReconciliationsTable extends FinanceReconciliations
    with TableInfo<$FinanceReconciliationsTable, FinanceReconciliation> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FinanceReconciliationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _accountIdMeta = const VerificationMeta(
    'accountId',
  );
  @override
  late final GeneratedColumn<String> accountId = GeneratedColumn<String>(
    'account_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ledgerBalanceMinorMeta =
      const VerificationMeta('ledgerBalanceMinor');
  @override
  late final GeneratedColumn<int> ledgerBalanceMinor = GeneratedColumn<int>(
    'ledger_balance_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statementBalanceMinorMeta =
      const VerificationMeta('statementBalanceMinor');
  @override
  late final GeneratedColumn<int> statementBalanceMinor = GeneratedColumn<int>(
    'statement_balance_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _differenceMinorMeta = const VerificationMeta(
    'differenceMinor',
  );
  @override
  late final GeneratedColumn<int> differenceMinor = GeneratedColumn<int>(
    'difference_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _reasonMeta = const VerificationMeta('reason');
  @override
  late final GeneratedColumn<String> reason = GeneratedColumn<String>(
    'reason',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _reconciledAtMeta = const VerificationMeta(
    'reconciledAt',
  );
  @override
  late final GeneratedColumn<DateTime> reconciledAt = GeneratedColumn<DateTime>(
    'reconciled_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    accountId,
    ledgerBalanceMinor,
    statementBalanceMinor,
    differenceMinor,
    reason,
    reconciledAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'finance_reconciliations';
  @override
  VerificationContext validateIntegrity(
    Insertable<FinanceReconciliation> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('account_id')) {
      context.handle(
        _accountIdMeta,
        accountId.isAcceptableOrUnknown(data['account_id']!, _accountIdMeta),
      );
    } else if (isInserting) {
      context.missing(_accountIdMeta);
    }
    if (data.containsKey('ledger_balance_minor')) {
      context.handle(
        _ledgerBalanceMinorMeta,
        ledgerBalanceMinor.isAcceptableOrUnknown(
          data['ledger_balance_minor']!,
          _ledgerBalanceMinorMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_ledgerBalanceMinorMeta);
    }
    if (data.containsKey('statement_balance_minor')) {
      context.handle(
        _statementBalanceMinorMeta,
        statementBalanceMinor.isAcceptableOrUnknown(
          data['statement_balance_minor']!,
          _statementBalanceMinorMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_statementBalanceMinorMeta);
    }
    if (data.containsKey('difference_minor')) {
      context.handle(
        _differenceMinorMeta,
        differenceMinor.isAcceptableOrUnknown(
          data['difference_minor']!,
          _differenceMinorMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_differenceMinorMeta);
    }
    if (data.containsKey('reason')) {
      context.handle(
        _reasonMeta,
        reason.isAcceptableOrUnknown(data['reason']!, _reasonMeta),
      );
    }
    if (data.containsKey('reconciled_at')) {
      context.handle(
        _reconciledAtMeta,
        reconciledAt.isAcceptableOrUnknown(
          data['reconciled_at']!,
          _reconciledAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_reconciledAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FinanceReconciliation map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FinanceReconciliation(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      accountId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}account_id'],
      )!,
      ledgerBalanceMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ledger_balance_minor'],
      )!,
      statementBalanceMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}statement_balance_minor'],
      )!,
      differenceMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}difference_minor'],
      )!,
      reason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reason'],
      ),
      reconciledAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}reconciled_at'],
      )!,
    );
  }

  @override
  $FinanceReconciliationsTable createAlias(String alias) {
    return $FinanceReconciliationsTable(attachedDatabase, alias);
  }
}

class FinanceReconciliation extends DataClass
    implements Insertable<FinanceReconciliation> {
  final String id;
  final String accountId;
  final int ledgerBalanceMinor;
  final int statementBalanceMinor;
  final int differenceMinor;
  final String? reason;
  final DateTime reconciledAt;
  const FinanceReconciliation({
    required this.id,
    required this.accountId,
    required this.ledgerBalanceMinor,
    required this.statementBalanceMinor,
    required this.differenceMinor,
    this.reason,
    required this.reconciledAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['account_id'] = Variable<String>(accountId);
    map['ledger_balance_minor'] = Variable<int>(ledgerBalanceMinor);
    map['statement_balance_minor'] = Variable<int>(statementBalanceMinor);
    map['difference_minor'] = Variable<int>(differenceMinor);
    if (!nullToAbsent || reason != null) {
      map['reason'] = Variable<String>(reason);
    }
    map['reconciled_at'] = Variable<DateTime>(reconciledAt);
    return map;
  }

  FinanceReconciliationsCompanion toCompanion(bool nullToAbsent) {
    return FinanceReconciliationsCompanion(
      id: Value(id),
      accountId: Value(accountId),
      ledgerBalanceMinor: Value(ledgerBalanceMinor),
      statementBalanceMinor: Value(statementBalanceMinor),
      differenceMinor: Value(differenceMinor),
      reason: reason == null && nullToAbsent
          ? const Value.absent()
          : Value(reason),
      reconciledAt: Value(reconciledAt),
    );
  }

  factory FinanceReconciliation.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FinanceReconciliation(
      id: serializer.fromJson<String>(json['id']),
      accountId: serializer.fromJson<String>(json['accountId']),
      ledgerBalanceMinor: serializer.fromJson<int>(json['ledgerBalanceMinor']),
      statementBalanceMinor: serializer.fromJson<int>(
        json['statementBalanceMinor'],
      ),
      differenceMinor: serializer.fromJson<int>(json['differenceMinor']),
      reason: serializer.fromJson<String?>(json['reason']),
      reconciledAt: serializer.fromJson<DateTime>(json['reconciledAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'accountId': serializer.toJson<String>(accountId),
      'ledgerBalanceMinor': serializer.toJson<int>(ledgerBalanceMinor),
      'statementBalanceMinor': serializer.toJson<int>(statementBalanceMinor),
      'differenceMinor': serializer.toJson<int>(differenceMinor),
      'reason': serializer.toJson<String?>(reason),
      'reconciledAt': serializer.toJson<DateTime>(reconciledAt),
    };
  }

  FinanceReconciliation copyWith({
    String? id,
    String? accountId,
    int? ledgerBalanceMinor,
    int? statementBalanceMinor,
    int? differenceMinor,
    Value<String?> reason = const Value.absent(),
    DateTime? reconciledAt,
  }) => FinanceReconciliation(
    id: id ?? this.id,
    accountId: accountId ?? this.accountId,
    ledgerBalanceMinor: ledgerBalanceMinor ?? this.ledgerBalanceMinor,
    statementBalanceMinor: statementBalanceMinor ?? this.statementBalanceMinor,
    differenceMinor: differenceMinor ?? this.differenceMinor,
    reason: reason.present ? reason.value : this.reason,
    reconciledAt: reconciledAt ?? this.reconciledAt,
  );
  FinanceReconciliation copyWithCompanion(
    FinanceReconciliationsCompanion data,
  ) {
    return FinanceReconciliation(
      id: data.id.present ? data.id.value : this.id,
      accountId: data.accountId.present ? data.accountId.value : this.accountId,
      ledgerBalanceMinor: data.ledgerBalanceMinor.present
          ? data.ledgerBalanceMinor.value
          : this.ledgerBalanceMinor,
      statementBalanceMinor: data.statementBalanceMinor.present
          ? data.statementBalanceMinor.value
          : this.statementBalanceMinor,
      differenceMinor: data.differenceMinor.present
          ? data.differenceMinor.value
          : this.differenceMinor,
      reason: data.reason.present ? data.reason.value : this.reason,
      reconciledAt: data.reconciledAt.present
          ? data.reconciledAt.value
          : this.reconciledAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FinanceReconciliation(')
          ..write('id: $id, ')
          ..write('accountId: $accountId, ')
          ..write('ledgerBalanceMinor: $ledgerBalanceMinor, ')
          ..write('statementBalanceMinor: $statementBalanceMinor, ')
          ..write('differenceMinor: $differenceMinor, ')
          ..write('reason: $reason, ')
          ..write('reconciledAt: $reconciledAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    accountId,
    ledgerBalanceMinor,
    statementBalanceMinor,
    differenceMinor,
    reason,
    reconciledAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FinanceReconciliation &&
          other.id == this.id &&
          other.accountId == this.accountId &&
          other.ledgerBalanceMinor == this.ledgerBalanceMinor &&
          other.statementBalanceMinor == this.statementBalanceMinor &&
          other.differenceMinor == this.differenceMinor &&
          other.reason == this.reason &&
          other.reconciledAt == this.reconciledAt);
}

class FinanceReconciliationsCompanion
    extends UpdateCompanion<FinanceReconciliation> {
  final Value<String> id;
  final Value<String> accountId;
  final Value<int> ledgerBalanceMinor;
  final Value<int> statementBalanceMinor;
  final Value<int> differenceMinor;
  final Value<String?> reason;
  final Value<DateTime> reconciledAt;
  final Value<int> rowid;
  const FinanceReconciliationsCompanion({
    this.id = const Value.absent(),
    this.accountId = const Value.absent(),
    this.ledgerBalanceMinor = const Value.absent(),
    this.statementBalanceMinor = const Value.absent(),
    this.differenceMinor = const Value.absent(),
    this.reason = const Value.absent(),
    this.reconciledAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FinanceReconciliationsCompanion.insert({
    required String id,
    required String accountId,
    required int ledgerBalanceMinor,
    required int statementBalanceMinor,
    required int differenceMinor,
    this.reason = const Value.absent(),
    required DateTime reconciledAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       accountId = Value(accountId),
       ledgerBalanceMinor = Value(ledgerBalanceMinor),
       statementBalanceMinor = Value(statementBalanceMinor),
       differenceMinor = Value(differenceMinor),
       reconciledAt = Value(reconciledAt);
  static Insertable<FinanceReconciliation> custom({
    Expression<String>? id,
    Expression<String>? accountId,
    Expression<int>? ledgerBalanceMinor,
    Expression<int>? statementBalanceMinor,
    Expression<int>? differenceMinor,
    Expression<String>? reason,
    Expression<DateTime>? reconciledAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (accountId != null) 'account_id': accountId,
      if (ledgerBalanceMinor != null)
        'ledger_balance_minor': ledgerBalanceMinor,
      if (statementBalanceMinor != null)
        'statement_balance_minor': statementBalanceMinor,
      if (differenceMinor != null) 'difference_minor': differenceMinor,
      if (reason != null) 'reason': reason,
      if (reconciledAt != null) 'reconciled_at': reconciledAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FinanceReconciliationsCompanion copyWith({
    Value<String>? id,
    Value<String>? accountId,
    Value<int>? ledgerBalanceMinor,
    Value<int>? statementBalanceMinor,
    Value<int>? differenceMinor,
    Value<String?>? reason,
    Value<DateTime>? reconciledAt,
    Value<int>? rowid,
  }) {
    return FinanceReconciliationsCompanion(
      id: id ?? this.id,
      accountId: accountId ?? this.accountId,
      ledgerBalanceMinor: ledgerBalanceMinor ?? this.ledgerBalanceMinor,
      statementBalanceMinor:
          statementBalanceMinor ?? this.statementBalanceMinor,
      differenceMinor: differenceMinor ?? this.differenceMinor,
      reason: reason ?? this.reason,
      reconciledAt: reconciledAt ?? this.reconciledAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (accountId.present) {
      map['account_id'] = Variable<String>(accountId.value);
    }
    if (ledgerBalanceMinor.present) {
      map['ledger_balance_minor'] = Variable<int>(ledgerBalanceMinor.value);
    }
    if (statementBalanceMinor.present) {
      map['statement_balance_minor'] = Variable<int>(
        statementBalanceMinor.value,
      );
    }
    if (differenceMinor.present) {
      map['difference_minor'] = Variable<int>(differenceMinor.value);
    }
    if (reason.present) {
      map['reason'] = Variable<String>(reason.value);
    }
    if (reconciledAt.present) {
      map['reconciled_at'] = Variable<DateTime>(reconciledAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FinanceReconciliationsCompanion(')
          ..write('id: $id, ')
          ..write('accountId: $accountId, ')
          ..write('ledgerBalanceMinor: $ledgerBalanceMinor, ')
          ..write('statementBalanceMinor: $statementBalanceMinor, ')
          ..write('differenceMinor: $differenceMinor, ')
          ..write('reason: $reason, ')
          ..write('reconciledAt: $reconciledAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$WispenDatabase extends GeneratedDatabase {
  _$WispenDatabase(QueryExecutor e) : super(e);
  $WispenDatabaseManager get managers => $WispenDatabaseManager(this);
  late final $FinanceTransactionsTable financeTransactions =
      $FinanceTransactionsTable(this);
  late final $FinanceBudgetsTable financeBudgets = $FinanceBudgetsTable(this);
  late final $FinanceGoalsTable financeGoals = $FinanceGoalsTable(this);
  late final $FinanceAccountsTable financeAccounts = $FinanceAccountsTable(
    this,
  );
  late final $AppPreferencesTable appPreferences = $AppPreferencesTable(this);
  late final $FinanceTransfersTable financeTransfers = $FinanceTransfersTable(
    this,
  );
  late final $FinanceCategoriesTable financeCategories =
      $FinanceCategoriesTable(this);
  late final $FinanceBudgetAlertEventsTable financeBudgetAlertEvents =
      $FinanceBudgetAlertEventsTable(this);
  late final $FinanceRecurringRulesTable financeRecurringRules =
      $FinanceRecurringRulesTable(this);
  late final $FinanceGoalContributionsTable financeGoalContributions =
      $FinanceGoalContributionsTable(this);
  late final $FinanceBudgetHistoryTable financeBudgetHistory =
      $FinanceBudgetHistoryTable(this);
  late final $FinanceReconciliationsTable financeReconciliations =
      $FinanceReconciliationsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    financeTransactions,
    financeBudgets,
    financeGoals,
    financeAccounts,
    appPreferences,
    financeTransfers,
    financeCategories,
    financeBudgetAlertEvents,
    financeRecurringRules,
    financeGoalContributions,
    financeBudgetHistory,
    financeReconciliations,
  ];
}

typedef $$FinanceTransactionsTableCreateCompanionBuilder =
    FinanceTransactionsCompanion Function({
      required String id,
      required String kind,
      required String description,
      Value<String?> source,
      required String category,
      required String account,
      Value<String> currency,
      required int amountMinor,
      required DateTime transactionDate,
      Value<String> paymentMethod,
      Value<String?> notes,
      Value<String?> budgetId,
      Value<Uint8List?> attachment,
      Value<String?> attachmentName,
      Value<bool> deleted,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$FinanceTransactionsTableUpdateCompanionBuilder =
    FinanceTransactionsCompanion Function({
      Value<String> id,
      Value<String> kind,
      Value<String> description,
      Value<String?> source,
      Value<String> category,
      Value<String> account,
      Value<String> currency,
      Value<int> amountMinor,
      Value<DateTime> transactionDate,
      Value<String> paymentMethod,
      Value<String?> notes,
      Value<String?> budgetId,
      Value<Uint8List?> attachment,
      Value<String?> attachmentName,
      Value<bool> deleted,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$FinanceTransactionsTableFilterComposer
    extends Composer<_$WispenDatabase, $FinanceTransactionsTable> {
  $$FinanceTransactionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get account => $composableBuilder(
    column: $table.account,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currency => $composableBuilder(
    column: $table.currency,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amountMinor => $composableBuilder(
    column: $table.amountMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get transactionDate => $composableBuilder(
    column: $table.transactionDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get paymentMethod => $composableBuilder(
    column: $table.paymentMethod,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get budgetId => $composableBuilder(
    column: $table.budgetId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<Uint8List> get attachment => $composableBuilder(
    column: $table.attachment,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get attachmentName => $composableBuilder(
    column: $table.attachmentName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FinanceTransactionsTableOrderingComposer
    extends Composer<_$WispenDatabase, $FinanceTransactionsTable> {
  $$FinanceTransactionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get account => $composableBuilder(
    column: $table.account,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currency => $composableBuilder(
    column: $table.currency,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amountMinor => $composableBuilder(
    column: $table.amountMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get transactionDate => $composableBuilder(
    column: $table.transactionDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get paymentMethod => $composableBuilder(
    column: $table.paymentMethod,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get budgetId => $composableBuilder(
    column: $table.budgetId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<Uint8List> get attachment => $composableBuilder(
    column: $table.attachment,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get attachmentName => $composableBuilder(
    column: $table.attachmentName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FinanceTransactionsTableAnnotationComposer
    extends Composer<_$WispenDatabase, $FinanceTransactionsTable> {
  $$FinanceTransactionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get account =>
      $composableBuilder(column: $table.account, builder: (column) => column);

  GeneratedColumn<String> get currency =>
      $composableBuilder(column: $table.currency, builder: (column) => column);

  GeneratedColumn<int> get amountMinor => $composableBuilder(
    column: $table.amountMinor,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get transactionDate => $composableBuilder(
    column: $table.transactionDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get paymentMethod => $composableBuilder(
    column: $table.paymentMethod,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get budgetId =>
      $composableBuilder(column: $table.budgetId, builder: (column) => column);

  GeneratedColumn<Uint8List> get attachment => $composableBuilder(
    column: $table.attachment,
    builder: (column) => column,
  );

  GeneratedColumn<String> get attachmentName => $composableBuilder(
    column: $table.attachmentName,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$FinanceTransactionsTableTableManager
    extends
        RootTableManager<
          _$WispenDatabase,
          $FinanceTransactionsTable,
          FinanceTransaction,
          $$FinanceTransactionsTableFilterComposer,
          $$FinanceTransactionsTableOrderingComposer,
          $$FinanceTransactionsTableAnnotationComposer,
          $$FinanceTransactionsTableCreateCompanionBuilder,
          $$FinanceTransactionsTableUpdateCompanionBuilder,
          (
            FinanceTransaction,
            BaseReferences<
              _$WispenDatabase,
              $FinanceTransactionsTable,
              FinanceTransaction
            >,
          ),
          FinanceTransaction,
          PrefetchHooks Function()
        > {
  $$FinanceTransactionsTableTableManager(
    _$WispenDatabase db,
    $FinanceTransactionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FinanceTransactionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FinanceTransactionsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$FinanceTransactionsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<String?> source = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> account = const Value.absent(),
                Value<String> currency = const Value.absent(),
                Value<int> amountMinor = const Value.absent(),
                Value<DateTime> transactionDate = const Value.absent(),
                Value<String> paymentMethod = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String?> budgetId = const Value.absent(),
                Value<Uint8List?> attachment = const Value.absent(),
                Value<String?> attachmentName = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FinanceTransactionsCompanion(
                id: id,
                kind: kind,
                description: description,
                source: source,
                category: category,
                account: account,
                currency: currency,
                amountMinor: amountMinor,
                transactionDate: transactionDate,
                paymentMethod: paymentMethod,
                notes: notes,
                budgetId: budgetId,
                attachment: attachment,
                attachmentName: attachmentName,
                deleted: deleted,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String kind,
                required String description,
                Value<String?> source = const Value.absent(),
                required String category,
                required String account,
                Value<String> currency = const Value.absent(),
                required int amountMinor,
                required DateTime transactionDate,
                Value<String> paymentMethod = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String?> budgetId = const Value.absent(),
                Value<Uint8List?> attachment = const Value.absent(),
                Value<String?> attachmentName = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => FinanceTransactionsCompanion.insert(
                id: id,
                kind: kind,
                description: description,
                source: source,
                category: category,
                account: account,
                currency: currency,
                amountMinor: amountMinor,
                transactionDate: transactionDate,
                paymentMethod: paymentMethod,
                notes: notes,
                budgetId: budgetId,
                attachment: attachment,
                attachmentName: attachmentName,
                deleted: deleted,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FinanceTransactionsTable, FinanceTransaction>(
                    table,
                  ),
                  BaseReferences<
                    _$WispenDatabase,
                    $FinanceTransactionsTable,
                    FinanceTransaction
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FinanceTransactionsTableProcessedTableManager =
    ProcessedTableManager<
      _$WispenDatabase,
      $FinanceTransactionsTable,
      FinanceTransaction,
      $$FinanceTransactionsTableFilterComposer,
      $$FinanceTransactionsTableOrderingComposer,
      $$FinanceTransactionsTableAnnotationComposer,
      $$FinanceTransactionsTableCreateCompanionBuilder,
      $$FinanceTransactionsTableUpdateCompanionBuilder,
      (
        FinanceTransaction,
        BaseReferences<
          _$WispenDatabase,
          $FinanceTransactionsTable,
          FinanceTransaction
        >,
      ),
      FinanceTransaction,
      PrefetchHooks Function()
    >;
typedef $$FinanceBudgetsTableCreateCompanionBuilder =
    FinanceBudgetsCompanion Function({
      required String id,
      required String name,
      required String category,
      Value<String> currency,
      required int amountMinor,
      required String period,
      Value<int> alertPercent,
      Value<bool> active,
      Value<String> status,
      required DateTime startDate,
      Value<DateTime?> endDate,
      Value<String?> description,
      Value<bool> rollover,
      Value<int?> rolloverCapMinor,
      Value<String> periodAnchorRule,
      Value<String> alertThresholds,
      Value<int> rowid,
    });
typedef $$FinanceBudgetsTableUpdateCompanionBuilder =
    FinanceBudgetsCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<String> category,
      Value<String> currency,
      Value<int> amountMinor,
      Value<String> period,
      Value<int> alertPercent,
      Value<bool> active,
      Value<String> status,
      Value<DateTime> startDate,
      Value<DateTime?> endDate,
      Value<String?> description,
      Value<bool> rollover,
      Value<int?> rolloverCapMinor,
      Value<String> periodAnchorRule,
      Value<String> alertThresholds,
      Value<int> rowid,
    });

class $$FinanceBudgetsTableFilterComposer
    extends Composer<_$WispenDatabase, $FinanceBudgetsTable> {
  $$FinanceBudgetsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currency => $composableBuilder(
    column: $table.currency,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amountMinor => $composableBuilder(
    column: $table.amountMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get period => $composableBuilder(
    column: $table.period,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get alertPercent => $composableBuilder(
    column: $table.alertPercent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get rollover => $composableBuilder(
    column: $table.rollover,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get rolloverCapMinor => $composableBuilder(
    column: $table.rolloverCapMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get periodAnchorRule => $composableBuilder(
    column: $table.periodAnchorRule,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get alertThresholds => $composableBuilder(
    column: $table.alertThresholds,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FinanceBudgetsTableOrderingComposer
    extends Composer<_$WispenDatabase, $FinanceBudgetsTable> {
  $$FinanceBudgetsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currency => $composableBuilder(
    column: $table.currency,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amountMinor => $composableBuilder(
    column: $table.amountMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get period => $composableBuilder(
    column: $table.period,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get alertPercent => $composableBuilder(
    column: $table.alertPercent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get rollover => $composableBuilder(
    column: $table.rollover,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get rolloverCapMinor => $composableBuilder(
    column: $table.rolloverCapMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get periodAnchorRule => $composableBuilder(
    column: $table.periodAnchorRule,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get alertThresholds => $composableBuilder(
    column: $table.alertThresholds,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FinanceBudgetsTableAnnotationComposer
    extends Composer<_$WispenDatabase, $FinanceBudgetsTable> {
  $$FinanceBudgetsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get currency =>
      $composableBuilder(column: $table.currency, builder: (column) => column);

  GeneratedColumn<int> get amountMinor => $composableBuilder(
    column: $table.amountMinor,
    builder: (column) => column,
  );

  GeneratedColumn<String> get period =>
      $composableBuilder(column: $table.period, builder: (column) => column);

  GeneratedColumn<int> get alertPercent => $composableBuilder(
    column: $table.alertPercent,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get active =>
      $composableBuilder(column: $table.active, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<DateTime> get endDate =>
      $composableBuilder(column: $table.endDate, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get rollover =>
      $composableBuilder(column: $table.rollover, builder: (column) => column);

  GeneratedColumn<int> get rolloverCapMinor => $composableBuilder(
    column: $table.rolloverCapMinor,
    builder: (column) => column,
  );

  GeneratedColumn<String> get periodAnchorRule => $composableBuilder(
    column: $table.periodAnchorRule,
    builder: (column) => column,
  );

  GeneratedColumn<String> get alertThresholds => $composableBuilder(
    column: $table.alertThresholds,
    builder: (column) => column,
  );
}

class $$FinanceBudgetsTableTableManager
    extends
        RootTableManager<
          _$WispenDatabase,
          $FinanceBudgetsTable,
          FinanceBudget,
          $$FinanceBudgetsTableFilterComposer,
          $$FinanceBudgetsTableOrderingComposer,
          $$FinanceBudgetsTableAnnotationComposer,
          $$FinanceBudgetsTableCreateCompanionBuilder,
          $$FinanceBudgetsTableUpdateCompanionBuilder,
          (
            FinanceBudget,
            BaseReferences<
              _$WispenDatabase,
              $FinanceBudgetsTable,
              FinanceBudget
            >,
          ),
          FinanceBudget,
          PrefetchHooks Function()
        > {
  $$FinanceBudgetsTableTableManager(
    _$WispenDatabase db,
    $FinanceBudgetsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FinanceBudgetsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FinanceBudgetsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FinanceBudgetsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> currency = const Value.absent(),
                Value<int> amountMinor = const Value.absent(),
                Value<String> period = const Value.absent(),
                Value<int> alertPercent = const Value.absent(),
                Value<bool> active = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime> startDate = const Value.absent(),
                Value<DateTime?> endDate = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<bool> rollover = const Value.absent(),
                Value<int?> rolloverCapMinor = const Value.absent(),
                Value<String> periodAnchorRule = const Value.absent(),
                Value<String> alertThresholds = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FinanceBudgetsCompanion(
                id: id,
                name: name,
                category: category,
                currency: currency,
                amountMinor: amountMinor,
                period: period,
                alertPercent: alertPercent,
                active: active,
                status: status,
                startDate: startDate,
                endDate: endDate,
                description: description,
                rollover: rollover,
                rolloverCapMinor: rolloverCapMinor,
                periodAnchorRule: periodAnchorRule,
                alertThresholds: alertThresholds,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required String category,
                Value<String> currency = const Value.absent(),
                required int amountMinor,
                required String period,
                Value<int> alertPercent = const Value.absent(),
                Value<bool> active = const Value.absent(),
                Value<String> status = const Value.absent(),
                required DateTime startDate,
                Value<DateTime?> endDate = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<bool> rollover = const Value.absent(),
                Value<int?> rolloverCapMinor = const Value.absent(),
                Value<String> periodAnchorRule = const Value.absent(),
                Value<String> alertThresholds = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FinanceBudgetsCompanion.insert(
                id: id,
                name: name,
                category: category,
                currency: currency,
                amountMinor: amountMinor,
                period: period,
                alertPercent: alertPercent,
                active: active,
                status: status,
                startDate: startDate,
                endDate: endDate,
                description: description,
                rollover: rollover,
                rolloverCapMinor: rolloverCapMinor,
                periodAnchorRule: periodAnchorRule,
                alertThresholds: alertThresholds,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FinanceBudgetsTable, FinanceBudget>(table),
                  BaseReferences<
                    _$WispenDatabase,
                    $FinanceBudgetsTable,
                    FinanceBudget
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FinanceBudgetsTableProcessedTableManager =
    ProcessedTableManager<
      _$WispenDatabase,
      $FinanceBudgetsTable,
      FinanceBudget,
      $$FinanceBudgetsTableFilterComposer,
      $$FinanceBudgetsTableOrderingComposer,
      $$FinanceBudgetsTableAnnotationComposer,
      $$FinanceBudgetsTableCreateCompanionBuilder,
      $$FinanceBudgetsTableUpdateCompanionBuilder,
      (
        FinanceBudget,
        BaseReferences<_$WispenDatabase, $FinanceBudgetsTable, FinanceBudget>,
      ),
      FinanceBudget,
      PrefetchHooks Function()
    >;
typedef $$FinanceGoalsTableCreateCompanionBuilder =
    FinanceGoalsCompanion Function({
      required String id,
      required String name,
      Value<String> currency,
      required int targetMinor,
      Value<int> savedMinor,
      Value<DateTime?> targetDate,
      Value<String> priority,
      Value<String?> notes,
      Value<int> rowid,
    });
typedef $$FinanceGoalsTableUpdateCompanionBuilder =
    FinanceGoalsCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<String> currency,
      Value<int> targetMinor,
      Value<int> savedMinor,
      Value<DateTime?> targetDate,
      Value<String> priority,
      Value<String?> notes,
      Value<int> rowid,
    });

class $$FinanceGoalsTableFilterComposer
    extends Composer<_$WispenDatabase, $FinanceGoalsTable> {
  $$FinanceGoalsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currency => $composableBuilder(
    column: $table.currency,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get targetMinor => $composableBuilder(
    column: $table.targetMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get savedMinor => $composableBuilder(
    column: $table.savedMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get targetDate => $composableBuilder(
    column: $table.targetDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get priority => $composableBuilder(
    column: $table.priority,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FinanceGoalsTableOrderingComposer
    extends Composer<_$WispenDatabase, $FinanceGoalsTable> {
  $$FinanceGoalsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currency => $composableBuilder(
    column: $table.currency,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get targetMinor => $composableBuilder(
    column: $table.targetMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get savedMinor => $composableBuilder(
    column: $table.savedMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get targetDate => $composableBuilder(
    column: $table.targetDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get priority => $composableBuilder(
    column: $table.priority,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FinanceGoalsTableAnnotationComposer
    extends Composer<_$WispenDatabase, $FinanceGoalsTable> {
  $$FinanceGoalsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get currency =>
      $composableBuilder(column: $table.currency, builder: (column) => column);

  GeneratedColumn<int> get targetMinor => $composableBuilder(
    column: $table.targetMinor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get savedMinor => $composableBuilder(
    column: $table.savedMinor,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get targetDate => $composableBuilder(
    column: $table.targetDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get priority =>
      $composableBuilder(column: $table.priority, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);
}

class $$FinanceGoalsTableTableManager
    extends
        RootTableManager<
          _$WispenDatabase,
          $FinanceGoalsTable,
          FinanceGoal,
          $$FinanceGoalsTableFilterComposer,
          $$FinanceGoalsTableOrderingComposer,
          $$FinanceGoalsTableAnnotationComposer,
          $$FinanceGoalsTableCreateCompanionBuilder,
          $$FinanceGoalsTableUpdateCompanionBuilder,
          (
            FinanceGoal,
            BaseReferences<_$WispenDatabase, $FinanceGoalsTable, FinanceGoal>,
          ),
          FinanceGoal,
          PrefetchHooks Function()
        > {
  $$FinanceGoalsTableTableManager(_$WispenDatabase db, $FinanceGoalsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FinanceGoalsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FinanceGoalsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FinanceGoalsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> currency = const Value.absent(),
                Value<int> targetMinor = const Value.absent(),
                Value<int> savedMinor = const Value.absent(),
                Value<DateTime?> targetDate = const Value.absent(),
                Value<String> priority = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FinanceGoalsCompanion(
                id: id,
                name: name,
                currency: currency,
                targetMinor: targetMinor,
                savedMinor: savedMinor,
                targetDate: targetDate,
                priority: priority,
                notes: notes,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                Value<String> currency = const Value.absent(),
                required int targetMinor,
                Value<int> savedMinor = const Value.absent(),
                Value<DateTime?> targetDate = const Value.absent(),
                Value<String> priority = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FinanceGoalsCompanion.insert(
                id: id,
                name: name,
                currency: currency,
                targetMinor: targetMinor,
                savedMinor: savedMinor,
                targetDate: targetDate,
                priority: priority,
                notes: notes,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FinanceGoalsTable, FinanceGoal>(table),
                  BaseReferences<
                    _$WispenDatabase,
                    $FinanceGoalsTable,
                    FinanceGoal
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FinanceGoalsTableProcessedTableManager =
    ProcessedTableManager<
      _$WispenDatabase,
      $FinanceGoalsTable,
      FinanceGoal,
      $$FinanceGoalsTableFilterComposer,
      $$FinanceGoalsTableOrderingComposer,
      $$FinanceGoalsTableAnnotationComposer,
      $$FinanceGoalsTableCreateCompanionBuilder,
      $$FinanceGoalsTableUpdateCompanionBuilder,
      (
        FinanceGoal,
        BaseReferences<_$WispenDatabase, $FinanceGoalsTable, FinanceGoal>,
      ),
      FinanceGoal,
      PrefetchHooks Function()
    >;
typedef $$FinanceAccountsTableCreateCompanionBuilder =
    FinanceAccountsCompanion Function({
      required String id,
      required String name,
      required String kind,
      Value<String> currency,
      Value<int> openingBalanceMinor,
      Value<int?> reconciledBalanceMinor,
      Value<DateTime?> reconciledAt,
      Value<String?> description,
      Value<int> rowid,
    });
typedef $$FinanceAccountsTableUpdateCompanionBuilder =
    FinanceAccountsCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<String> kind,
      Value<String> currency,
      Value<int> openingBalanceMinor,
      Value<int?> reconciledBalanceMinor,
      Value<DateTime?> reconciledAt,
      Value<String?> description,
      Value<int> rowid,
    });

class $$FinanceAccountsTableFilterComposer
    extends Composer<_$WispenDatabase, $FinanceAccountsTable> {
  $$FinanceAccountsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currency => $composableBuilder(
    column: $table.currency,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get openingBalanceMinor => $composableBuilder(
    column: $table.openingBalanceMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reconciledBalanceMinor => $composableBuilder(
    column: $table.reconciledBalanceMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get reconciledAt => $composableBuilder(
    column: $table.reconciledAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FinanceAccountsTableOrderingComposer
    extends Composer<_$WispenDatabase, $FinanceAccountsTable> {
  $$FinanceAccountsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currency => $composableBuilder(
    column: $table.currency,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get openingBalanceMinor => $composableBuilder(
    column: $table.openingBalanceMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reconciledBalanceMinor => $composableBuilder(
    column: $table.reconciledBalanceMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get reconciledAt => $composableBuilder(
    column: $table.reconciledAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FinanceAccountsTableAnnotationComposer
    extends Composer<_$WispenDatabase, $FinanceAccountsTable> {
  $$FinanceAccountsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get currency =>
      $composableBuilder(column: $table.currency, builder: (column) => column);

  GeneratedColumn<int> get openingBalanceMinor => $composableBuilder(
    column: $table.openingBalanceMinor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get reconciledBalanceMinor => $composableBuilder(
    column: $table.reconciledBalanceMinor,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get reconciledAt => $composableBuilder(
    column: $table.reconciledAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );
}

class $$FinanceAccountsTableTableManager
    extends
        RootTableManager<
          _$WispenDatabase,
          $FinanceAccountsTable,
          FinanceAccount,
          $$FinanceAccountsTableFilterComposer,
          $$FinanceAccountsTableOrderingComposer,
          $$FinanceAccountsTableAnnotationComposer,
          $$FinanceAccountsTableCreateCompanionBuilder,
          $$FinanceAccountsTableUpdateCompanionBuilder,
          (
            FinanceAccount,
            BaseReferences<
              _$WispenDatabase,
              $FinanceAccountsTable,
              FinanceAccount
            >,
          ),
          FinanceAccount,
          PrefetchHooks Function()
        > {
  $$FinanceAccountsTableTableManager(
    _$WispenDatabase db,
    $FinanceAccountsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FinanceAccountsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FinanceAccountsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FinanceAccountsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String> currency = const Value.absent(),
                Value<int> openingBalanceMinor = const Value.absent(),
                Value<int?> reconciledBalanceMinor = const Value.absent(),
                Value<DateTime?> reconciledAt = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FinanceAccountsCompanion(
                id: id,
                name: name,
                kind: kind,
                currency: currency,
                openingBalanceMinor: openingBalanceMinor,
                reconciledBalanceMinor: reconciledBalanceMinor,
                reconciledAt: reconciledAt,
                description: description,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required String kind,
                Value<String> currency = const Value.absent(),
                Value<int> openingBalanceMinor = const Value.absent(),
                Value<int?> reconciledBalanceMinor = const Value.absent(),
                Value<DateTime?> reconciledAt = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FinanceAccountsCompanion.insert(
                id: id,
                name: name,
                kind: kind,
                currency: currency,
                openingBalanceMinor: openingBalanceMinor,
                reconciledBalanceMinor: reconciledBalanceMinor,
                reconciledAt: reconciledAt,
                description: description,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FinanceAccountsTable, FinanceAccount>(table),
                  BaseReferences<
                    _$WispenDatabase,
                    $FinanceAccountsTable,
                    FinanceAccount
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FinanceAccountsTableProcessedTableManager =
    ProcessedTableManager<
      _$WispenDatabase,
      $FinanceAccountsTable,
      FinanceAccount,
      $$FinanceAccountsTableFilterComposer,
      $$FinanceAccountsTableOrderingComposer,
      $$FinanceAccountsTableAnnotationComposer,
      $$FinanceAccountsTableCreateCompanionBuilder,
      $$FinanceAccountsTableUpdateCompanionBuilder,
      (
        FinanceAccount,
        BaseReferences<_$WispenDatabase, $FinanceAccountsTable, FinanceAccount>,
      ),
      FinanceAccount,
      PrefetchHooks Function()
    >;
typedef $$AppPreferencesTableCreateCompanionBuilder =
    AppPreferencesCompanion Function({
      required String key,
      required String value,
      Value<int> rowid,
    });
typedef $$AppPreferencesTableUpdateCompanionBuilder =
    AppPreferencesCompanion Function({
      Value<String> key,
      Value<String> value,
      Value<int> rowid,
    });

class $$AppPreferencesTableFilterComposer
    extends Composer<_$WispenDatabase, $AppPreferencesTable> {
  $$AppPreferencesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AppPreferencesTableOrderingComposer
    extends Composer<_$WispenDatabase, $AppPreferencesTable> {
  $$AppPreferencesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AppPreferencesTableAnnotationComposer
    extends Composer<_$WispenDatabase, $AppPreferencesTable> {
  $$AppPreferencesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
}

class $$AppPreferencesTableTableManager
    extends
        RootTableManager<
          _$WispenDatabase,
          $AppPreferencesTable,
          AppPreference,
          $$AppPreferencesTableFilterComposer,
          $$AppPreferencesTableOrderingComposer,
          $$AppPreferencesTableAnnotationComposer,
          $$AppPreferencesTableCreateCompanionBuilder,
          $$AppPreferencesTableUpdateCompanionBuilder,
          (
            AppPreference,
            BaseReferences<
              _$WispenDatabase,
              $AppPreferencesTable,
              AppPreference
            >,
          ),
          AppPreference,
          PrefetchHooks Function()
        > {
  $$AppPreferencesTableTableManager(
    _$WispenDatabase db,
    $AppPreferencesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppPreferencesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppPreferencesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppPreferencesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> key = const Value.absent(),
                Value<String> value = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) =>
                  AppPreferencesCompanion(key: key, value: value, rowid: rowid),
          createCompanionCallback:
              ({
                required String key,
                required String value,
                Value<int> rowid = const Value.absent(),
              }) => AppPreferencesCompanion.insert(
                key: key,
                value: value,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AppPreferencesTable, AppPreference>(table),
                  BaseReferences<
                    _$WispenDatabase,
                    $AppPreferencesTable,
                    AppPreference
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AppPreferencesTableProcessedTableManager =
    ProcessedTableManager<
      _$WispenDatabase,
      $AppPreferencesTable,
      AppPreference,
      $$AppPreferencesTableFilterComposer,
      $$AppPreferencesTableOrderingComposer,
      $$AppPreferencesTableAnnotationComposer,
      $$AppPreferencesTableCreateCompanionBuilder,
      $$AppPreferencesTableUpdateCompanionBuilder,
      (
        AppPreference,
        BaseReferences<_$WispenDatabase, $AppPreferencesTable, AppPreference>,
      ),
      AppPreference,
      PrefetchHooks Function()
    >;
typedef $$FinanceTransfersTableCreateCompanionBuilder =
    FinanceTransfersCompanion Function({
      required String id,
      required String fromAccount,
      required String toAccount,
      required String currency,
      required int amountMinor,
      required DateTime transferDate,
      Value<String?> note,
      Value<int> rowid,
    });
typedef $$FinanceTransfersTableUpdateCompanionBuilder =
    FinanceTransfersCompanion Function({
      Value<String> id,
      Value<String> fromAccount,
      Value<String> toAccount,
      Value<String> currency,
      Value<int> amountMinor,
      Value<DateTime> transferDate,
      Value<String?> note,
      Value<int> rowid,
    });

class $$FinanceTransfersTableFilterComposer
    extends Composer<_$WispenDatabase, $FinanceTransfersTable> {
  $$FinanceTransfersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fromAccount => $composableBuilder(
    column: $table.fromAccount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get toAccount => $composableBuilder(
    column: $table.toAccount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currency => $composableBuilder(
    column: $table.currency,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amountMinor => $composableBuilder(
    column: $table.amountMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get transferDate => $composableBuilder(
    column: $table.transferDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FinanceTransfersTableOrderingComposer
    extends Composer<_$WispenDatabase, $FinanceTransfersTable> {
  $$FinanceTransfersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fromAccount => $composableBuilder(
    column: $table.fromAccount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get toAccount => $composableBuilder(
    column: $table.toAccount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currency => $composableBuilder(
    column: $table.currency,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amountMinor => $composableBuilder(
    column: $table.amountMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get transferDate => $composableBuilder(
    column: $table.transferDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FinanceTransfersTableAnnotationComposer
    extends Composer<_$WispenDatabase, $FinanceTransfersTable> {
  $$FinanceTransfersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get fromAccount => $composableBuilder(
    column: $table.fromAccount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get toAccount =>
      $composableBuilder(column: $table.toAccount, builder: (column) => column);

  GeneratedColumn<String> get currency =>
      $composableBuilder(column: $table.currency, builder: (column) => column);

  GeneratedColumn<int> get amountMinor => $composableBuilder(
    column: $table.amountMinor,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get transferDate => $composableBuilder(
    column: $table.transferDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);
}

class $$FinanceTransfersTableTableManager
    extends
        RootTableManager<
          _$WispenDatabase,
          $FinanceTransfersTable,
          FinanceTransfer,
          $$FinanceTransfersTableFilterComposer,
          $$FinanceTransfersTableOrderingComposer,
          $$FinanceTransfersTableAnnotationComposer,
          $$FinanceTransfersTableCreateCompanionBuilder,
          $$FinanceTransfersTableUpdateCompanionBuilder,
          (
            FinanceTransfer,
            BaseReferences<
              _$WispenDatabase,
              $FinanceTransfersTable,
              FinanceTransfer
            >,
          ),
          FinanceTransfer,
          PrefetchHooks Function()
        > {
  $$FinanceTransfersTableTableManager(
    _$WispenDatabase db,
    $FinanceTransfersTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FinanceTransfersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FinanceTransfersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FinanceTransfersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> fromAccount = const Value.absent(),
                Value<String> toAccount = const Value.absent(),
                Value<String> currency = const Value.absent(),
                Value<int> amountMinor = const Value.absent(),
                Value<DateTime> transferDate = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FinanceTransfersCompanion(
                id: id,
                fromAccount: fromAccount,
                toAccount: toAccount,
                currency: currency,
                amountMinor: amountMinor,
                transferDate: transferDate,
                note: note,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String fromAccount,
                required String toAccount,
                required String currency,
                required int amountMinor,
                required DateTime transferDate,
                Value<String?> note = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FinanceTransfersCompanion.insert(
                id: id,
                fromAccount: fromAccount,
                toAccount: toAccount,
                currency: currency,
                amountMinor: amountMinor,
                transferDate: transferDate,
                note: note,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FinanceTransfersTable, FinanceTransfer>(table),
                  BaseReferences<
                    _$WispenDatabase,
                    $FinanceTransfersTable,
                    FinanceTransfer
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FinanceTransfersTableProcessedTableManager =
    ProcessedTableManager<
      _$WispenDatabase,
      $FinanceTransfersTable,
      FinanceTransfer,
      $$FinanceTransfersTableFilterComposer,
      $$FinanceTransfersTableOrderingComposer,
      $$FinanceTransfersTableAnnotationComposer,
      $$FinanceTransfersTableCreateCompanionBuilder,
      $$FinanceTransfersTableUpdateCompanionBuilder,
      (
        FinanceTransfer,
        BaseReferences<
          _$WispenDatabase,
          $FinanceTransfersTable,
          FinanceTransfer
        >,
      ),
      FinanceTransfer,
      PrefetchHooks Function()
    >;
typedef $$FinanceCategoriesTableCreateCompanionBuilder =
    FinanceCategoriesCompanion Function({
      required String id,
      required String name,
      required String type,
      Value<String?> description,
      Value<int> colorValue,
      Value<bool> archived,
      Value<String> iconName,
      Value<String?> parentName,
      Value<String?> defaultBudgetId,
      Value<int> rowid,
    });
typedef $$FinanceCategoriesTableUpdateCompanionBuilder =
    FinanceCategoriesCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<String> type,
      Value<String?> description,
      Value<int> colorValue,
      Value<bool> archived,
      Value<String> iconName,
      Value<String?> parentName,
      Value<String?> defaultBudgetId,
      Value<int> rowid,
    });

class $$FinanceCategoriesTableFilterComposer
    extends Composer<_$WispenDatabase, $FinanceCategoriesTable> {
  $$FinanceCategoriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get colorValue => $composableBuilder(
    column: $table.colorValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get archived => $composableBuilder(
    column: $table.archived,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get iconName => $composableBuilder(
    column: $table.iconName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get parentName => $composableBuilder(
    column: $table.parentName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get defaultBudgetId => $composableBuilder(
    column: $table.defaultBudgetId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FinanceCategoriesTableOrderingComposer
    extends Composer<_$WispenDatabase, $FinanceCategoriesTable> {
  $$FinanceCategoriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get colorValue => $composableBuilder(
    column: $table.colorValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get archived => $composableBuilder(
    column: $table.archived,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get iconName => $composableBuilder(
    column: $table.iconName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get parentName => $composableBuilder(
    column: $table.parentName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get defaultBudgetId => $composableBuilder(
    column: $table.defaultBudgetId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FinanceCategoriesTableAnnotationComposer
    extends Composer<_$WispenDatabase, $FinanceCategoriesTable> {
  $$FinanceCategoriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<int> get colorValue => $composableBuilder(
    column: $table.colorValue,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get archived =>
      $composableBuilder(column: $table.archived, builder: (column) => column);

  GeneratedColumn<String> get iconName =>
      $composableBuilder(column: $table.iconName, builder: (column) => column);

  GeneratedColumn<String> get parentName => $composableBuilder(
    column: $table.parentName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get defaultBudgetId => $composableBuilder(
    column: $table.defaultBudgetId,
    builder: (column) => column,
  );
}

class $$FinanceCategoriesTableTableManager
    extends
        RootTableManager<
          _$WispenDatabase,
          $FinanceCategoriesTable,
          FinanceCategory,
          $$FinanceCategoriesTableFilterComposer,
          $$FinanceCategoriesTableOrderingComposer,
          $$FinanceCategoriesTableAnnotationComposer,
          $$FinanceCategoriesTableCreateCompanionBuilder,
          $$FinanceCategoriesTableUpdateCompanionBuilder,
          (
            FinanceCategory,
            BaseReferences<
              _$WispenDatabase,
              $FinanceCategoriesTable,
              FinanceCategory
            >,
          ),
          FinanceCategory,
          PrefetchHooks Function()
        > {
  $$FinanceCategoriesTableTableManager(
    _$WispenDatabase db,
    $FinanceCategoriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FinanceCategoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FinanceCategoriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FinanceCategoriesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<int> colorValue = const Value.absent(),
                Value<bool> archived = const Value.absent(),
                Value<String> iconName = const Value.absent(),
                Value<String?> parentName = const Value.absent(),
                Value<String?> defaultBudgetId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FinanceCategoriesCompanion(
                id: id,
                name: name,
                type: type,
                description: description,
                colorValue: colorValue,
                archived: archived,
                iconName: iconName,
                parentName: parentName,
                defaultBudgetId: defaultBudgetId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required String type,
                Value<String?> description = const Value.absent(),
                Value<int> colorValue = const Value.absent(),
                Value<bool> archived = const Value.absent(),
                Value<String> iconName = const Value.absent(),
                Value<String?> parentName = const Value.absent(),
                Value<String?> defaultBudgetId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FinanceCategoriesCompanion.insert(
                id: id,
                name: name,
                type: type,
                description: description,
                colorValue: colorValue,
                archived: archived,
                iconName: iconName,
                parentName: parentName,
                defaultBudgetId: defaultBudgetId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FinanceCategoriesTable, FinanceCategory>(table),
                  BaseReferences<
                    _$WispenDatabase,
                    $FinanceCategoriesTable,
                    FinanceCategory
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FinanceCategoriesTableProcessedTableManager =
    ProcessedTableManager<
      _$WispenDatabase,
      $FinanceCategoriesTable,
      FinanceCategory,
      $$FinanceCategoriesTableFilterComposer,
      $$FinanceCategoriesTableOrderingComposer,
      $$FinanceCategoriesTableAnnotationComposer,
      $$FinanceCategoriesTableCreateCompanionBuilder,
      $$FinanceCategoriesTableUpdateCompanionBuilder,
      (
        FinanceCategory,
        BaseReferences<
          _$WispenDatabase,
          $FinanceCategoriesTable,
          FinanceCategory
        >,
      ),
      FinanceCategory,
      PrefetchHooks Function()
    >;
typedef $$FinanceBudgetAlertEventsTableCreateCompanionBuilder =
    FinanceBudgetAlertEventsCompanion Function({
      required String id,
      required String budgetId,
      required DateTime periodStart,
      required DateTime createdAt,
      Value<int> rowid,
    });
typedef $$FinanceBudgetAlertEventsTableUpdateCompanionBuilder =
    FinanceBudgetAlertEventsCompanion Function({
      Value<String> id,
      Value<String> budgetId,
      Value<DateTime> periodStart,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

class $$FinanceBudgetAlertEventsTableFilterComposer
    extends Composer<_$WispenDatabase, $FinanceBudgetAlertEventsTable> {
  $$FinanceBudgetAlertEventsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get budgetId => $composableBuilder(
    column: $table.budgetId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get periodStart => $composableBuilder(
    column: $table.periodStart,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FinanceBudgetAlertEventsTableOrderingComposer
    extends Composer<_$WispenDatabase, $FinanceBudgetAlertEventsTable> {
  $$FinanceBudgetAlertEventsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get budgetId => $composableBuilder(
    column: $table.budgetId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get periodStart => $composableBuilder(
    column: $table.periodStart,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FinanceBudgetAlertEventsTableAnnotationComposer
    extends Composer<_$WispenDatabase, $FinanceBudgetAlertEventsTable> {
  $$FinanceBudgetAlertEventsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get budgetId =>
      $composableBuilder(column: $table.budgetId, builder: (column) => column);

  GeneratedColumn<DateTime> get periodStart => $composableBuilder(
    column: $table.periodStart,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$FinanceBudgetAlertEventsTableTableManager
    extends
        RootTableManager<
          _$WispenDatabase,
          $FinanceBudgetAlertEventsTable,
          FinanceBudgetAlertEvent,
          $$FinanceBudgetAlertEventsTableFilterComposer,
          $$FinanceBudgetAlertEventsTableOrderingComposer,
          $$FinanceBudgetAlertEventsTableAnnotationComposer,
          $$FinanceBudgetAlertEventsTableCreateCompanionBuilder,
          $$FinanceBudgetAlertEventsTableUpdateCompanionBuilder,
          (
            FinanceBudgetAlertEvent,
            BaseReferences<
              _$WispenDatabase,
              $FinanceBudgetAlertEventsTable,
              FinanceBudgetAlertEvent
            >,
          ),
          FinanceBudgetAlertEvent,
          PrefetchHooks Function()
        > {
  $$FinanceBudgetAlertEventsTableTableManager(
    _$WispenDatabase db,
    $FinanceBudgetAlertEventsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FinanceBudgetAlertEventsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$FinanceBudgetAlertEventsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$FinanceBudgetAlertEventsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> budgetId = const Value.absent(),
                Value<DateTime> periodStart = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FinanceBudgetAlertEventsCompanion(
                id: id,
                budgetId: budgetId,
                periodStart: periodStart,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String budgetId,
                required DateTime periodStart,
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => FinanceBudgetAlertEventsCompanion.insert(
                id: id,
                budgetId: budgetId,
                periodStart: periodStart,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $FinanceBudgetAlertEventsTable,
                    FinanceBudgetAlertEvent
                  >(table),
                  BaseReferences<
                    _$WispenDatabase,
                    $FinanceBudgetAlertEventsTable,
                    FinanceBudgetAlertEvent
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FinanceBudgetAlertEventsTableProcessedTableManager =
    ProcessedTableManager<
      _$WispenDatabase,
      $FinanceBudgetAlertEventsTable,
      FinanceBudgetAlertEvent,
      $$FinanceBudgetAlertEventsTableFilterComposer,
      $$FinanceBudgetAlertEventsTableOrderingComposer,
      $$FinanceBudgetAlertEventsTableAnnotationComposer,
      $$FinanceBudgetAlertEventsTableCreateCompanionBuilder,
      $$FinanceBudgetAlertEventsTableUpdateCompanionBuilder,
      (
        FinanceBudgetAlertEvent,
        BaseReferences<
          _$WispenDatabase,
          $FinanceBudgetAlertEventsTable,
          FinanceBudgetAlertEvent
        >,
      ),
      FinanceBudgetAlertEvent,
      PrefetchHooks Function()
    >;
typedef $$FinanceRecurringRulesTableCreateCompanionBuilder =
    FinanceRecurringRulesCompanion Function({
      required String id,
      required String kind,
      required String description,
      required String category,
      required String account,
      required String currency,
      required int amountMinor,
      required String paymentMethod,
      Value<String?> notes,
      required String frequency,
      Value<int> interval,
      required DateTime nextDate,
      Value<bool> active,
      Value<int> rowid,
    });
typedef $$FinanceRecurringRulesTableUpdateCompanionBuilder =
    FinanceRecurringRulesCompanion Function({
      Value<String> id,
      Value<String> kind,
      Value<String> description,
      Value<String> category,
      Value<String> account,
      Value<String> currency,
      Value<int> amountMinor,
      Value<String> paymentMethod,
      Value<String?> notes,
      Value<String> frequency,
      Value<int> interval,
      Value<DateTime> nextDate,
      Value<bool> active,
      Value<int> rowid,
    });

class $$FinanceRecurringRulesTableFilterComposer
    extends Composer<_$WispenDatabase, $FinanceRecurringRulesTable> {
  $$FinanceRecurringRulesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get account => $composableBuilder(
    column: $table.account,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currency => $composableBuilder(
    column: $table.currency,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amountMinor => $composableBuilder(
    column: $table.amountMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get paymentMethod => $composableBuilder(
    column: $table.paymentMethod,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get frequency => $composableBuilder(
    column: $table.frequency,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get interval => $composableBuilder(
    column: $table.interval,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get nextDate => $composableBuilder(
    column: $table.nextDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FinanceRecurringRulesTableOrderingComposer
    extends Composer<_$WispenDatabase, $FinanceRecurringRulesTable> {
  $$FinanceRecurringRulesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get account => $composableBuilder(
    column: $table.account,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currency => $composableBuilder(
    column: $table.currency,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amountMinor => $composableBuilder(
    column: $table.amountMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get paymentMethod => $composableBuilder(
    column: $table.paymentMethod,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get frequency => $composableBuilder(
    column: $table.frequency,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get interval => $composableBuilder(
    column: $table.interval,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get nextDate => $composableBuilder(
    column: $table.nextDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FinanceRecurringRulesTableAnnotationComposer
    extends Composer<_$WispenDatabase, $FinanceRecurringRulesTable> {
  $$FinanceRecurringRulesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get account =>
      $composableBuilder(column: $table.account, builder: (column) => column);

  GeneratedColumn<String> get currency =>
      $composableBuilder(column: $table.currency, builder: (column) => column);

  GeneratedColumn<int> get amountMinor => $composableBuilder(
    column: $table.amountMinor,
    builder: (column) => column,
  );

  GeneratedColumn<String> get paymentMethod => $composableBuilder(
    column: $table.paymentMethod,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get frequency =>
      $composableBuilder(column: $table.frequency, builder: (column) => column);

  GeneratedColumn<int> get interval =>
      $composableBuilder(column: $table.interval, builder: (column) => column);

  GeneratedColumn<DateTime> get nextDate =>
      $composableBuilder(column: $table.nextDate, builder: (column) => column);

  GeneratedColumn<bool> get active =>
      $composableBuilder(column: $table.active, builder: (column) => column);
}

class $$FinanceRecurringRulesTableTableManager
    extends
        RootTableManager<
          _$WispenDatabase,
          $FinanceRecurringRulesTable,
          FinanceRecurringRule,
          $$FinanceRecurringRulesTableFilterComposer,
          $$FinanceRecurringRulesTableOrderingComposer,
          $$FinanceRecurringRulesTableAnnotationComposer,
          $$FinanceRecurringRulesTableCreateCompanionBuilder,
          $$FinanceRecurringRulesTableUpdateCompanionBuilder,
          (
            FinanceRecurringRule,
            BaseReferences<
              _$WispenDatabase,
              $FinanceRecurringRulesTable,
              FinanceRecurringRule
            >,
          ),
          FinanceRecurringRule,
          PrefetchHooks Function()
        > {
  $$FinanceRecurringRulesTableTableManager(
    _$WispenDatabase db,
    $FinanceRecurringRulesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FinanceRecurringRulesTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$FinanceRecurringRulesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$FinanceRecurringRulesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> account = const Value.absent(),
                Value<String> currency = const Value.absent(),
                Value<int> amountMinor = const Value.absent(),
                Value<String> paymentMethod = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String> frequency = const Value.absent(),
                Value<int> interval = const Value.absent(),
                Value<DateTime> nextDate = const Value.absent(),
                Value<bool> active = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FinanceRecurringRulesCompanion(
                id: id,
                kind: kind,
                description: description,
                category: category,
                account: account,
                currency: currency,
                amountMinor: amountMinor,
                paymentMethod: paymentMethod,
                notes: notes,
                frequency: frequency,
                interval: interval,
                nextDate: nextDate,
                active: active,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String kind,
                required String description,
                required String category,
                required String account,
                required String currency,
                required int amountMinor,
                required String paymentMethod,
                Value<String?> notes = const Value.absent(),
                required String frequency,
                Value<int> interval = const Value.absent(),
                required DateTime nextDate,
                Value<bool> active = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FinanceRecurringRulesCompanion.insert(
                id: id,
                kind: kind,
                description: description,
                category: category,
                account: account,
                currency: currency,
                amountMinor: amountMinor,
                paymentMethod: paymentMethod,
                notes: notes,
                frequency: frequency,
                interval: interval,
                nextDate: nextDate,
                active: active,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $FinanceRecurringRulesTable,
                    FinanceRecurringRule
                  >(table),
                  BaseReferences<
                    _$WispenDatabase,
                    $FinanceRecurringRulesTable,
                    FinanceRecurringRule
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FinanceRecurringRulesTableProcessedTableManager =
    ProcessedTableManager<
      _$WispenDatabase,
      $FinanceRecurringRulesTable,
      FinanceRecurringRule,
      $$FinanceRecurringRulesTableFilterComposer,
      $$FinanceRecurringRulesTableOrderingComposer,
      $$FinanceRecurringRulesTableAnnotationComposer,
      $$FinanceRecurringRulesTableCreateCompanionBuilder,
      $$FinanceRecurringRulesTableUpdateCompanionBuilder,
      (
        FinanceRecurringRule,
        BaseReferences<
          _$WispenDatabase,
          $FinanceRecurringRulesTable,
          FinanceRecurringRule
        >,
      ),
      FinanceRecurringRule,
      PrefetchHooks Function()
    >;
typedef $$FinanceGoalContributionsTableCreateCompanionBuilder =
    FinanceGoalContributionsCompanion Function({
      required String id,
      required String goalId,
      required int amountMinor,
      required DateTime contributionDate,
      Value<String?> notes,
      Value<String> method,
      Value<String?> transferId,
      Value<int> rowid,
    });
typedef $$FinanceGoalContributionsTableUpdateCompanionBuilder =
    FinanceGoalContributionsCompanion Function({
      Value<String> id,
      Value<String> goalId,
      Value<int> amountMinor,
      Value<DateTime> contributionDate,
      Value<String?> notes,
      Value<String> method,
      Value<String?> transferId,
      Value<int> rowid,
    });

class $$FinanceGoalContributionsTableFilterComposer
    extends Composer<_$WispenDatabase, $FinanceGoalContributionsTable> {
  $$FinanceGoalContributionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get goalId => $composableBuilder(
    column: $table.goalId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amountMinor => $composableBuilder(
    column: $table.amountMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get contributionDate => $composableBuilder(
    column: $table.contributionDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get method => $composableBuilder(
    column: $table.method,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get transferId => $composableBuilder(
    column: $table.transferId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FinanceGoalContributionsTableOrderingComposer
    extends Composer<_$WispenDatabase, $FinanceGoalContributionsTable> {
  $$FinanceGoalContributionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get goalId => $composableBuilder(
    column: $table.goalId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amountMinor => $composableBuilder(
    column: $table.amountMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get contributionDate => $composableBuilder(
    column: $table.contributionDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get method => $composableBuilder(
    column: $table.method,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get transferId => $composableBuilder(
    column: $table.transferId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FinanceGoalContributionsTableAnnotationComposer
    extends Composer<_$WispenDatabase, $FinanceGoalContributionsTable> {
  $$FinanceGoalContributionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get goalId =>
      $composableBuilder(column: $table.goalId, builder: (column) => column);

  GeneratedColumn<int> get amountMinor => $composableBuilder(
    column: $table.amountMinor,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get contributionDate => $composableBuilder(
    column: $table.contributionDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get method =>
      $composableBuilder(column: $table.method, builder: (column) => column);

  GeneratedColumn<String> get transferId => $composableBuilder(
    column: $table.transferId,
    builder: (column) => column,
  );
}

class $$FinanceGoalContributionsTableTableManager
    extends
        RootTableManager<
          _$WispenDatabase,
          $FinanceGoalContributionsTable,
          FinanceGoalContribution,
          $$FinanceGoalContributionsTableFilterComposer,
          $$FinanceGoalContributionsTableOrderingComposer,
          $$FinanceGoalContributionsTableAnnotationComposer,
          $$FinanceGoalContributionsTableCreateCompanionBuilder,
          $$FinanceGoalContributionsTableUpdateCompanionBuilder,
          (
            FinanceGoalContribution,
            BaseReferences<
              _$WispenDatabase,
              $FinanceGoalContributionsTable,
              FinanceGoalContribution
            >,
          ),
          FinanceGoalContribution,
          PrefetchHooks Function()
        > {
  $$FinanceGoalContributionsTableTableManager(
    _$WispenDatabase db,
    $FinanceGoalContributionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FinanceGoalContributionsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$FinanceGoalContributionsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$FinanceGoalContributionsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> goalId = const Value.absent(),
                Value<int> amountMinor = const Value.absent(),
                Value<DateTime> contributionDate = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String> method = const Value.absent(),
                Value<String?> transferId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FinanceGoalContributionsCompanion(
                id: id,
                goalId: goalId,
                amountMinor: amountMinor,
                contributionDate: contributionDate,
                notes: notes,
                method: method,
                transferId: transferId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String goalId,
                required int amountMinor,
                required DateTime contributionDate,
                Value<String?> notes = const Value.absent(),
                Value<String> method = const Value.absent(),
                Value<String?> transferId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FinanceGoalContributionsCompanion.insert(
                id: id,
                goalId: goalId,
                amountMinor: amountMinor,
                contributionDate: contributionDate,
                notes: notes,
                method: method,
                transferId: transferId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $FinanceGoalContributionsTable,
                    FinanceGoalContribution
                  >(table),
                  BaseReferences<
                    _$WispenDatabase,
                    $FinanceGoalContributionsTable,
                    FinanceGoalContribution
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FinanceGoalContributionsTableProcessedTableManager =
    ProcessedTableManager<
      _$WispenDatabase,
      $FinanceGoalContributionsTable,
      FinanceGoalContribution,
      $$FinanceGoalContributionsTableFilterComposer,
      $$FinanceGoalContributionsTableOrderingComposer,
      $$FinanceGoalContributionsTableAnnotationComposer,
      $$FinanceGoalContributionsTableCreateCompanionBuilder,
      $$FinanceGoalContributionsTableUpdateCompanionBuilder,
      (
        FinanceGoalContribution,
        BaseReferences<
          _$WispenDatabase,
          $FinanceGoalContributionsTable,
          FinanceGoalContribution
        >,
      ),
      FinanceGoalContribution,
      PrefetchHooks Function()
    >;
typedef $$FinanceBudgetHistoryTableCreateCompanionBuilder =
    FinanceBudgetHistoryCompanion Function({
      required String id,
      required String budgetId,
      required DateTime changedAt,
      required String snapshot,
      required String changeType,
      Value<int> rowid,
    });
typedef $$FinanceBudgetHistoryTableUpdateCompanionBuilder =
    FinanceBudgetHistoryCompanion Function({
      Value<String> id,
      Value<String> budgetId,
      Value<DateTime> changedAt,
      Value<String> snapshot,
      Value<String> changeType,
      Value<int> rowid,
    });

class $$FinanceBudgetHistoryTableFilterComposer
    extends Composer<_$WispenDatabase, $FinanceBudgetHistoryTable> {
  $$FinanceBudgetHistoryTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get budgetId => $composableBuilder(
    column: $table.budgetId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get changedAt => $composableBuilder(
    column: $table.changedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get snapshot => $composableBuilder(
    column: $table.snapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get changeType => $composableBuilder(
    column: $table.changeType,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FinanceBudgetHistoryTableOrderingComposer
    extends Composer<_$WispenDatabase, $FinanceBudgetHistoryTable> {
  $$FinanceBudgetHistoryTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get budgetId => $composableBuilder(
    column: $table.budgetId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get changedAt => $composableBuilder(
    column: $table.changedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get snapshot => $composableBuilder(
    column: $table.snapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get changeType => $composableBuilder(
    column: $table.changeType,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FinanceBudgetHistoryTableAnnotationComposer
    extends Composer<_$WispenDatabase, $FinanceBudgetHistoryTable> {
  $$FinanceBudgetHistoryTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get budgetId =>
      $composableBuilder(column: $table.budgetId, builder: (column) => column);

  GeneratedColumn<DateTime> get changedAt =>
      $composableBuilder(column: $table.changedAt, builder: (column) => column);

  GeneratedColumn<String> get snapshot =>
      $composableBuilder(column: $table.snapshot, builder: (column) => column);

  GeneratedColumn<String> get changeType => $composableBuilder(
    column: $table.changeType,
    builder: (column) => column,
  );
}

class $$FinanceBudgetHistoryTableTableManager
    extends
        RootTableManager<
          _$WispenDatabase,
          $FinanceBudgetHistoryTable,
          FinanceBudgetHistoryData,
          $$FinanceBudgetHistoryTableFilterComposer,
          $$FinanceBudgetHistoryTableOrderingComposer,
          $$FinanceBudgetHistoryTableAnnotationComposer,
          $$FinanceBudgetHistoryTableCreateCompanionBuilder,
          $$FinanceBudgetHistoryTableUpdateCompanionBuilder,
          (
            FinanceBudgetHistoryData,
            BaseReferences<
              _$WispenDatabase,
              $FinanceBudgetHistoryTable,
              FinanceBudgetHistoryData
            >,
          ),
          FinanceBudgetHistoryData,
          PrefetchHooks Function()
        > {
  $$FinanceBudgetHistoryTableTableManager(
    _$WispenDatabase db,
    $FinanceBudgetHistoryTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FinanceBudgetHistoryTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FinanceBudgetHistoryTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$FinanceBudgetHistoryTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> budgetId = const Value.absent(),
                Value<DateTime> changedAt = const Value.absent(),
                Value<String> snapshot = const Value.absent(),
                Value<String> changeType = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FinanceBudgetHistoryCompanion(
                id: id,
                budgetId: budgetId,
                changedAt: changedAt,
                snapshot: snapshot,
                changeType: changeType,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String budgetId,
                required DateTime changedAt,
                required String snapshot,
                required String changeType,
                Value<int> rowid = const Value.absent(),
              }) => FinanceBudgetHistoryCompanion.insert(
                id: id,
                budgetId: budgetId,
                changedAt: changedAt,
                snapshot: snapshot,
                changeType: changeType,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $FinanceBudgetHistoryTable,
                    FinanceBudgetHistoryData
                  >(table),
                  BaseReferences<
                    _$WispenDatabase,
                    $FinanceBudgetHistoryTable,
                    FinanceBudgetHistoryData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FinanceBudgetHistoryTableProcessedTableManager =
    ProcessedTableManager<
      _$WispenDatabase,
      $FinanceBudgetHistoryTable,
      FinanceBudgetHistoryData,
      $$FinanceBudgetHistoryTableFilterComposer,
      $$FinanceBudgetHistoryTableOrderingComposer,
      $$FinanceBudgetHistoryTableAnnotationComposer,
      $$FinanceBudgetHistoryTableCreateCompanionBuilder,
      $$FinanceBudgetHistoryTableUpdateCompanionBuilder,
      (
        FinanceBudgetHistoryData,
        BaseReferences<
          _$WispenDatabase,
          $FinanceBudgetHistoryTable,
          FinanceBudgetHistoryData
        >,
      ),
      FinanceBudgetHistoryData,
      PrefetchHooks Function()
    >;
typedef $$FinanceReconciliationsTableCreateCompanionBuilder =
    FinanceReconciliationsCompanion Function({
      required String id,
      required String accountId,
      required int ledgerBalanceMinor,
      required int statementBalanceMinor,
      required int differenceMinor,
      Value<String?> reason,
      required DateTime reconciledAt,
      Value<int> rowid,
    });
typedef $$FinanceReconciliationsTableUpdateCompanionBuilder =
    FinanceReconciliationsCompanion Function({
      Value<String> id,
      Value<String> accountId,
      Value<int> ledgerBalanceMinor,
      Value<int> statementBalanceMinor,
      Value<int> differenceMinor,
      Value<String?> reason,
      Value<DateTime> reconciledAt,
      Value<int> rowid,
    });

class $$FinanceReconciliationsTableFilterComposer
    extends Composer<_$WispenDatabase, $FinanceReconciliationsTable> {
  $$FinanceReconciliationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get accountId => $composableBuilder(
    column: $table.accountId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ledgerBalanceMinor => $composableBuilder(
    column: $table.ledgerBalanceMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get statementBalanceMinor => $composableBuilder(
    column: $table.statementBalanceMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get differenceMinor => $composableBuilder(
    column: $table.differenceMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get reconciledAt => $composableBuilder(
    column: $table.reconciledAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FinanceReconciliationsTableOrderingComposer
    extends Composer<_$WispenDatabase, $FinanceReconciliationsTable> {
  $$FinanceReconciliationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get accountId => $composableBuilder(
    column: $table.accountId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ledgerBalanceMinor => $composableBuilder(
    column: $table.ledgerBalanceMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get statementBalanceMinor => $composableBuilder(
    column: $table.statementBalanceMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get differenceMinor => $composableBuilder(
    column: $table.differenceMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get reconciledAt => $composableBuilder(
    column: $table.reconciledAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FinanceReconciliationsTableAnnotationComposer
    extends Composer<_$WispenDatabase, $FinanceReconciliationsTable> {
  $$FinanceReconciliationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get accountId =>
      $composableBuilder(column: $table.accountId, builder: (column) => column);

  GeneratedColumn<int> get ledgerBalanceMinor => $composableBuilder(
    column: $table.ledgerBalanceMinor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get statementBalanceMinor => $composableBuilder(
    column: $table.statementBalanceMinor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get differenceMinor => $composableBuilder(
    column: $table.differenceMinor,
    builder: (column) => column,
  );

  GeneratedColumn<String> get reason =>
      $composableBuilder(column: $table.reason, builder: (column) => column);

  GeneratedColumn<DateTime> get reconciledAt => $composableBuilder(
    column: $table.reconciledAt,
    builder: (column) => column,
  );
}

class $$FinanceReconciliationsTableTableManager
    extends
        RootTableManager<
          _$WispenDatabase,
          $FinanceReconciliationsTable,
          FinanceReconciliation,
          $$FinanceReconciliationsTableFilterComposer,
          $$FinanceReconciliationsTableOrderingComposer,
          $$FinanceReconciliationsTableAnnotationComposer,
          $$FinanceReconciliationsTableCreateCompanionBuilder,
          $$FinanceReconciliationsTableUpdateCompanionBuilder,
          (
            FinanceReconciliation,
            BaseReferences<
              _$WispenDatabase,
              $FinanceReconciliationsTable,
              FinanceReconciliation
            >,
          ),
          FinanceReconciliation,
          PrefetchHooks Function()
        > {
  $$FinanceReconciliationsTableTableManager(
    _$WispenDatabase db,
    $FinanceReconciliationsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FinanceReconciliationsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$FinanceReconciliationsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$FinanceReconciliationsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> accountId = const Value.absent(),
                Value<int> ledgerBalanceMinor = const Value.absent(),
                Value<int> statementBalanceMinor = const Value.absent(),
                Value<int> differenceMinor = const Value.absent(),
                Value<String?> reason = const Value.absent(),
                Value<DateTime> reconciledAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FinanceReconciliationsCompanion(
                id: id,
                accountId: accountId,
                ledgerBalanceMinor: ledgerBalanceMinor,
                statementBalanceMinor: statementBalanceMinor,
                differenceMinor: differenceMinor,
                reason: reason,
                reconciledAt: reconciledAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String accountId,
                required int ledgerBalanceMinor,
                required int statementBalanceMinor,
                required int differenceMinor,
                Value<String?> reason = const Value.absent(),
                required DateTime reconciledAt,
                Value<int> rowid = const Value.absent(),
              }) => FinanceReconciliationsCompanion.insert(
                id: id,
                accountId: accountId,
                ledgerBalanceMinor: ledgerBalanceMinor,
                statementBalanceMinor: statementBalanceMinor,
                differenceMinor: differenceMinor,
                reason: reason,
                reconciledAt: reconciledAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $FinanceReconciliationsTable,
                    FinanceReconciliation
                  >(table),
                  BaseReferences<
                    _$WispenDatabase,
                    $FinanceReconciliationsTable,
                    FinanceReconciliation
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FinanceReconciliationsTableProcessedTableManager =
    ProcessedTableManager<
      _$WispenDatabase,
      $FinanceReconciliationsTable,
      FinanceReconciliation,
      $$FinanceReconciliationsTableFilterComposer,
      $$FinanceReconciliationsTableOrderingComposer,
      $$FinanceReconciliationsTableAnnotationComposer,
      $$FinanceReconciliationsTableCreateCompanionBuilder,
      $$FinanceReconciliationsTableUpdateCompanionBuilder,
      (
        FinanceReconciliation,
        BaseReferences<
          _$WispenDatabase,
          $FinanceReconciliationsTable,
          FinanceReconciliation
        >,
      ),
      FinanceReconciliation,
      PrefetchHooks Function()
    >;

class $WispenDatabaseManager {
  final _$WispenDatabase _db;
  $WispenDatabaseManager(this._db);
  $$FinanceTransactionsTableTableManager get financeTransactions =>
      $$FinanceTransactionsTableTableManager(_db, _db.financeTransactions);
  $$FinanceBudgetsTableTableManager get financeBudgets =>
      $$FinanceBudgetsTableTableManager(_db, _db.financeBudgets);
  $$FinanceGoalsTableTableManager get financeGoals =>
      $$FinanceGoalsTableTableManager(_db, _db.financeGoals);
  $$FinanceAccountsTableTableManager get financeAccounts =>
      $$FinanceAccountsTableTableManager(_db, _db.financeAccounts);
  $$AppPreferencesTableTableManager get appPreferences =>
      $$AppPreferencesTableTableManager(_db, _db.appPreferences);
  $$FinanceTransfersTableTableManager get financeTransfers =>
      $$FinanceTransfersTableTableManager(_db, _db.financeTransfers);
  $$FinanceCategoriesTableTableManager get financeCategories =>
      $$FinanceCategoriesTableTableManager(_db, _db.financeCategories);
  $$FinanceBudgetAlertEventsTableTableManager get financeBudgetAlertEvents =>
      $$FinanceBudgetAlertEventsTableTableManager(
        _db,
        _db.financeBudgetAlertEvents,
      );
  $$FinanceRecurringRulesTableTableManager get financeRecurringRules =>
      $$FinanceRecurringRulesTableTableManager(_db, _db.financeRecurringRules);
  $$FinanceGoalContributionsTableTableManager get financeGoalContributions =>
      $$FinanceGoalContributionsTableTableManager(
        _db,
        _db.financeGoalContributions,
      );
  $$FinanceBudgetHistoryTableTableManager get financeBudgetHistory =>
      $$FinanceBudgetHistoryTableTableManager(_db, _db.financeBudgetHistory);
  $$FinanceReconciliationsTableTableManager get financeReconciliations =>
      $$FinanceReconciliationsTableTableManager(
        _db,
        _db.financeReconciliations,
      );
}
