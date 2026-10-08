// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $FornecedorTableTable extends FornecedorTable
    with TableInfo<$FornecedorTableTable, FornecedorTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FornecedorTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      clientDefault: () => Uuid().v4());
  static const VerificationMeta _nomeMeta = const VerificationMeta('nome');
  @override
  late final GeneratedColumn<String> nome = GeneratedColumn<String>(
      'nome', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _contatoMeta =
      const VerificationMeta('contato');
  @override
  late final GeneratedColumn<String> contato = GeneratedColumn<String>(
      'contato', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _telefoneMeta =
      const VerificationMeta('telefone');
  @override
  late final GeneratedColumn<String> telefone = GeneratedColumn<String>(
      'telefone', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
      'email', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _observacaoMeta =
      const VerificationMeta('observacao');
  @override
  late final GeneratedColumn<String> observacao = GeneratedColumn<String>(
      'observacao', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  late final GeneratedColumnWithTypeConverter<TipoServico, String> tipoServico =
      GeneratedColumn<String>('tipo_servico', aliasedName, false,
              type: DriftSqlType.string, requiredDuringInsert: true)
          .withConverter<TipoServico>(
              $FornecedorTableTable.$convertertipoServico);
  @override
  List<GeneratedColumn> get $columns =>
      [id, nome, contato, telefone, email, observacao, tipoServico];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'fornecedor_table';
  @override
  VerificationContext validateIntegrity(
      Insertable<FornecedorTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nome')) {
      context.handle(
          _nomeMeta, nome.isAcceptableOrUnknown(data['nome']!, _nomeMeta));
    } else if (isInserting) {
      context.missing(_nomeMeta);
    }
    if (data.containsKey('contato')) {
      context.handle(_contatoMeta,
          contato.isAcceptableOrUnknown(data['contato']!, _contatoMeta));
    } else if (isInserting) {
      context.missing(_contatoMeta);
    }
    if (data.containsKey('telefone')) {
      context.handle(_telefoneMeta,
          telefone.isAcceptableOrUnknown(data['telefone']!, _telefoneMeta));
    } else if (isInserting) {
      context.missing(_telefoneMeta);
    }
    if (data.containsKey('email')) {
      context.handle(
          _emailMeta, email.isAcceptableOrUnknown(data['email']!, _emailMeta));
    } else if (isInserting) {
      context.missing(_emailMeta);
    }
    if (data.containsKey('observacao')) {
      context.handle(
          _observacaoMeta,
          observacao.isAcceptableOrUnknown(
              data['observacao']!, _observacaoMeta));
    } else if (isInserting) {
      context.missing(_observacaoMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FornecedorTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FornecedorTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      nome: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}nome'])!,
      contato: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}contato'])!,
      telefone: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}telefone'])!,
      email: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}email'])!,
      observacao: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}observacao'])!,
      tipoServico: $FornecedorTableTable.$convertertipoServico.fromSql(
          attachedDatabase.typeMapping.read(
              DriftSqlType.string, data['${effectivePrefix}tipo_servico'])!),
    );
  }

  @override
  $FornecedorTableTable createAlias(String alias) {
    return $FornecedorTableTable(attachedDatabase, alias);
  }

  static TypeConverter<TipoServico, String> $convertertipoServico =
      const SqliteTipoServicoConverter();
}

class FornecedorTableData extends DataClass
    implements Insertable<FornecedorTableData> {
  final String id;
  final String nome;
  final String contato;
  final String telefone;
  final String email;
  final String observacao;
  final TipoServico tipoServico;
  const FornecedorTableData(
      {required this.id,
      required this.nome,
      required this.contato,
      required this.telefone,
      required this.email,
      required this.observacao,
      required this.tipoServico});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['nome'] = Variable<String>(nome);
    map['contato'] = Variable<String>(contato);
    map['telefone'] = Variable<String>(telefone);
    map['email'] = Variable<String>(email);
    map['observacao'] = Variable<String>(observacao);
    {
      map['tipo_servico'] = Variable<String>(
          $FornecedorTableTable.$convertertipoServico.toSql(tipoServico));
    }
    return map;
  }

  FornecedorTableCompanion toCompanion(bool nullToAbsent) {
    return FornecedorTableCompanion(
      id: Value(id),
      nome: Value(nome),
      contato: Value(contato),
      telefone: Value(telefone),
      email: Value(email),
      observacao: Value(observacao),
      tipoServico: Value(tipoServico),
    );
  }

  factory FornecedorTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FornecedorTableData(
      id: serializer.fromJson<String>(json['id']),
      nome: serializer.fromJson<String>(json['nome']),
      contato: serializer.fromJson<String>(json['contato']),
      telefone: serializer.fromJson<String>(json['telefone']),
      email: serializer.fromJson<String>(json['email']),
      observacao: serializer.fromJson<String>(json['observacao']),
      tipoServico: serializer.fromJson<TipoServico>(json['tipoServico']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'nome': serializer.toJson<String>(nome),
      'contato': serializer.toJson<String>(contato),
      'telefone': serializer.toJson<String>(telefone),
      'email': serializer.toJson<String>(email),
      'observacao': serializer.toJson<String>(observacao),
      'tipoServico': serializer.toJson<TipoServico>(tipoServico),
    };
  }

  FornecedorTableData copyWith(
          {String? id,
          String? nome,
          String? contato,
          String? telefone,
          String? email,
          String? observacao,
          TipoServico? tipoServico}) =>
      FornecedorTableData(
        id: id ?? this.id,
        nome: nome ?? this.nome,
        contato: contato ?? this.contato,
        telefone: telefone ?? this.telefone,
        email: email ?? this.email,
        observacao: observacao ?? this.observacao,
        tipoServico: tipoServico ?? this.tipoServico,
      );
  FornecedorTableData copyWithCompanion(FornecedorTableCompanion data) {
    return FornecedorTableData(
      id: data.id.present ? data.id.value : this.id,
      nome: data.nome.present ? data.nome.value : this.nome,
      contato: data.contato.present ? data.contato.value : this.contato,
      telefone: data.telefone.present ? data.telefone.value : this.telefone,
      email: data.email.present ? data.email.value : this.email,
      observacao:
          data.observacao.present ? data.observacao.value : this.observacao,
      tipoServico:
          data.tipoServico.present ? data.tipoServico.value : this.tipoServico,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FornecedorTableData(')
          ..write('id: $id, ')
          ..write('nome: $nome, ')
          ..write('contato: $contato, ')
          ..write('telefone: $telefone, ')
          ..write('email: $email, ')
          ..write('observacao: $observacao, ')
          ..write('tipoServico: $tipoServico')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, nome, contato, telefone, email, observacao, tipoServico);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FornecedorTableData &&
          other.id == this.id &&
          other.nome == this.nome &&
          other.contato == this.contato &&
          other.telefone == this.telefone &&
          other.email == this.email &&
          other.observacao == this.observacao &&
          other.tipoServico == this.tipoServico);
}

class FornecedorTableCompanion extends UpdateCompanion<FornecedorTableData> {
  final Value<String> id;
  final Value<String> nome;
  final Value<String> contato;
  final Value<String> telefone;
  final Value<String> email;
  final Value<String> observacao;
  final Value<TipoServico> tipoServico;
  final Value<int> rowid;
  const FornecedorTableCompanion({
    this.id = const Value.absent(),
    this.nome = const Value.absent(),
    this.contato = const Value.absent(),
    this.telefone = const Value.absent(),
    this.email = const Value.absent(),
    this.observacao = const Value.absent(),
    this.tipoServico = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FornecedorTableCompanion.insert({
    this.id = const Value.absent(),
    required String nome,
    required String contato,
    required String telefone,
    required String email,
    required String observacao,
    required TipoServico tipoServico,
    this.rowid = const Value.absent(),
  })  : nome = Value(nome),
        contato = Value(contato),
        telefone = Value(telefone),
        email = Value(email),
        observacao = Value(observacao),
        tipoServico = Value(tipoServico);
  static Insertable<FornecedorTableData> custom({
    Expression<String>? id,
    Expression<String>? nome,
    Expression<String>? contato,
    Expression<String>? telefone,
    Expression<String>? email,
    Expression<String>? observacao,
    Expression<String>? tipoServico,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nome != null) 'nome': nome,
      if (contato != null) 'contato': contato,
      if (telefone != null) 'telefone': telefone,
      if (email != null) 'email': email,
      if (observacao != null) 'observacao': observacao,
      if (tipoServico != null) 'tipo_servico': tipoServico,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FornecedorTableCompanion copyWith(
      {Value<String>? id,
      Value<String>? nome,
      Value<String>? contato,
      Value<String>? telefone,
      Value<String>? email,
      Value<String>? observacao,
      Value<TipoServico>? tipoServico,
      Value<int>? rowid}) {
    return FornecedorTableCompanion(
      id: id ?? this.id,
      nome: nome ?? this.nome,
      contato: contato ?? this.contato,
      telefone: telefone ?? this.telefone,
      email: email ?? this.email,
      observacao: observacao ?? this.observacao,
      tipoServico: tipoServico ?? this.tipoServico,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (nome.present) {
      map['nome'] = Variable<String>(nome.value);
    }
    if (contato.present) {
      map['contato'] = Variable<String>(contato.value);
    }
    if (telefone.present) {
      map['telefone'] = Variable<String>(telefone.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (observacao.present) {
      map['observacao'] = Variable<String>(observacao.value);
    }
    if (tipoServico.present) {
      map['tipo_servico'] = Variable<String>(
          $FornecedorTableTable.$convertertipoServico.toSql(tipoServico.value));
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FornecedorTableCompanion(')
          ..write('id: $id, ')
          ..write('nome: $nome, ')
          ..write('contato: $contato, ')
          ..write('telefone: $telefone, ')
          ..write('email: $email, ')
          ..write('observacao: $observacao, ')
          ..write('tipoServico: $tipoServico, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FormatoTableTable extends FormatoTable
    with TableInfo<$FormatoTableTable, FormatoTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FormatoTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      clientDefault: () => Uuid().v4());
  static const VerificationMeta _descricaoMeta =
      const VerificationMeta('descricao');
  @override
  late final GeneratedColumn<String> descricao = GeneratedColumn<String>(
      'descricao', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [id, descricao];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'formato_table';
  @override
  VerificationContext validateIntegrity(Insertable<FormatoTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('descricao')) {
      context.handle(_descricaoMeta,
          descricao.isAcceptableOrUnknown(data['descricao']!, _descricaoMeta));
    } else if (isInserting) {
      context.missing(_descricaoMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FormatoTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FormatoTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      descricao: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}descricao'])!,
    );
  }

  @override
  $FormatoTableTable createAlias(String alias) {
    return $FormatoTableTable(attachedDatabase, alias);
  }
}

class FormatoTableData extends DataClass
    implements Insertable<FormatoTableData> {
  final String id;
  final String descricao;
  const FormatoTableData({required this.id, required this.descricao});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['descricao'] = Variable<String>(descricao);
    return map;
  }

  FormatoTableCompanion toCompanion(bool nullToAbsent) {
    return FormatoTableCompanion(
      id: Value(id),
      descricao: Value(descricao),
    );
  }

  factory FormatoTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FormatoTableData(
      id: serializer.fromJson<String>(json['id']),
      descricao: serializer.fromJson<String>(json['descricao']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'descricao': serializer.toJson<String>(descricao),
    };
  }

  FormatoTableData copyWith({String? id, String? descricao}) =>
      FormatoTableData(
        id: id ?? this.id,
        descricao: descricao ?? this.descricao,
      );
  FormatoTableData copyWithCompanion(FormatoTableCompanion data) {
    return FormatoTableData(
      id: data.id.present ? data.id.value : this.id,
      descricao: data.descricao.present ? data.descricao.value : this.descricao,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FormatoTableData(')
          ..write('id: $id, ')
          ..write('descricao: $descricao')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, descricao);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FormatoTableData &&
          other.id == this.id &&
          other.descricao == this.descricao);
}

class FormatoTableCompanion extends UpdateCompanion<FormatoTableData> {
  final Value<String> id;
  final Value<String> descricao;
  final Value<int> rowid;
  const FormatoTableCompanion({
    this.id = const Value.absent(),
    this.descricao = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FormatoTableCompanion.insert({
    this.id = const Value.absent(),
    required String descricao,
    this.rowid = const Value.absent(),
  }) : descricao = Value(descricao);
  static Insertable<FormatoTableData> custom({
    Expression<String>? id,
    Expression<String>? descricao,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (descricao != null) 'descricao': descricao,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FormatoTableCompanion copyWith(
      {Value<String>? id, Value<String>? descricao, Value<int>? rowid}) {
    return FormatoTableCompanion(
      id: id ?? this.id,
      descricao: descricao ?? this.descricao,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (descricao.present) {
      map['descricao'] = Variable<String>(descricao.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FormatoTableCompanion(')
          ..write('id: $id, ')
          ..write('descricao: $descricao, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ViaCoresTableTable extends ViaCoresTable
    with TableInfo<$ViaCoresTableTable, ViaCoresTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ViaCoresTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      clientDefault: () => Uuid().v4());
  static const VerificationMeta _descricaoMeta =
      const VerificationMeta('descricao');
  @override
  late final GeneratedColumn<String> descricao = GeneratedColumn<String>(
      'descricao', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [id, descricao];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'via_cores_table';
  @override
  VerificationContext validateIntegrity(Insertable<ViaCoresTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('descricao')) {
      context.handle(_descricaoMeta,
          descricao.isAcceptableOrUnknown(data['descricao']!, _descricaoMeta));
    } else if (isInserting) {
      context.missing(_descricaoMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ViaCoresTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ViaCoresTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      descricao: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}descricao'])!,
    );
  }

  @override
  $ViaCoresTableTable createAlias(String alias) {
    return $ViaCoresTableTable(attachedDatabase, alias);
  }
}

class ViaCoresTableData extends DataClass
    implements Insertable<ViaCoresTableData> {
  final String id;
  final String descricao;
  const ViaCoresTableData({required this.id, required this.descricao});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['descricao'] = Variable<String>(descricao);
    return map;
  }

  ViaCoresTableCompanion toCompanion(bool nullToAbsent) {
    return ViaCoresTableCompanion(
      id: Value(id),
      descricao: Value(descricao),
    );
  }

  factory ViaCoresTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ViaCoresTableData(
      id: serializer.fromJson<String>(json['id']),
      descricao: serializer.fromJson<String>(json['descricao']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'descricao': serializer.toJson<String>(descricao),
    };
  }

  ViaCoresTableData copyWith({String? id, String? descricao}) =>
      ViaCoresTableData(
        id: id ?? this.id,
        descricao: descricao ?? this.descricao,
      );
  ViaCoresTableData copyWithCompanion(ViaCoresTableCompanion data) {
    return ViaCoresTableData(
      id: data.id.present ? data.id.value : this.id,
      descricao: data.descricao.present ? data.descricao.value : this.descricao,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ViaCoresTableData(')
          ..write('id: $id, ')
          ..write('descricao: $descricao')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, descricao);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ViaCoresTableData &&
          other.id == this.id &&
          other.descricao == this.descricao);
}

class ViaCoresTableCompanion extends UpdateCompanion<ViaCoresTableData> {
  final Value<String> id;
  final Value<String> descricao;
  final Value<int> rowid;
  const ViaCoresTableCompanion({
    this.id = const Value.absent(),
    this.descricao = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ViaCoresTableCompanion.insert({
    this.id = const Value.absent(),
    required String descricao,
    this.rowid = const Value.absent(),
  }) : descricao = Value(descricao);
  static Insertable<ViaCoresTableData> custom({
    Expression<String>? id,
    Expression<String>? descricao,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (descricao != null) 'descricao': descricao,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ViaCoresTableCompanion copyWith(
      {Value<String>? id, Value<String>? descricao, Value<int>? rowid}) {
    return ViaCoresTableCompanion(
      id: id ?? this.id,
      descricao: descricao ?? this.descricao,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (descricao.present) {
      map['descricao'] = Variable<String>(descricao.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ViaCoresTableCompanion(')
          ..write('id: $id, ')
          ..write('descricao: $descricao, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PapelTableTable extends PapelTable
    with TableInfo<$PapelTableTable, PapelTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PapelTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      clientDefault: () => Uuid().v4());
  static const VerificationMeta _descricaoMeta =
      const VerificationMeta('descricao');
  @override
  late final GeneratedColumn<String> descricao = GeneratedColumn<String>(
      'descricao', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _quantidadePapelMeta =
      const VerificationMeta('quantidadePapel');
  @override
  late final GeneratedColumn<int> quantidadePapel = GeneratedColumn<int>(
      'quantidade_papel', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [id, descricao, quantidadePapel];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'papel_table';
  @override
  VerificationContext validateIntegrity(Insertable<PapelTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('descricao')) {
      context.handle(_descricaoMeta,
          descricao.isAcceptableOrUnknown(data['descricao']!, _descricaoMeta));
    } else if (isInserting) {
      context.missing(_descricaoMeta);
    }
    if (data.containsKey('quantidade_papel')) {
      context.handle(
          _quantidadePapelMeta,
          quantidadePapel.isAcceptableOrUnknown(
              data['quantidade_papel']!, _quantidadePapelMeta));
    } else if (isInserting) {
      context.missing(_quantidadePapelMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PapelTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PapelTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      descricao: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}descricao'])!,
      quantidadePapel: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}quantidade_papel'])!,
    );
  }

  @override
  $PapelTableTable createAlias(String alias) {
    return $PapelTableTable(attachedDatabase, alias);
  }
}

class PapelTableData extends DataClass implements Insertable<PapelTableData> {
  final String id;
  final String descricao;
  final int quantidadePapel;
  const PapelTableData(
      {required this.id,
      required this.descricao,
      required this.quantidadePapel});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['descricao'] = Variable<String>(descricao);
    map['quantidade_papel'] = Variable<int>(quantidadePapel);
    return map;
  }

  PapelTableCompanion toCompanion(bool nullToAbsent) {
    return PapelTableCompanion(
      id: Value(id),
      descricao: Value(descricao),
      quantidadePapel: Value(quantidadePapel),
    );
  }

  factory PapelTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PapelTableData(
      id: serializer.fromJson<String>(json['id']),
      descricao: serializer.fromJson<String>(json['descricao']),
      quantidadePapel: serializer.fromJson<int>(json['quantidadePapel']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'descricao': serializer.toJson<String>(descricao),
      'quantidadePapel': serializer.toJson<int>(quantidadePapel),
    };
  }

  PapelTableData copyWith(
          {String? id, String? descricao, int? quantidadePapel}) =>
      PapelTableData(
        id: id ?? this.id,
        descricao: descricao ?? this.descricao,
        quantidadePapel: quantidadePapel ?? this.quantidadePapel,
      );
  PapelTableData copyWithCompanion(PapelTableCompanion data) {
    return PapelTableData(
      id: data.id.present ? data.id.value : this.id,
      descricao: data.descricao.present ? data.descricao.value : this.descricao,
      quantidadePapel: data.quantidadePapel.present
          ? data.quantidadePapel.value
          : this.quantidadePapel,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PapelTableData(')
          ..write('id: $id, ')
          ..write('descricao: $descricao, ')
          ..write('quantidadePapel: $quantidadePapel')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, descricao, quantidadePapel);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PapelTableData &&
          other.id == this.id &&
          other.descricao == this.descricao &&
          other.quantidadePapel == this.quantidadePapel);
}

class PapelTableCompanion extends UpdateCompanion<PapelTableData> {
  final Value<String> id;
  final Value<String> descricao;
  final Value<int> quantidadePapel;
  final Value<int> rowid;
  const PapelTableCompanion({
    this.id = const Value.absent(),
    this.descricao = const Value.absent(),
    this.quantidadePapel = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PapelTableCompanion.insert({
    this.id = const Value.absent(),
    required String descricao,
    required int quantidadePapel,
    this.rowid = const Value.absent(),
  })  : descricao = Value(descricao),
        quantidadePapel = Value(quantidadePapel);
  static Insertable<PapelTableData> custom({
    Expression<String>? id,
    Expression<String>? descricao,
    Expression<int>? quantidadePapel,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (descricao != null) 'descricao': descricao,
      if (quantidadePapel != null) 'quantidade_papel': quantidadePapel,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PapelTableCompanion copyWith(
      {Value<String>? id,
      Value<String>? descricao,
      Value<int>? quantidadePapel,
      Value<int>? rowid}) {
    return PapelTableCompanion(
      id: id ?? this.id,
      descricao: descricao ?? this.descricao,
      quantidadePapel: quantidadePapel ?? this.quantidadePapel,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (descricao.present) {
      map['descricao'] = Variable<String>(descricao.value);
    }
    if (quantidadePapel.present) {
      map['quantidade_papel'] = Variable<int>(quantidadePapel.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PapelTableCompanion(')
          ..write('id: $id, ')
          ..write('descricao: $descricao, ')
          ..write('quantidadePapel: $quantidadePapel, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $UfTableTable extends UfTable with TableInfo<$UfTableTable, UfTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UfTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      clientDefault: () => Uuid().v4());
  static const VerificationMeta _descricaoMeta =
      const VerificationMeta('descricao');
  @override
  late final GeneratedColumn<String> descricao = GeneratedColumn<String>(
      'descricao', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _siglaMeta = const VerificationMeta('sigla');
  @override
  late final GeneratedColumn<String> sigla = GeneratedColumn<String>(
      'sigla', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 2, maxTextLength: 2),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [id, descricao, sigla];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'uf_table';
  @override
  VerificationContext validateIntegrity(Insertable<UfTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('descricao')) {
      context.handle(_descricaoMeta,
          descricao.isAcceptableOrUnknown(data['descricao']!, _descricaoMeta));
    } else if (isInserting) {
      context.missing(_descricaoMeta);
    }
    if (data.containsKey('sigla')) {
      context.handle(
          _siglaMeta, sigla.isAcceptableOrUnknown(data['sigla']!, _siglaMeta));
    } else if (isInserting) {
      context.missing(_siglaMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UfTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UfTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      descricao: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}descricao'])!,
      sigla: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sigla'])!,
    );
  }

  @override
  $UfTableTable createAlias(String alias) {
    return $UfTableTable(attachedDatabase, alias);
  }
}

class UfTableData extends DataClass implements Insertable<UfTableData> {
  final String id;
  final String descricao;
  final String sigla;
  const UfTableData(
      {required this.id, required this.descricao, required this.sigla});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['descricao'] = Variable<String>(descricao);
    map['sigla'] = Variable<String>(sigla);
    return map;
  }

  UfTableCompanion toCompanion(bool nullToAbsent) {
    return UfTableCompanion(
      id: Value(id),
      descricao: Value(descricao),
      sigla: Value(sigla),
    );
  }

  factory UfTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UfTableData(
      id: serializer.fromJson<String>(json['id']),
      descricao: serializer.fromJson<String>(json['descricao']),
      sigla: serializer.fromJson<String>(json['sigla']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'descricao': serializer.toJson<String>(descricao),
      'sigla': serializer.toJson<String>(sigla),
    };
  }

  UfTableData copyWith({String? id, String? descricao, String? sigla}) =>
      UfTableData(
        id: id ?? this.id,
        descricao: descricao ?? this.descricao,
        sigla: sigla ?? this.sigla,
      );
  UfTableData copyWithCompanion(UfTableCompanion data) {
    return UfTableData(
      id: data.id.present ? data.id.value : this.id,
      descricao: data.descricao.present ? data.descricao.value : this.descricao,
      sigla: data.sigla.present ? data.sigla.value : this.sigla,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UfTableData(')
          ..write('id: $id, ')
          ..write('descricao: $descricao, ')
          ..write('sigla: $sigla')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, descricao, sigla);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UfTableData &&
          other.id == this.id &&
          other.descricao == this.descricao &&
          other.sigla == this.sigla);
}

class UfTableCompanion extends UpdateCompanion<UfTableData> {
  final Value<String> id;
  final Value<String> descricao;
  final Value<String> sigla;
  final Value<int> rowid;
  const UfTableCompanion({
    this.id = const Value.absent(),
    this.descricao = const Value.absent(),
    this.sigla = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UfTableCompanion.insert({
    this.id = const Value.absent(),
    required String descricao,
    required String sigla,
    this.rowid = const Value.absent(),
  })  : descricao = Value(descricao),
        sigla = Value(sigla);
  static Insertable<UfTableData> custom({
    Expression<String>? id,
    Expression<String>? descricao,
    Expression<String>? sigla,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (descricao != null) 'descricao': descricao,
      if (sigla != null) 'sigla': sigla,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UfTableCompanion copyWith(
      {Value<String>? id,
      Value<String>? descricao,
      Value<String>? sigla,
      Value<int>? rowid}) {
    return UfTableCompanion(
      id: id ?? this.id,
      descricao: descricao ?? this.descricao,
      sigla: sigla ?? this.sigla,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (descricao.present) {
      map['descricao'] = Variable<String>(descricao.value);
    }
    if (sigla.present) {
      map['sigla'] = Variable<String>(sigla.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UfTableCompanion(')
          ..write('id: $id, ')
          ..write('descricao: $descricao, ')
          ..write('sigla: $sigla, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ClientesTableTable extends ClientesTable
    with TableInfo<$ClientesTableTable, ClientesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ClientesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      clientDefault: () => Uuid().v4());
  static const VerificationMeta _nomeEmpresaMeta =
      const VerificationMeta('nomeEmpresa');
  @override
  late final GeneratedColumn<String> nomeEmpresa = GeneratedColumn<String>(
      'nome_empresa', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _documentoMeta =
      const VerificationMeta('documento');
  @override
  late final GeneratedColumn<String> documento = GeneratedColumn<String>(
      'documento', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 0, maxTextLength: 14),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
      'email', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _contatoMeta =
      const VerificationMeta('contato');
  @override
  late final GeneratedColumn<String> contato = GeneratedColumn<String>(
      'contato', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _telefoneMeta =
      const VerificationMeta('telefone');
  @override
  late final GeneratedColumn<String> telefone = GeneratedColumn<String>(
      'telefone', aliasedName, true,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 0, maxTextLength: 11),
      type: DriftSqlType.string,
      requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns =>
      [id, nomeEmpresa, documento, email, contato, telefone];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'clientes_table';
  @override
  VerificationContext validateIntegrity(Insertable<ClientesTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nome_empresa')) {
      context.handle(
          _nomeEmpresaMeta,
          nomeEmpresa.isAcceptableOrUnknown(
              data['nome_empresa']!, _nomeEmpresaMeta));
    } else if (isInserting) {
      context.missing(_nomeEmpresaMeta);
    }
    if (data.containsKey('documento')) {
      context.handle(_documentoMeta,
          documento.isAcceptableOrUnknown(data['documento']!, _documentoMeta));
    } else if (isInserting) {
      context.missing(_documentoMeta);
    }
    if (data.containsKey('email')) {
      context.handle(
          _emailMeta, email.isAcceptableOrUnknown(data['email']!, _emailMeta));
    }
    if (data.containsKey('contato')) {
      context.handle(_contatoMeta,
          contato.isAcceptableOrUnknown(data['contato']!, _contatoMeta));
    }
    if (data.containsKey('telefone')) {
      context.handle(_telefoneMeta,
          telefone.isAcceptableOrUnknown(data['telefone']!, _telefoneMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ClientesTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ClientesTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      nomeEmpresa: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}nome_empresa'])!,
      documento: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}documento'])!,
      email: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}email']),
      contato: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}contato']),
      telefone: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}telefone']),
    );
  }

  @override
  $ClientesTableTable createAlias(String alias) {
    return $ClientesTableTable(attachedDatabase, alias);
  }
}

class ClientesTableData extends DataClass
    implements Insertable<ClientesTableData> {
  final String id;
  final String nomeEmpresa;
  final String documento;
  final String? email;
  final String? contato;
  final String? telefone;
  const ClientesTableData(
      {required this.id,
      required this.nomeEmpresa,
      required this.documento,
      this.email,
      this.contato,
      this.telefone});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['nome_empresa'] = Variable<String>(nomeEmpresa);
    map['documento'] = Variable<String>(documento);
    if (!nullToAbsent || email != null) {
      map['email'] = Variable<String>(email);
    }
    if (!nullToAbsent || contato != null) {
      map['contato'] = Variable<String>(contato);
    }
    if (!nullToAbsent || telefone != null) {
      map['telefone'] = Variable<String>(telefone);
    }
    return map;
  }

  ClientesTableCompanion toCompanion(bool nullToAbsent) {
    return ClientesTableCompanion(
      id: Value(id),
      nomeEmpresa: Value(nomeEmpresa),
      documento: Value(documento),
      email:
          email == null && nullToAbsent ? const Value.absent() : Value(email),
      contato: contato == null && nullToAbsent
          ? const Value.absent()
          : Value(contato),
      telefone: telefone == null && nullToAbsent
          ? const Value.absent()
          : Value(telefone),
    );
  }

  factory ClientesTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ClientesTableData(
      id: serializer.fromJson<String>(json['id']),
      nomeEmpresa: serializer.fromJson<String>(json['nomeEmpresa']),
      documento: serializer.fromJson<String>(json['documento']),
      email: serializer.fromJson<String?>(json['email']),
      contato: serializer.fromJson<String?>(json['contato']),
      telefone: serializer.fromJson<String?>(json['telefone']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'nomeEmpresa': serializer.toJson<String>(nomeEmpresa),
      'documento': serializer.toJson<String>(documento),
      'email': serializer.toJson<String?>(email),
      'contato': serializer.toJson<String?>(contato),
      'telefone': serializer.toJson<String?>(telefone),
    };
  }

  ClientesTableData copyWith(
          {String? id,
          String? nomeEmpresa,
          String? documento,
          Value<String?> email = const Value.absent(),
          Value<String?> contato = const Value.absent(),
          Value<String?> telefone = const Value.absent()}) =>
      ClientesTableData(
        id: id ?? this.id,
        nomeEmpresa: nomeEmpresa ?? this.nomeEmpresa,
        documento: documento ?? this.documento,
        email: email.present ? email.value : this.email,
        contato: contato.present ? contato.value : this.contato,
        telefone: telefone.present ? telefone.value : this.telefone,
      );
  ClientesTableData copyWithCompanion(ClientesTableCompanion data) {
    return ClientesTableData(
      id: data.id.present ? data.id.value : this.id,
      nomeEmpresa:
          data.nomeEmpresa.present ? data.nomeEmpresa.value : this.nomeEmpresa,
      documento: data.documento.present ? data.documento.value : this.documento,
      email: data.email.present ? data.email.value : this.email,
      contato: data.contato.present ? data.contato.value : this.contato,
      telefone: data.telefone.present ? data.telefone.value : this.telefone,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ClientesTableData(')
          ..write('id: $id, ')
          ..write('nomeEmpresa: $nomeEmpresa, ')
          ..write('documento: $documento, ')
          ..write('email: $email, ')
          ..write('contato: $contato, ')
          ..write('telefone: $telefone')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, nomeEmpresa, documento, email, contato, telefone);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ClientesTableData &&
          other.id == this.id &&
          other.nomeEmpresa == this.nomeEmpresa &&
          other.documento == this.documento &&
          other.email == this.email &&
          other.contato == this.contato &&
          other.telefone == this.telefone);
}

class ClientesTableCompanion extends UpdateCompanion<ClientesTableData> {
  final Value<String> id;
  final Value<String> nomeEmpresa;
  final Value<String> documento;
  final Value<String?> email;
  final Value<String?> contato;
  final Value<String?> telefone;
  final Value<int> rowid;
  const ClientesTableCompanion({
    this.id = const Value.absent(),
    this.nomeEmpresa = const Value.absent(),
    this.documento = const Value.absent(),
    this.email = const Value.absent(),
    this.contato = const Value.absent(),
    this.telefone = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ClientesTableCompanion.insert({
    this.id = const Value.absent(),
    required String nomeEmpresa,
    required String documento,
    this.email = const Value.absent(),
    this.contato = const Value.absent(),
    this.telefone = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : nomeEmpresa = Value(nomeEmpresa),
        documento = Value(documento);
  static Insertable<ClientesTableData> custom({
    Expression<String>? id,
    Expression<String>? nomeEmpresa,
    Expression<String>? documento,
    Expression<String>? email,
    Expression<String>? contato,
    Expression<String>? telefone,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nomeEmpresa != null) 'nome_empresa': nomeEmpresa,
      if (documento != null) 'documento': documento,
      if (email != null) 'email': email,
      if (contato != null) 'contato': contato,
      if (telefone != null) 'telefone': telefone,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ClientesTableCompanion copyWith(
      {Value<String>? id,
      Value<String>? nomeEmpresa,
      Value<String>? documento,
      Value<String?>? email,
      Value<String?>? contato,
      Value<String?>? telefone,
      Value<int>? rowid}) {
    return ClientesTableCompanion(
      id: id ?? this.id,
      nomeEmpresa: nomeEmpresa ?? this.nomeEmpresa,
      documento: documento ?? this.documento,
      email: email ?? this.email,
      contato: contato ?? this.contato,
      telefone: telefone ?? this.telefone,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (nomeEmpresa.present) {
      map['nome_empresa'] = Variable<String>(nomeEmpresa.value);
    }
    if (documento.present) {
      map['documento'] = Variable<String>(documento.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (contato.present) {
      map['contato'] = Variable<String>(contato.value);
    }
    if (telefone.present) {
      map['telefone'] = Variable<String>(telefone.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ClientesTableCompanion(')
          ..write('id: $id, ')
          ..write('nomeEmpresa: $nomeEmpresa, ')
          ..write('documento: $documento, ')
          ..write('email: $email, ')
          ..write('contato: $contato, ')
          ..write('telefone: $telefone, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $OrdemServicoTableTable extends OrdemServicoTable
    with TableInfo<$OrdemServicoTableTable, OrdemServicoTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OrdemServicoTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _clienteIdMeta =
      const VerificationMeta('clienteId');
  @override
  late final GeneratedColumn<String> clienteId = GeneratedColumn<String>(
      'cliente_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES clientes_table (id)'));
  static const VerificationMeta _formatoIdMeta =
      const VerificationMeta('formatoId');
  @override
  late final GeneratedColumn<String> formatoId = GeneratedColumn<String>(
      'formato_id', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES formato_table (id)'));
  static const VerificationMeta _papelIdMeta =
      const VerificationMeta('papelId');
  @override
  late final GeneratedColumn<String> papelId = GeneratedColumn<String>(
      'papel_id', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES papel_table (id)'));
  static const VerificationMeta _materialMeta =
      const VerificationMeta('material');
  @override
  late final GeneratedColumn<String> material = GeneratedColumn<String>(
      'material', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _corFrenteMeta =
      const VerificationMeta('corFrente');
  @override
  late final GeneratedColumn<String> corFrente = GeneratedColumn<String>(
      'cor_frente', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _corVersoMeta =
      const VerificationMeta('corVerso');
  @override
  late final GeneratedColumn<String> corVerso = GeneratedColumn<String>(
      'cor_verso', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _quantidadeFolhaMeta =
      const VerificationMeta('quantidadeFolha');
  @override
  late final GeneratedColumn<int> quantidadeFolha = GeneratedColumn<int>(
      'quantidade_folha', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _possuiNumeracaoMeta =
      const VerificationMeta('possuiNumeracao');
  @override
  late final GeneratedColumn<bool> possuiNumeracao = GeneratedColumn<bool>(
      'possui_numeracao', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("possui_numeracao" IN (0, 1))'),
      defaultValue: Constant(false));
  static const VerificationMeta _numeracaoInicialMeta =
      const VerificationMeta('numeracaoInicial');
  @override
  late final GeneratedColumn<int> numeracaoInicial = GeneratedColumn<int>(
      'numeracao_inicial', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _numeracaoFinalMeta =
      const VerificationMeta('numeracaoFinal');
  @override
  late final GeneratedColumn<int> numeracaoFinal = GeneratedColumn<int>(
      'numeracao_final', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _observacaoMeta =
      const VerificationMeta('observacao');
  @override
  late final GeneratedColumn<String> observacao = GeneratedColumn<String>(
      'observacao', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _valorCustoMeta =
      const VerificationMeta('valorCusto');
  @override
  late final GeneratedColumn<double> valorCusto = GeneratedColumn<double>(
      'valor_custo', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: Constant(0.0));
  static const VerificationMeta _valorTotalMeta =
      const VerificationMeta('valorTotal');
  @override
  late final GeneratedColumn<double> valorTotal = GeneratedColumn<double>(
      'valor_total', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: Constant(0.0));
  static const VerificationMeta _tamanhoImagemMeta =
      const VerificationMeta('tamanhoImagem');
  @override
  late final GeneratedColumn<String> tamanhoImagem = GeneratedColumn<String>(
      'tamanho_imagem', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        clienteId,
        formatoId,
        papelId,
        material,
        corFrente,
        corVerso,
        quantidadeFolha,
        possuiNumeracao,
        numeracaoInicial,
        numeracaoFinal,
        observacao,
        valorCusto,
        valorTotal,
        tamanhoImagem,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ordem_servico_table';
  @override
  VerificationContext validateIntegrity(
      Insertable<OrdemServicoTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('cliente_id')) {
      context.handle(_clienteIdMeta,
          clienteId.isAcceptableOrUnknown(data['cliente_id']!, _clienteIdMeta));
    } else if (isInserting) {
      context.missing(_clienteIdMeta);
    }
    if (data.containsKey('formato_id')) {
      context.handle(_formatoIdMeta,
          formatoId.isAcceptableOrUnknown(data['formato_id']!, _formatoIdMeta));
    }
    if (data.containsKey('papel_id')) {
      context.handle(_papelIdMeta,
          papelId.isAcceptableOrUnknown(data['papel_id']!, _papelIdMeta));
    }
    if (data.containsKey('material')) {
      context.handle(_materialMeta,
          material.isAcceptableOrUnknown(data['material']!, _materialMeta));
    } else if (isInserting) {
      context.missing(_materialMeta);
    }
    if (data.containsKey('cor_frente')) {
      context.handle(_corFrenteMeta,
          corFrente.isAcceptableOrUnknown(data['cor_frente']!, _corFrenteMeta));
    } else if (isInserting) {
      context.missing(_corFrenteMeta);
    }
    if (data.containsKey('cor_verso')) {
      context.handle(_corVersoMeta,
          corVerso.isAcceptableOrUnknown(data['cor_verso']!, _corVersoMeta));
    } else if (isInserting) {
      context.missing(_corVersoMeta);
    }
    if (data.containsKey('quantidade_folha')) {
      context.handle(
          _quantidadeFolhaMeta,
          quantidadeFolha.isAcceptableOrUnknown(
              data['quantidade_folha']!, _quantidadeFolhaMeta));
    } else if (isInserting) {
      context.missing(_quantidadeFolhaMeta);
    }
    if (data.containsKey('possui_numeracao')) {
      context.handle(
          _possuiNumeracaoMeta,
          possuiNumeracao.isAcceptableOrUnknown(
              data['possui_numeracao']!, _possuiNumeracaoMeta));
    }
    if (data.containsKey('numeracao_inicial')) {
      context.handle(
          _numeracaoInicialMeta,
          numeracaoInicial.isAcceptableOrUnknown(
              data['numeracao_inicial']!, _numeracaoInicialMeta));
    } else if (isInserting) {
      context.missing(_numeracaoInicialMeta);
    }
    if (data.containsKey('numeracao_final')) {
      context.handle(
          _numeracaoFinalMeta,
          numeracaoFinal.isAcceptableOrUnknown(
              data['numeracao_final']!, _numeracaoFinalMeta));
    } else if (isInserting) {
      context.missing(_numeracaoFinalMeta);
    }
    if (data.containsKey('observacao')) {
      context.handle(
          _observacaoMeta,
          observacao.isAcceptableOrUnknown(
              data['observacao']!, _observacaoMeta));
    } else if (isInserting) {
      context.missing(_observacaoMeta);
    }
    if (data.containsKey('valor_custo')) {
      context.handle(
          _valorCustoMeta,
          valorCusto.isAcceptableOrUnknown(
              data['valor_custo']!, _valorCustoMeta));
    }
    if (data.containsKey('valor_total')) {
      context.handle(
          _valorTotalMeta,
          valorTotal.isAcceptableOrUnknown(
              data['valor_total']!, _valorTotalMeta));
    }
    if (data.containsKey('tamanho_imagem')) {
      context.handle(
          _tamanhoImagemMeta,
          tamanhoImagem.isAcceptableOrUnknown(
              data['tamanho_imagem']!, _tamanhoImagemMeta));
    } else if (isInserting) {
      context.missing(_tamanhoImagemMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  OrdemServicoTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OrdemServicoTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      clienteId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}cliente_id'])!,
      formatoId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}formato_id']),
      papelId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}papel_id']),
      material: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}material'])!,
      corFrente: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}cor_frente'])!,
      corVerso: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}cor_verso'])!,
      quantidadeFolha: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}quantidade_folha'])!,
      possuiNumeracao: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}possui_numeracao'])!,
      numeracaoInicial: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}numeracao_inicial'])!,
      numeracaoFinal: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}numeracao_final'])!,
      observacao: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}observacao'])!,
      valorCusto: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}valor_custo'])!,
      valorTotal: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}valor_total'])!,
      tamanhoImagem: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}tamanho_imagem'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $OrdemServicoTableTable createAlias(String alias) {
    return $OrdemServicoTableTable(attachedDatabase, alias);
  }
}

class OrdemServicoTableData extends DataClass
    implements Insertable<OrdemServicoTableData> {
  final int id;
  final String clienteId;
  final String? formatoId;
  final String? papelId;
  final String material;
  final String corFrente;
  final String corVerso;
  final int quantidadeFolha;
  final bool possuiNumeracao;
  final int numeracaoInicial;
  final int numeracaoFinal;
  final String observacao;
  final double valorCusto;
  final double valorTotal;
  final String tamanhoImagem;
  final DateTime createdAt;
  const OrdemServicoTableData(
      {required this.id,
      required this.clienteId,
      this.formatoId,
      this.papelId,
      required this.material,
      required this.corFrente,
      required this.corVerso,
      required this.quantidadeFolha,
      required this.possuiNumeracao,
      required this.numeracaoInicial,
      required this.numeracaoFinal,
      required this.observacao,
      required this.valorCusto,
      required this.valorTotal,
      required this.tamanhoImagem,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['cliente_id'] = Variable<String>(clienteId);
    if (!nullToAbsent || formatoId != null) {
      map['formato_id'] = Variable<String>(formatoId);
    }
    if (!nullToAbsent || papelId != null) {
      map['papel_id'] = Variable<String>(papelId);
    }
    map['material'] = Variable<String>(material);
    map['cor_frente'] = Variable<String>(corFrente);
    map['cor_verso'] = Variable<String>(corVerso);
    map['quantidade_folha'] = Variable<int>(quantidadeFolha);
    map['possui_numeracao'] = Variable<bool>(possuiNumeracao);
    map['numeracao_inicial'] = Variable<int>(numeracaoInicial);
    map['numeracao_final'] = Variable<int>(numeracaoFinal);
    map['observacao'] = Variable<String>(observacao);
    map['valor_custo'] = Variable<double>(valorCusto);
    map['valor_total'] = Variable<double>(valorTotal);
    map['tamanho_imagem'] = Variable<String>(tamanhoImagem);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  OrdemServicoTableCompanion toCompanion(bool nullToAbsent) {
    return OrdemServicoTableCompanion(
      id: Value(id),
      clienteId: Value(clienteId),
      formatoId: formatoId == null && nullToAbsent
          ? const Value.absent()
          : Value(formatoId),
      papelId: papelId == null && nullToAbsent
          ? const Value.absent()
          : Value(papelId),
      material: Value(material),
      corFrente: Value(corFrente),
      corVerso: Value(corVerso),
      quantidadeFolha: Value(quantidadeFolha),
      possuiNumeracao: Value(possuiNumeracao),
      numeracaoInicial: Value(numeracaoInicial),
      numeracaoFinal: Value(numeracaoFinal),
      observacao: Value(observacao),
      valorCusto: Value(valorCusto),
      valorTotal: Value(valorTotal),
      tamanhoImagem: Value(tamanhoImagem),
      createdAt: Value(createdAt),
    );
  }

  factory OrdemServicoTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OrdemServicoTableData(
      id: serializer.fromJson<int>(json['id']),
      clienteId: serializer.fromJson<String>(json['clienteId']),
      formatoId: serializer.fromJson<String?>(json['formatoId']),
      papelId: serializer.fromJson<String?>(json['papelId']),
      material: serializer.fromJson<String>(json['material']),
      corFrente: serializer.fromJson<String>(json['corFrente']),
      corVerso: serializer.fromJson<String>(json['corVerso']),
      quantidadeFolha: serializer.fromJson<int>(json['quantidadeFolha']),
      possuiNumeracao: serializer.fromJson<bool>(json['possuiNumeracao']),
      numeracaoInicial: serializer.fromJson<int>(json['numeracaoInicial']),
      numeracaoFinal: serializer.fromJson<int>(json['numeracaoFinal']),
      observacao: serializer.fromJson<String>(json['observacao']),
      valorCusto: serializer.fromJson<double>(json['valorCusto']),
      valorTotal: serializer.fromJson<double>(json['valorTotal']),
      tamanhoImagem: serializer.fromJson<String>(json['tamanhoImagem']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'clienteId': serializer.toJson<String>(clienteId),
      'formatoId': serializer.toJson<String?>(formatoId),
      'papelId': serializer.toJson<String?>(papelId),
      'material': serializer.toJson<String>(material),
      'corFrente': serializer.toJson<String>(corFrente),
      'corVerso': serializer.toJson<String>(corVerso),
      'quantidadeFolha': serializer.toJson<int>(quantidadeFolha),
      'possuiNumeracao': serializer.toJson<bool>(possuiNumeracao),
      'numeracaoInicial': serializer.toJson<int>(numeracaoInicial),
      'numeracaoFinal': serializer.toJson<int>(numeracaoFinal),
      'observacao': serializer.toJson<String>(observacao),
      'valorCusto': serializer.toJson<double>(valorCusto),
      'valorTotal': serializer.toJson<double>(valorTotal),
      'tamanhoImagem': serializer.toJson<String>(tamanhoImagem),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  OrdemServicoTableData copyWith(
          {int? id,
          String? clienteId,
          Value<String?> formatoId = const Value.absent(),
          Value<String?> papelId = const Value.absent(),
          String? material,
          String? corFrente,
          String? corVerso,
          int? quantidadeFolha,
          bool? possuiNumeracao,
          int? numeracaoInicial,
          int? numeracaoFinal,
          String? observacao,
          double? valorCusto,
          double? valorTotal,
          String? tamanhoImagem,
          DateTime? createdAt}) =>
      OrdemServicoTableData(
        id: id ?? this.id,
        clienteId: clienteId ?? this.clienteId,
        formatoId: formatoId.present ? formatoId.value : this.formatoId,
        papelId: papelId.present ? papelId.value : this.papelId,
        material: material ?? this.material,
        corFrente: corFrente ?? this.corFrente,
        corVerso: corVerso ?? this.corVerso,
        quantidadeFolha: quantidadeFolha ?? this.quantidadeFolha,
        possuiNumeracao: possuiNumeracao ?? this.possuiNumeracao,
        numeracaoInicial: numeracaoInicial ?? this.numeracaoInicial,
        numeracaoFinal: numeracaoFinal ?? this.numeracaoFinal,
        observacao: observacao ?? this.observacao,
        valorCusto: valorCusto ?? this.valorCusto,
        valorTotal: valorTotal ?? this.valorTotal,
        tamanhoImagem: tamanhoImagem ?? this.tamanhoImagem,
        createdAt: createdAt ?? this.createdAt,
      );
  OrdemServicoTableData copyWithCompanion(OrdemServicoTableCompanion data) {
    return OrdemServicoTableData(
      id: data.id.present ? data.id.value : this.id,
      clienteId: data.clienteId.present ? data.clienteId.value : this.clienteId,
      formatoId: data.formatoId.present ? data.formatoId.value : this.formatoId,
      papelId: data.papelId.present ? data.papelId.value : this.papelId,
      material: data.material.present ? data.material.value : this.material,
      corFrente: data.corFrente.present ? data.corFrente.value : this.corFrente,
      corVerso: data.corVerso.present ? data.corVerso.value : this.corVerso,
      quantidadeFolha: data.quantidadeFolha.present
          ? data.quantidadeFolha.value
          : this.quantidadeFolha,
      possuiNumeracao: data.possuiNumeracao.present
          ? data.possuiNumeracao.value
          : this.possuiNumeracao,
      numeracaoInicial: data.numeracaoInicial.present
          ? data.numeracaoInicial.value
          : this.numeracaoInicial,
      numeracaoFinal: data.numeracaoFinal.present
          ? data.numeracaoFinal.value
          : this.numeracaoFinal,
      observacao:
          data.observacao.present ? data.observacao.value : this.observacao,
      valorCusto:
          data.valorCusto.present ? data.valorCusto.value : this.valorCusto,
      valorTotal:
          data.valorTotal.present ? data.valorTotal.value : this.valorTotal,
      tamanhoImagem: data.tamanhoImagem.present
          ? data.tamanhoImagem.value
          : this.tamanhoImagem,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OrdemServicoTableData(')
          ..write('id: $id, ')
          ..write('clienteId: $clienteId, ')
          ..write('formatoId: $formatoId, ')
          ..write('papelId: $papelId, ')
          ..write('material: $material, ')
          ..write('corFrente: $corFrente, ')
          ..write('corVerso: $corVerso, ')
          ..write('quantidadeFolha: $quantidadeFolha, ')
          ..write('possuiNumeracao: $possuiNumeracao, ')
          ..write('numeracaoInicial: $numeracaoInicial, ')
          ..write('numeracaoFinal: $numeracaoFinal, ')
          ..write('observacao: $observacao, ')
          ..write('valorCusto: $valorCusto, ')
          ..write('valorTotal: $valorTotal, ')
          ..write('tamanhoImagem: $tamanhoImagem, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      clienteId,
      formatoId,
      papelId,
      material,
      corFrente,
      corVerso,
      quantidadeFolha,
      possuiNumeracao,
      numeracaoInicial,
      numeracaoFinal,
      observacao,
      valorCusto,
      valorTotal,
      tamanhoImagem,
      createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OrdemServicoTableData &&
          other.id == this.id &&
          other.clienteId == this.clienteId &&
          other.formatoId == this.formatoId &&
          other.papelId == this.papelId &&
          other.material == this.material &&
          other.corFrente == this.corFrente &&
          other.corVerso == this.corVerso &&
          other.quantidadeFolha == this.quantidadeFolha &&
          other.possuiNumeracao == this.possuiNumeracao &&
          other.numeracaoInicial == this.numeracaoInicial &&
          other.numeracaoFinal == this.numeracaoFinal &&
          other.observacao == this.observacao &&
          other.valorCusto == this.valorCusto &&
          other.valorTotal == this.valorTotal &&
          other.tamanhoImagem == this.tamanhoImagem &&
          other.createdAt == this.createdAt);
}

class OrdemServicoTableCompanion
    extends UpdateCompanion<OrdemServicoTableData> {
  final Value<int> id;
  final Value<String> clienteId;
  final Value<String?> formatoId;
  final Value<String?> papelId;
  final Value<String> material;
  final Value<String> corFrente;
  final Value<String> corVerso;
  final Value<int> quantidadeFolha;
  final Value<bool> possuiNumeracao;
  final Value<int> numeracaoInicial;
  final Value<int> numeracaoFinal;
  final Value<String> observacao;
  final Value<double> valorCusto;
  final Value<double> valorTotal;
  final Value<String> tamanhoImagem;
  final Value<DateTime> createdAt;
  const OrdemServicoTableCompanion({
    this.id = const Value.absent(),
    this.clienteId = const Value.absent(),
    this.formatoId = const Value.absent(),
    this.papelId = const Value.absent(),
    this.material = const Value.absent(),
    this.corFrente = const Value.absent(),
    this.corVerso = const Value.absent(),
    this.quantidadeFolha = const Value.absent(),
    this.possuiNumeracao = const Value.absent(),
    this.numeracaoInicial = const Value.absent(),
    this.numeracaoFinal = const Value.absent(),
    this.observacao = const Value.absent(),
    this.valorCusto = const Value.absent(),
    this.valorTotal = const Value.absent(),
    this.tamanhoImagem = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  OrdemServicoTableCompanion.insert({
    this.id = const Value.absent(),
    required String clienteId,
    this.formatoId = const Value.absent(),
    this.papelId = const Value.absent(),
    required String material,
    required String corFrente,
    required String corVerso,
    required int quantidadeFolha,
    this.possuiNumeracao = const Value.absent(),
    required int numeracaoInicial,
    required int numeracaoFinal,
    required String observacao,
    this.valorCusto = const Value.absent(),
    this.valorTotal = const Value.absent(),
    required String tamanhoImagem,
    this.createdAt = const Value.absent(),
  })  : clienteId = Value(clienteId),
        material = Value(material),
        corFrente = Value(corFrente),
        corVerso = Value(corVerso),
        quantidadeFolha = Value(quantidadeFolha),
        numeracaoInicial = Value(numeracaoInicial),
        numeracaoFinal = Value(numeracaoFinal),
        observacao = Value(observacao),
        tamanhoImagem = Value(tamanhoImagem);
  static Insertable<OrdemServicoTableData> custom({
    Expression<int>? id,
    Expression<String>? clienteId,
    Expression<String>? formatoId,
    Expression<String>? papelId,
    Expression<String>? material,
    Expression<String>? corFrente,
    Expression<String>? corVerso,
    Expression<int>? quantidadeFolha,
    Expression<bool>? possuiNumeracao,
    Expression<int>? numeracaoInicial,
    Expression<int>? numeracaoFinal,
    Expression<String>? observacao,
    Expression<double>? valorCusto,
    Expression<double>? valorTotal,
    Expression<String>? tamanhoImagem,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (clienteId != null) 'cliente_id': clienteId,
      if (formatoId != null) 'formato_id': formatoId,
      if (papelId != null) 'papel_id': papelId,
      if (material != null) 'material': material,
      if (corFrente != null) 'cor_frente': corFrente,
      if (corVerso != null) 'cor_verso': corVerso,
      if (quantidadeFolha != null) 'quantidade_folha': quantidadeFolha,
      if (possuiNumeracao != null) 'possui_numeracao': possuiNumeracao,
      if (numeracaoInicial != null) 'numeracao_inicial': numeracaoInicial,
      if (numeracaoFinal != null) 'numeracao_final': numeracaoFinal,
      if (observacao != null) 'observacao': observacao,
      if (valorCusto != null) 'valor_custo': valorCusto,
      if (valorTotal != null) 'valor_total': valorTotal,
      if (tamanhoImagem != null) 'tamanho_imagem': tamanhoImagem,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  OrdemServicoTableCompanion copyWith(
      {Value<int>? id,
      Value<String>? clienteId,
      Value<String?>? formatoId,
      Value<String?>? papelId,
      Value<String>? material,
      Value<String>? corFrente,
      Value<String>? corVerso,
      Value<int>? quantidadeFolha,
      Value<bool>? possuiNumeracao,
      Value<int>? numeracaoInicial,
      Value<int>? numeracaoFinal,
      Value<String>? observacao,
      Value<double>? valorCusto,
      Value<double>? valorTotal,
      Value<String>? tamanhoImagem,
      Value<DateTime>? createdAt}) {
    return OrdemServicoTableCompanion(
      id: id ?? this.id,
      clienteId: clienteId ?? this.clienteId,
      formatoId: formatoId ?? this.formatoId,
      papelId: papelId ?? this.papelId,
      material: material ?? this.material,
      corFrente: corFrente ?? this.corFrente,
      corVerso: corVerso ?? this.corVerso,
      quantidadeFolha: quantidadeFolha ?? this.quantidadeFolha,
      possuiNumeracao: possuiNumeracao ?? this.possuiNumeracao,
      numeracaoInicial: numeracaoInicial ?? this.numeracaoInicial,
      numeracaoFinal: numeracaoFinal ?? this.numeracaoFinal,
      observacao: observacao ?? this.observacao,
      valorCusto: valorCusto ?? this.valorCusto,
      valorTotal: valorTotal ?? this.valorTotal,
      tamanhoImagem: tamanhoImagem ?? this.tamanhoImagem,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (clienteId.present) {
      map['cliente_id'] = Variable<String>(clienteId.value);
    }
    if (formatoId.present) {
      map['formato_id'] = Variable<String>(formatoId.value);
    }
    if (papelId.present) {
      map['papel_id'] = Variable<String>(papelId.value);
    }
    if (material.present) {
      map['material'] = Variable<String>(material.value);
    }
    if (corFrente.present) {
      map['cor_frente'] = Variable<String>(corFrente.value);
    }
    if (corVerso.present) {
      map['cor_verso'] = Variable<String>(corVerso.value);
    }
    if (quantidadeFolha.present) {
      map['quantidade_folha'] = Variable<int>(quantidadeFolha.value);
    }
    if (possuiNumeracao.present) {
      map['possui_numeracao'] = Variable<bool>(possuiNumeracao.value);
    }
    if (numeracaoInicial.present) {
      map['numeracao_inicial'] = Variable<int>(numeracaoInicial.value);
    }
    if (numeracaoFinal.present) {
      map['numeracao_final'] = Variable<int>(numeracaoFinal.value);
    }
    if (observacao.present) {
      map['observacao'] = Variable<String>(observacao.value);
    }
    if (valorCusto.present) {
      map['valor_custo'] = Variable<double>(valorCusto.value);
    }
    if (valorTotal.present) {
      map['valor_total'] = Variable<double>(valorTotal.value);
    }
    if (tamanhoImagem.present) {
      map['tamanho_imagem'] = Variable<String>(tamanhoImagem.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OrdemServicoTableCompanion(')
          ..write('id: $id, ')
          ..write('clienteId: $clienteId, ')
          ..write('formatoId: $formatoId, ')
          ..write('papelId: $papelId, ')
          ..write('material: $material, ')
          ..write('corFrente: $corFrente, ')
          ..write('corVerso: $corVerso, ')
          ..write('quantidadeFolha: $quantidadeFolha, ')
          ..write('possuiNumeracao: $possuiNumeracao, ')
          ..write('numeracaoInicial: $numeracaoInicial, ')
          ..write('numeracaoFinal: $numeracaoFinal, ')
          ..write('observacao: $observacao, ')
          ..write('valorCusto: $valorCusto, ')
          ..write('valorTotal: $valorTotal, ')
          ..write('tamanhoImagem: $tamanhoImagem, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $FornecedorOrdemServicoTableTable extends FornecedorOrdemServicoTable
    with
        TableInfo<$FornecedorOrdemServicoTableTable,
            FornecedorOrdemServicoTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FornecedorOrdemServicoTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      clientDefault: () => Uuid().v4());
  static const VerificationMeta _ordemServicoIdMeta =
      const VerificationMeta('ordemServicoId');
  @override
  late final GeneratedColumn<int> ordemServicoId = GeneratedColumn<int>(
      'ordem_servico_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES ordem_servico_table (id)'));
  static const VerificationMeta _fornecedorIdMeta =
      const VerificationMeta('fornecedorId');
  @override
  late final GeneratedColumn<String> fornecedorId = GeneratedColumn<String>(
      'fornecedor_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES fornecedor_table (id)'));
  static const VerificationMeta _custoMeta = const VerificationMeta('custo');
  @override
  late final GeneratedColumn<double> custo = GeneratedColumn<double>(
      'custo', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0.0));
  @override
  List<GeneratedColumn> get $columns =>
      [id, ordemServicoId, fornecedorId, custo];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'fornecedor_ordem_servico_table';
  @override
  VerificationContext validateIntegrity(
      Insertable<FornecedorOrdemServicoTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('ordem_servico_id')) {
      context.handle(
          _ordemServicoIdMeta,
          ordemServicoId.isAcceptableOrUnknown(
              data['ordem_servico_id']!, _ordemServicoIdMeta));
    } else if (isInserting) {
      context.missing(_ordemServicoIdMeta);
    }
    if (data.containsKey('fornecedor_id')) {
      context.handle(
          _fornecedorIdMeta,
          fornecedorId.isAcceptableOrUnknown(
              data['fornecedor_id']!, _fornecedorIdMeta));
    } else if (isInserting) {
      context.missing(_fornecedorIdMeta);
    }
    if (data.containsKey('custo')) {
      context.handle(
          _custoMeta, custo.isAcceptableOrUnknown(data['custo']!, _custoMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FornecedorOrdemServicoTableData map(Map<String, dynamic> data,
      {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FornecedorOrdemServicoTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      ordemServicoId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}ordem_servico_id'])!,
      fornecedorId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}fornecedor_id'])!,
      custo: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}custo'])!,
    );
  }

  @override
  $FornecedorOrdemServicoTableTable createAlias(String alias) {
    return $FornecedorOrdemServicoTableTable(attachedDatabase, alias);
  }
}

class FornecedorOrdemServicoTableData extends DataClass
    implements Insertable<FornecedorOrdemServicoTableData> {
  final String id;
  final int ordemServicoId;
  final String fornecedorId;
  final double custo;
  const FornecedorOrdemServicoTableData(
      {required this.id,
      required this.ordemServicoId,
      required this.fornecedorId,
      required this.custo});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['ordem_servico_id'] = Variable<int>(ordemServicoId);
    map['fornecedor_id'] = Variable<String>(fornecedorId);
    map['custo'] = Variable<double>(custo);
    return map;
  }

  FornecedorOrdemServicoTableCompanion toCompanion(bool nullToAbsent) {
    return FornecedorOrdemServicoTableCompanion(
      id: Value(id),
      ordemServicoId: Value(ordemServicoId),
      fornecedorId: Value(fornecedorId),
      custo: Value(custo),
    );
  }

  factory FornecedorOrdemServicoTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FornecedorOrdemServicoTableData(
      id: serializer.fromJson<String>(json['id']),
      ordemServicoId: serializer.fromJson<int>(json['ordemServicoId']),
      fornecedorId: serializer.fromJson<String>(json['fornecedorId']),
      custo: serializer.fromJson<double>(json['custo']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'ordemServicoId': serializer.toJson<int>(ordemServicoId),
      'fornecedorId': serializer.toJson<String>(fornecedorId),
      'custo': serializer.toJson<double>(custo),
    };
  }

  FornecedorOrdemServicoTableData copyWith(
          {String? id,
          int? ordemServicoId,
          String? fornecedorId,
          double? custo}) =>
      FornecedorOrdemServicoTableData(
        id: id ?? this.id,
        ordemServicoId: ordemServicoId ?? this.ordemServicoId,
        fornecedorId: fornecedorId ?? this.fornecedorId,
        custo: custo ?? this.custo,
      );
  FornecedorOrdemServicoTableData copyWithCompanion(
      FornecedorOrdemServicoTableCompanion data) {
    return FornecedorOrdemServicoTableData(
      id: data.id.present ? data.id.value : this.id,
      ordemServicoId: data.ordemServicoId.present
          ? data.ordemServicoId.value
          : this.ordemServicoId,
      fornecedorId: data.fornecedorId.present
          ? data.fornecedorId.value
          : this.fornecedorId,
      custo: data.custo.present ? data.custo.value : this.custo,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FornecedorOrdemServicoTableData(')
          ..write('id: $id, ')
          ..write('ordemServicoId: $ordemServicoId, ')
          ..write('fornecedorId: $fornecedorId, ')
          ..write('custo: $custo')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, ordemServicoId, fornecedorId, custo);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FornecedorOrdemServicoTableData &&
          other.id == this.id &&
          other.ordemServicoId == this.ordemServicoId &&
          other.fornecedorId == this.fornecedorId &&
          other.custo == this.custo);
}

class FornecedorOrdemServicoTableCompanion
    extends UpdateCompanion<FornecedorOrdemServicoTableData> {
  final Value<String> id;
  final Value<int> ordemServicoId;
  final Value<String> fornecedorId;
  final Value<double> custo;
  final Value<int> rowid;
  const FornecedorOrdemServicoTableCompanion({
    this.id = const Value.absent(),
    this.ordemServicoId = const Value.absent(),
    this.fornecedorId = const Value.absent(),
    this.custo = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FornecedorOrdemServicoTableCompanion.insert({
    this.id = const Value.absent(),
    required int ordemServicoId,
    required String fornecedorId,
    this.custo = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : ordemServicoId = Value(ordemServicoId),
        fornecedorId = Value(fornecedorId);
  static Insertable<FornecedorOrdemServicoTableData> custom({
    Expression<String>? id,
    Expression<int>? ordemServicoId,
    Expression<String>? fornecedorId,
    Expression<double>? custo,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (ordemServicoId != null) 'ordem_servico_id': ordemServicoId,
      if (fornecedorId != null) 'fornecedor_id': fornecedorId,
      if (custo != null) 'custo': custo,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FornecedorOrdemServicoTableCompanion copyWith(
      {Value<String>? id,
      Value<int>? ordemServicoId,
      Value<String>? fornecedorId,
      Value<double>? custo,
      Value<int>? rowid}) {
    return FornecedorOrdemServicoTableCompanion(
      id: id ?? this.id,
      ordemServicoId: ordemServicoId ?? this.ordemServicoId,
      fornecedorId: fornecedorId ?? this.fornecedorId,
      custo: custo ?? this.custo,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (ordemServicoId.present) {
      map['ordem_servico_id'] = Variable<int>(ordemServicoId.value);
    }
    if (fornecedorId.present) {
      map['fornecedor_id'] = Variable<String>(fornecedorId.value);
    }
    if (custo.present) {
      map['custo'] = Variable<double>(custo.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FornecedorOrdemServicoTableCompanion(')
          ..write('id: $id, ')
          ..write('ordemServicoId: $ordemServicoId, ')
          ..write('fornecedorId: $fornecedorId, ')
          ..write('custo: $custo, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ViaCoresOrdemServicoTableTable extends ViaCoresOrdemServicoTable
    with
        TableInfo<$ViaCoresOrdemServicoTableTable,
            ViaCoresOrdemServicoTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ViaCoresOrdemServicoTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      clientDefault: () => Uuid().v4());
  static const VerificationMeta _ordemServicoIdMeta =
      const VerificationMeta('ordemServicoId');
  @override
  late final GeneratedColumn<int> ordemServicoId = GeneratedColumn<int>(
      'ordem_servico_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES ordem_servico_table (id)'));
  static const VerificationMeta _viaCoresIdMeta =
      const VerificationMeta('viaCoresId');
  @override
  late final GeneratedColumn<String> viaCoresId = GeneratedColumn<String>(
      'via_cores_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES via_cores_table (id)'));
  static const VerificationMeta _ordemMeta = const VerificationMeta('ordem');
  @override
  late final GeneratedColumn<int> ordem = GeneratedColumn<int>(
      'ordem', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  @override
  List<GeneratedColumn> get $columns => [id, ordemServicoId, viaCoresId, ordem];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'via_cores_ordem_servico_table';
  @override
  VerificationContext validateIntegrity(
      Insertable<ViaCoresOrdemServicoTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('ordem_servico_id')) {
      context.handle(
          _ordemServicoIdMeta,
          ordemServicoId.isAcceptableOrUnknown(
              data['ordem_servico_id']!, _ordemServicoIdMeta));
    } else if (isInserting) {
      context.missing(_ordemServicoIdMeta);
    }
    if (data.containsKey('via_cores_id')) {
      context.handle(
          _viaCoresIdMeta,
          viaCoresId.isAcceptableOrUnknown(
              data['via_cores_id']!, _viaCoresIdMeta));
    } else if (isInserting) {
      context.missing(_viaCoresIdMeta);
    }
    if (data.containsKey('ordem')) {
      context.handle(
          _ordemMeta, ordem.isAcceptableOrUnknown(data['ordem']!, _ordemMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ViaCoresOrdemServicoTableData map(Map<String, dynamic> data,
      {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ViaCoresOrdemServicoTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      ordemServicoId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}ordem_servico_id'])!,
      viaCoresId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}via_cores_id'])!,
      ordem: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}ordem'])!,
    );
  }

  @override
  $ViaCoresOrdemServicoTableTable createAlias(String alias) {
    return $ViaCoresOrdemServicoTableTable(attachedDatabase, alias);
  }
}

class ViaCoresOrdemServicoTableData extends DataClass
    implements Insertable<ViaCoresOrdemServicoTableData> {
  final String id;
  final int ordemServicoId;
  final String viaCoresId;
  final int ordem;
  const ViaCoresOrdemServicoTableData(
      {required this.id,
      required this.ordemServicoId,
      required this.viaCoresId,
      required this.ordem});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['ordem_servico_id'] = Variable<int>(ordemServicoId);
    map['via_cores_id'] = Variable<String>(viaCoresId);
    map['ordem'] = Variable<int>(ordem);
    return map;
  }

  ViaCoresOrdemServicoTableCompanion toCompanion(bool nullToAbsent) {
    return ViaCoresOrdemServicoTableCompanion(
      id: Value(id),
      ordemServicoId: Value(ordemServicoId),
      viaCoresId: Value(viaCoresId),
      ordem: Value(ordem),
    );
  }

  factory ViaCoresOrdemServicoTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ViaCoresOrdemServicoTableData(
      id: serializer.fromJson<String>(json['id']),
      ordemServicoId: serializer.fromJson<int>(json['ordemServicoId']),
      viaCoresId: serializer.fromJson<String>(json['viaCoresId']),
      ordem: serializer.fromJson<int>(json['ordem']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'ordemServicoId': serializer.toJson<int>(ordemServicoId),
      'viaCoresId': serializer.toJson<String>(viaCoresId),
      'ordem': serializer.toJson<int>(ordem),
    };
  }

  ViaCoresOrdemServicoTableData copyWith(
          {String? id, int? ordemServicoId, String? viaCoresId, int? ordem}) =>
      ViaCoresOrdemServicoTableData(
        id: id ?? this.id,
        ordemServicoId: ordemServicoId ?? this.ordemServicoId,
        viaCoresId: viaCoresId ?? this.viaCoresId,
        ordem: ordem ?? this.ordem,
      );
  ViaCoresOrdemServicoTableData copyWithCompanion(
      ViaCoresOrdemServicoTableCompanion data) {
    return ViaCoresOrdemServicoTableData(
      id: data.id.present ? data.id.value : this.id,
      ordemServicoId: data.ordemServicoId.present
          ? data.ordemServicoId.value
          : this.ordemServicoId,
      viaCoresId:
          data.viaCoresId.present ? data.viaCoresId.value : this.viaCoresId,
      ordem: data.ordem.present ? data.ordem.value : this.ordem,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ViaCoresOrdemServicoTableData(')
          ..write('id: $id, ')
          ..write('ordemServicoId: $ordemServicoId, ')
          ..write('viaCoresId: $viaCoresId, ')
          ..write('ordem: $ordem')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, ordemServicoId, viaCoresId, ordem);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ViaCoresOrdemServicoTableData &&
          other.id == this.id &&
          other.ordemServicoId == this.ordemServicoId &&
          other.viaCoresId == this.viaCoresId &&
          other.ordem == this.ordem);
}

class ViaCoresOrdemServicoTableCompanion
    extends UpdateCompanion<ViaCoresOrdemServicoTableData> {
  final Value<String> id;
  final Value<int> ordemServicoId;
  final Value<String> viaCoresId;
  final Value<int> ordem;
  final Value<int> rowid;
  const ViaCoresOrdemServicoTableCompanion({
    this.id = const Value.absent(),
    this.ordemServicoId = const Value.absent(),
    this.viaCoresId = const Value.absent(),
    this.ordem = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ViaCoresOrdemServicoTableCompanion.insert({
    this.id = const Value.absent(),
    required int ordemServicoId,
    required String viaCoresId,
    this.ordem = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : ordemServicoId = Value(ordemServicoId),
        viaCoresId = Value(viaCoresId);
  static Insertable<ViaCoresOrdemServicoTableData> custom({
    Expression<String>? id,
    Expression<int>? ordemServicoId,
    Expression<String>? viaCoresId,
    Expression<int>? ordem,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (ordemServicoId != null) 'ordem_servico_id': ordemServicoId,
      if (viaCoresId != null) 'via_cores_id': viaCoresId,
      if (ordem != null) 'ordem': ordem,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ViaCoresOrdemServicoTableCompanion copyWith(
      {Value<String>? id,
      Value<int>? ordemServicoId,
      Value<String>? viaCoresId,
      Value<int>? ordem,
      Value<int>? rowid}) {
    return ViaCoresOrdemServicoTableCompanion(
      id: id ?? this.id,
      ordemServicoId: ordemServicoId ?? this.ordemServicoId,
      viaCoresId: viaCoresId ?? this.viaCoresId,
      ordem: ordem ?? this.ordem,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (ordemServicoId.present) {
      map['ordem_servico_id'] = Variable<int>(ordemServicoId.value);
    }
    if (viaCoresId.present) {
      map['via_cores_id'] = Variable<String>(viaCoresId.value);
    }
    if (ordem.present) {
      map['ordem'] = Variable<int>(ordem.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ViaCoresOrdemServicoTableCompanion(')
          ..write('id: $id, ')
          ..write('ordemServicoId: $ordemServicoId, ')
          ..write('viaCoresId: $viaCoresId, ')
          ..write('ordem: $ordem, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FaturaTableTable extends FaturaTable
    with TableInfo<$FaturaTableTable, FaturaTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FaturaTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _ordemServicoIdMeta =
      const VerificationMeta('ordemServicoId');
  @override
  late final GeneratedColumn<int> ordemServicoId = GeneratedColumn<int>(
      'ordem_servico_id', aliasedName, true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES ordem_servico_table (id)'));
  static const VerificationMeta _descricaoMeta =
      const VerificationMeta('descricao');
  @override
  late final GeneratedColumn<String> descricao = GeneratedColumn<String>(
      'descricao', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _valorTotalMeta =
      const VerificationMeta('valorTotal');
  @override
  late final GeneratedColumn<double> valorTotal = GeneratedColumn<double>(
      'valor_total', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0.0));
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('ABERTA'));
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int> createdAt =
      GeneratedColumn<int>('created_at', aliasedName, false,
              type: DriftSqlType.int, requiredDuringInsert: true)
          .withConverter<DateTime>($FaturaTableTable.$convertercreatedAt);
  @override
  List<GeneratedColumn> get $columns =>
      [id, ordemServicoId, descricao, valorTotal, status, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'fatura_table';
  @override
  VerificationContext validateIntegrity(Insertable<FaturaTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('ordem_servico_id')) {
      context.handle(
          _ordemServicoIdMeta,
          ordemServicoId.isAcceptableOrUnknown(
              data['ordem_servico_id']!, _ordemServicoIdMeta));
    }
    if (data.containsKey('descricao')) {
      context.handle(_descricaoMeta,
          descricao.isAcceptableOrUnknown(data['descricao']!, _descricaoMeta));
    }
    if (data.containsKey('valor_total')) {
      context.handle(
          _valorTotalMeta,
          valorTotal.isAcceptableOrUnknown(
              data['valor_total']!, _valorTotalMeta));
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FaturaTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FaturaTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      ordemServicoId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}ordem_servico_id']),
      descricao: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}descricao']),
      valorTotal: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}valor_total'])!,
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      createdAt: $FaturaTableTable.$convertercreatedAt.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}created_at'])!),
    );
  }

  @override
  $FaturaTableTable createAlias(String alias) {
    return $FaturaTableTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, int> $convertercreatedAt =
      const SqliteEpochMsDateTimeConverter();
}

class FaturaTableData extends DataClass implements Insertable<FaturaTableData> {
  final int id;
  final int? ordemServicoId;
  final String? descricao;
  final double valorTotal;
  final String status;
  final DateTime createdAt;
  const FaturaTableData(
      {required this.id,
      this.ordemServicoId,
      this.descricao,
      required this.valorTotal,
      required this.status,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || ordemServicoId != null) {
      map['ordem_servico_id'] = Variable<int>(ordemServicoId);
    }
    if (!nullToAbsent || descricao != null) {
      map['descricao'] = Variable<String>(descricao);
    }
    map['valor_total'] = Variable<double>(valorTotal);
    map['status'] = Variable<String>(status);
    {
      map['created_at'] =
          Variable<int>($FaturaTableTable.$convertercreatedAt.toSql(createdAt));
    }
    return map;
  }

  FaturaTableCompanion toCompanion(bool nullToAbsent) {
    return FaturaTableCompanion(
      id: Value(id),
      ordemServicoId: ordemServicoId == null && nullToAbsent
          ? const Value.absent()
          : Value(ordemServicoId),
      descricao: descricao == null && nullToAbsent
          ? const Value.absent()
          : Value(descricao),
      valorTotal: Value(valorTotal),
      status: Value(status),
      createdAt: Value(createdAt),
    );
  }

  factory FaturaTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FaturaTableData(
      id: serializer.fromJson<int>(json['id']),
      ordemServicoId: serializer.fromJson<int?>(json['ordemServicoId']),
      descricao: serializer.fromJson<String?>(json['descricao']),
      valorTotal: serializer.fromJson<double>(json['valorTotal']),
      status: serializer.fromJson<String>(json['status']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'ordemServicoId': serializer.toJson<int?>(ordemServicoId),
      'descricao': serializer.toJson<String?>(descricao),
      'valorTotal': serializer.toJson<double>(valorTotal),
      'status': serializer.toJson<String>(status),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  FaturaTableData copyWith(
          {int? id,
          Value<int?> ordemServicoId = const Value.absent(),
          Value<String?> descricao = const Value.absent(),
          double? valorTotal,
          String? status,
          DateTime? createdAt}) =>
      FaturaTableData(
        id: id ?? this.id,
        ordemServicoId:
            ordemServicoId.present ? ordemServicoId.value : this.ordemServicoId,
        descricao: descricao.present ? descricao.value : this.descricao,
        valorTotal: valorTotal ?? this.valorTotal,
        status: status ?? this.status,
        createdAt: createdAt ?? this.createdAt,
      );
  FaturaTableData copyWithCompanion(FaturaTableCompanion data) {
    return FaturaTableData(
      id: data.id.present ? data.id.value : this.id,
      ordemServicoId: data.ordemServicoId.present
          ? data.ordemServicoId.value
          : this.ordemServicoId,
      descricao: data.descricao.present ? data.descricao.value : this.descricao,
      valorTotal:
          data.valorTotal.present ? data.valorTotal.value : this.valorTotal,
      status: data.status.present ? data.status.value : this.status,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FaturaTableData(')
          ..write('id: $id, ')
          ..write('ordemServicoId: $ordemServicoId, ')
          ..write('descricao: $descricao, ')
          ..write('valorTotal: $valorTotal, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, ordemServicoId, descricao, valorTotal, status, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FaturaTableData &&
          other.id == this.id &&
          other.ordemServicoId == this.ordemServicoId &&
          other.descricao == this.descricao &&
          other.valorTotal == this.valorTotal &&
          other.status == this.status &&
          other.createdAt == this.createdAt);
}

class FaturaTableCompanion extends UpdateCompanion<FaturaTableData> {
  final Value<int> id;
  final Value<int?> ordemServicoId;
  final Value<String?> descricao;
  final Value<double> valorTotal;
  final Value<String> status;
  final Value<DateTime> createdAt;
  const FaturaTableCompanion({
    this.id = const Value.absent(),
    this.ordemServicoId = const Value.absent(),
    this.descricao = const Value.absent(),
    this.valorTotal = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  FaturaTableCompanion.insert({
    this.id = const Value.absent(),
    this.ordemServicoId = const Value.absent(),
    this.descricao = const Value.absent(),
    this.valorTotal = const Value.absent(),
    this.status = const Value.absent(),
    required DateTime createdAt,
  }) : createdAt = Value(createdAt);
  static Insertable<FaturaTableData> custom({
    Expression<int>? id,
    Expression<int>? ordemServicoId,
    Expression<String>? descricao,
    Expression<double>? valorTotal,
    Expression<String>? status,
    Expression<int>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (ordemServicoId != null) 'ordem_servico_id': ordemServicoId,
      if (descricao != null) 'descricao': descricao,
      if (valorTotal != null) 'valor_total': valorTotal,
      if (status != null) 'status': status,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  FaturaTableCompanion copyWith(
      {Value<int>? id,
      Value<int?>? ordemServicoId,
      Value<String?>? descricao,
      Value<double>? valorTotal,
      Value<String>? status,
      Value<DateTime>? createdAt}) {
    return FaturaTableCompanion(
      id: id ?? this.id,
      ordemServicoId: ordemServicoId ?? this.ordemServicoId,
      descricao: descricao ?? this.descricao,
      valorTotal: valorTotal ?? this.valorTotal,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (ordemServicoId.present) {
      map['ordem_servico_id'] = Variable<int>(ordemServicoId.value);
    }
    if (descricao.present) {
      map['descricao'] = Variable<String>(descricao.value);
    }
    if (valorTotal.present) {
      map['valor_total'] = Variable<double>(valorTotal.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(
          $FaturaTableTable.$convertercreatedAt.toSql(createdAt.value));
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FaturaTableCompanion(')
          ..write('id: $id, ')
          ..write('ordemServicoId: $ordemServicoId, ')
          ..write('descricao: $descricao, ')
          ..write('valorTotal: $valorTotal, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $ParcelaTableTable extends ParcelaTable
    with TableInfo<$ParcelaTableTable, ParcelaTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ParcelaTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _faturaIdMeta =
      const VerificationMeta('faturaId');
  @override
  late final GeneratedColumn<int> faturaId = GeneratedColumn<int>(
      'fatura_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES fatura_table (id)'));
  static const VerificationMeta _numeroMeta = const VerificationMeta('numero');
  @override
  late final GeneratedColumn<int> numero = GeneratedColumn<int>(
      'numero', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(1));
  static const VerificationMeta _valorMeta = const VerificationMeta('valor');
  @override
  late final GeneratedColumn<double> valor = GeneratedColumn<double>(
      'valor', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0.0));
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int> dataEmissao =
      GeneratedColumn<int>('data_emissao', aliasedName, false,
              type: DriftSqlType.int,
              requiredDuringInsert: false,
              defaultValue: Constant(DateTime.now().millisecondsSinceEpoch))
          .withConverter<DateTime>($ParcelaTableTable.$converterdataEmissao);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int> vencimento =
      GeneratedColumn<int>('vencimento', aliasedName, false,
              type: DriftSqlType.int, requiredDuringInsert: true)
          .withConverter<DateTime>($ParcelaTableTable.$convertervencimento);
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('ABERTA'));
  @override
  List<GeneratedColumn> get $columns =>
      [id, faturaId, numero, valor, dataEmissao, vencimento, status];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'parcela_table';
  @override
  VerificationContext validateIntegrity(Insertable<ParcelaTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('fatura_id')) {
      context.handle(_faturaIdMeta,
          faturaId.isAcceptableOrUnknown(data['fatura_id']!, _faturaIdMeta));
    } else if (isInserting) {
      context.missing(_faturaIdMeta);
    }
    if (data.containsKey('numero')) {
      context.handle(_numeroMeta,
          numero.isAcceptableOrUnknown(data['numero']!, _numeroMeta));
    }
    if (data.containsKey('valor')) {
      context.handle(
          _valorMeta, valor.isAcceptableOrUnknown(data['valor']!, _valorMeta));
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ParcelaTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ParcelaTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      faturaId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}fatura_id'])!,
      numero: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}numero'])!,
      valor: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}valor'])!,
      dataEmissao: $ParcelaTableTable.$converterdataEmissao.fromSql(
          attachedDatabase.typeMapping
              .read(DriftSqlType.int, data['${effectivePrefix}data_emissao'])!),
      vencimento: $ParcelaTableTable.$convertervencimento.fromSql(
          attachedDatabase.typeMapping
              .read(DriftSqlType.int, data['${effectivePrefix}vencimento'])!),
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
    );
  }

  @override
  $ParcelaTableTable createAlias(String alias) {
    return $ParcelaTableTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, int> $converterdataEmissao =
      const SqliteEpochMsDateTimeConverter();
  static TypeConverter<DateTime, int> $convertervencimento =
      const SqliteEpochMsDateTimeConverter();
}

class ParcelaTableData extends DataClass
    implements Insertable<ParcelaTableData> {
  final int id;
  final int faturaId;
  final int numero;
  final double valor;
  final DateTime dataEmissao;
  final DateTime vencimento;
  final String status;
  const ParcelaTableData(
      {required this.id,
      required this.faturaId,
      required this.numero,
      required this.valor,
      required this.dataEmissao,
      required this.vencimento,
      required this.status});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['fatura_id'] = Variable<int>(faturaId);
    map['numero'] = Variable<int>(numero);
    map['valor'] = Variable<double>(valor);
    {
      map['data_emissao'] = Variable<int>(
          $ParcelaTableTable.$converterdataEmissao.toSql(dataEmissao));
    }
    {
      map['vencimento'] = Variable<int>(
          $ParcelaTableTable.$convertervencimento.toSql(vencimento));
    }
    map['status'] = Variable<String>(status);
    return map;
  }

  ParcelaTableCompanion toCompanion(bool nullToAbsent) {
    return ParcelaTableCompanion(
      id: Value(id),
      faturaId: Value(faturaId),
      numero: Value(numero),
      valor: Value(valor),
      dataEmissao: Value(dataEmissao),
      vencimento: Value(vencimento),
      status: Value(status),
    );
  }

  factory ParcelaTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ParcelaTableData(
      id: serializer.fromJson<int>(json['id']),
      faturaId: serializer.fromJson<int>(json['faturaId']),
      numero: serializer.fromJson<int>(json['numero']),
      valor: serializer.fromJson<double>(json['valor']),
      dataEmissao: serializer.fromJson<DateTime>(json['dataEmissao']),
      vencimento: serializer.fromJson<DateTime>(json['vencimento']),
      status: serializer.fromJson<String>(json['status']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'faturaId': serializer.toJson<int>(faturaId),
      'numero': serializer.toJson<int>(numero),
      'valor': serializer.toJson<double>(valor),
      'dataEmissao': serializer.toJson<DateTime>(dataEmissao),
      'vencimento': serializer.toJson<DateTime>(vencimento),
      'status': serializer.toJson<String>(status),
    };
  }

  ParcelaTableData copyWith(
          {int? id,
          int? faturaId,
          int? numero,
          double? valor,
          DateTime? dataEmissao,
          DateTime? vencimento,
          String? status}) =>
      ParcelaTableData(
        id: id ?? this.id,
        faturaId: faturaId ?? this.faturaId,
        numero: numero ?? this.numero,
        valor: valor ?? this.valor,
        dataEmissao: dataEmissao ?? this.dataEmissao,
        vencimento: vencimento ?? this.vencimento,
        status: status ?? this.status,
      );
  ParcelaTableData copyWithCompanion(ParcelaTableCompanion data) {
    return ParcelaTableData(
      id: data.id.present ? data.id.value : this.id,
      faturaId: data.faturaId.present ? data.faturaId.value : this.faturaId,
      numero: data.numero.present ? data.numero.value : this.numero,
      valor: data.valor.present ? data.valor.value : this.valor,
      dataEmissao:
          data.dataEmissao.present ? data.dataEmissao.value : this.dataEmissao,
      vencimento:
          data.vencimento.present ? data.vencimento.value : this.vencimento,
      status: data.status.present ? data.status.value : this.status,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ParcelaTableData(')
          ..write('id: $id, ')
          ..write('faturaId: $faturaId, ')
          ..write('numero: $numero, ')
          ..write('valor: $valor, ')
          ..write('dataEmissao: $dataEmissao, ')
          ..write('vencimento: $vencimento, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, faturaId, numero, valor, dataEmissao, vencimento, status);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ParcelaTableData &&
          other.id == this.id &&
          other.faturaId == this.faturaId &&
          other.numero == this.numero &&
          other.valor == this.valor &&
          other.dataEmissao == this.dataEmissao &&
          other.vencimento == this.vencimento &&
          other.status == this.status);
}

class ParcelaTableCompanion extends UpdateCompanion<ParcelaTableData> {
  final Value<int> id;
  final Value<int> faturaId;
  final Value<int> numero;
  final Value<double> valor;
  final Value<DateTime> dataEmissao;
  final Value<DateTime> vencimento;
  final Value<String> status;
  const ParcelaTableCompanion({
    this.id = const Value.absent(),
    this.faturaId = const Value.absent(),
    this.numero = const Value.absent(),
    this.valor = const Value.absent(),
    this.dataEmissao = const Value.absent(),
    this.vencimento = const Value.absent(),
    this.status = const Value.absent(),
  });
  ParcelaTableCompanion.insert({
    this.id = const Value.absent(),
    required int faturaId,
    this.numero = const Value.absent(),
    this.valor = const Value.absent(),
    this.dataEmissao = const Value.absent(),
    required DateTime vencimento,
    this.status = const Value.absent(),
  })  : faturaId = Value(faturaId),
        vencimento = Value(vencimento);
  static Insertable<ParcelaTableData> custom({
    Expression<int>? id,
    Expression<int>? faturaId,
    Expression<int>? numero,
    Expression<double>? valor,
    Expression<int>? dataEmissao,
    Expression<int>? vencimento,
    Expression<String>? status,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (faturaId != null) 'fatura_id': faturaId,
      if (numero != null) 'numero': numero,
      if (valor != null) 'valor': valor,
      if (dataEmissao != null) 'data_emissao': dataEmissao,
      if (vencimento != null) 'vencimento': vencimento,
      if (status != null) 'status': status,
    });
  }

  ParcelaTableCompanion copyWith(
      {Value<int>? id,
      Value<int>? faturaId,
      Value<int>? numero,
      Value<double>? valor,
      Value<DateTime>? dataEmissao,
      Value<DateTime>? vencimento,
      Value<String>? status}) {
    return ParcelaTableCompanion(
      id: id ?? this.id,
      faturaId: faturaId ?? this.faturaId,
      numero: numero ?? this.numero,
      valor: valor ?? this.valor,
      dataEmissao: dataEmissao ?? this.dataEmissao,
      vencimento: vencimento ?? this.vencimento,
      status: status ?? this.status,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (faturaId.present) {
      map['fatura_id'] = Variable<int>(faturaId.value);
    }
    if (numero.present) {
      map['numero'] = Variable<int>(numero.value);
    }
    if (valor.present) {
      map['valor'] = Variable<double>(valor.value);
    }
    if (dataEmissao.present) {
      map['data_emissao'] = Variable<int>(
          $ParcelaTableTable.$converterdataEmissao.toSql(dataEmissao.value));
    }
    if (vencimento.present) {
      map['vencimento'] = Variable<int>(
          $ParcelaTableTable.$convertervencimento.toSql(vencimento.value));
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ParcelaTableCompanion(')
          ..write('id: $id, ')
          ..write('faturaId: $faturaId, ')
          ..write('numero: $numero, ')
          ..write('valor: $valor, ')
          ..write('dataEmissao: $dataEmissao, ')
          ..write('vencimento: $vencimento, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }
}

class $RecebimentoTableTable extends RecebimentoTable
    with TableInfo<$RecebimentoTableTable, RecebimentoTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RecebimentoTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _parcelaIdMeta =
      const VerificationMeta('parcelaId');
  @override
  late final GeneratedColumn<int> parcelaId = GeneratedColumn<int>(
      'parcela_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES parcela_table (id)'));
  static const VerificationMeta _valorMeta = const VerificationMeta('valor');
  @override
  late final GeneratedColumn<double> valor = GeneratedColumn<double>(
      'valor', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0.0));
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int> dataPagamento =
      GeneratedColumn<int>('data_pagamento', aliasedName, false,
              type: DriftSqlType.int, requiredDuringInsert: true)
          .withConverter<DateTime>(
              $RecebimentoTableTable.$converterdataPagamento);
  static const VerificationMeta _formaPagamentoMeta =
      const VerificationMeta('formaPagamento');
  @override
  late final GeneratedColumn<String> formaPagamento = GeneratedColumn<String>(
      'forma_pagamento', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns =>
      [id, parcelaId, valor, dataPagamento, formaPagamento];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'recebimento_table';
  @override
  VerificationContext validateIntegrity(
      Insertable<RecebimentoTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('parcela_id')) {
      context.handle(_parcelaIdMeta,
          parcelaId.isAcceptableOrUnknown(data['parcela_id']!, _parcelaIdMeta));
    } else if (isInserting) {
      context.missing(_parcelaIdMeta);
    }
    if (data.containsKey('valor')) {
      context.handle(
          _valorMeta, valor.isAcceptableOrUnknown(data['valor']!, _valorMeta));
    }
    if (data.containsKey('forma_pagamento')) {
      context.handle(
          _formaPagamentoMeta,
          formaPagamento.isAcceptableOrUnknown(
              data['forma_pagamento']!, _formaPagamentoMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RecebimentoTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RecebimentoTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      parcelaId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}parcela_id'])!,
      valor: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}valor'])!,
      dataPagamento: $RecebimentoTableTable.$converterdataPagamento.fromSql(
          attachedDatabase.typeMapping.read(
              DriftSqlType.int, data['${effectivePrefix}data_pagamento'])!),
      formaPagamento: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}forma_pagamento']),
    );
  }

  @override
  $RecebimentoTableTable createAlias(String alias) {
    return $RecebimentoTableTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, int> $converterdataPagamento =
      const SqliteEpochMsDateTimeConverter();
}

class RecebimentoTableData extends DataClass
    implements Insertable<RecebimentoTableData> {
  final int id;
  final int parcelaId;
  final double valor;
  final DateTime dataPagamento;
  final String? formaPagamento;
  const RecebimentoTableData(
      {required this.id,
      required this.parcelaId,
      required this.valor,
      required this.dataPagamento,
      this.formaPagamento});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['parcela_id'] = Variable<int>(parcelaId);
    map['valor'] = Variable<double>(valor);
    {
      map['data_pagamento'] = Variable<int>(
          $RecebimentoTableTable.$converterdataPagamento.toSql(dataPagamento));
    }
    if (!nullToAbsent || formaPagamento != null) {
      map['forma_pagamento'] = Variable<String>(formaPagamento);
    }
    return map;
  }

  RecebimentoTableCompanion toCompanion(bool nullToAbsent) {
    return RecebimentoTableCompanion(
      id: Value(id),
      parcelaId: Value(parcelaId),
      valor: Value(valor),
      dataPagamento: Value(dataPagamento),
      formaPagamento: formaPagamento == null && nullToAbsent
          ? const Value.absent()
          : Value(formaPagamento),
    );
  }

  factory RecebimentoTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RecebimentoTableData(
      id: serializer.fromJson<int>(json['id']),
      parcelaId: serializer.fromJson<int>(json['parcelaId']),
      valor: serializer.fromJson<double>(json['valor']),
      dataPagamento: serializer.fromJson<DateTime>(json['dataPagamento']),
      formaPagamento: serializer.fromJson<String?>(json['formaPagamento']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'parcelaId': serializer.toJson<int>(parcelaId),
      'valor': serializer.toJson<double>(valor),
      'dataPagamento': serializer.toJson<DateTime>(dataPagamento),
      'formaPagamento': serializer.toJson<String?>(formaPagamento),
    };
  }

  RecebimentoTableData copyWith(
          {int? id,
          int? parcelaId,
          double? valor,
          DateTime? dataPagamento,
          Value<String?> formaPagamento = const Value.absent()}) =>
      RecebimentoTableData(
        id: id ?? this.id,
        parcelaId: parcelaId ?? this.parcelaId,
        valor: valor ?? this.valor,
        dataPagamento: dataPagamento ?? this.dataPagamento,
        formaPagamento:
            formaPagamento.present ? formaPagamento.value : this.formaPagamento,
      );
  RecebimentoTableData copyWithCompanion(RecebimentoTableCompanion data) {
    return RecebimentoTableData(
      id: data.id.present ? data.id.value : this.id,
      parcelaId: data.parcelaId.present ? data.parcelaId.value : this.parcelaId,
      valor: data.valor.present ? data.valor.value : this.valor,
      dataPagamento: data.dataPagamento.present
          ? data.dataPagamento.value
          : this.dataPagamento,
      formaPagamento: data.formaPagamento.present
          ? data.formaPagamento.value
          : this.formaPagamento,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RecebimentoTableData(')
          ..write('id: $id, ')
          ..write('parcelaId: $parcelaId, ')
          ..write('valor: $valor, ')
          ..write('dataPagamento: $dataPagamento, ')
          ..write('formaPagamento: $formaPagamento')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, parcelaId, valor, dataPagamento, formaPagamento);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RecebimentoTableData &&
          other.id == this.id &&
          other.parcelaId == this.parcelaId &&
          other.valor == this.valor &&
          other.dataPagamento == this.dataPagamento &&
          other.formaPagamento == this.formaPagamento);
}

class RecebimentoTableCompanion extends UpdateCompanion<RecebimentoTableData> {
  final Value<int> id;
  final Value<int> parcelaId;
  final Value<double> valor;
  final Value<DateTime> dataPagamento;
  final Value<String?> formaPagamento;
  const RecebimentoTableCompanion({
    this.id = const Value.absent(),
    this.parcelaId = const Value.absent(),
    this.valor = const Value.absent(),
    this.dataPagamento = const Value.absent(),
    this.formaPagamento = const Value.absent(),
  });
  RecebimentoTableCompanion.insert({
    this.id = const Value.absent(),
    required int parcelaId,
    this.valor = const Value.absent(),
    required DateTime dataPagamento,
    this.formaPagamento = const Value.absent(),
  })  : parcelaId = Value(parcelaId),
        dataPagamento = Value(dataPagamento);
  static Insertable<RecebimentoTableData> custom({
    Expression<int>? id,
    Expression<int>? parcelaId,
    Expression<double>? valor,
    Expression<int>? dataPagamento,
    Expression<String>? formaPagamento,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (parcelaId != null) 'parcela_id': parcelaId,
      if (valor != null) 'valor': valor,
      if (dataPagamento != null) 'data_pagamento': dataPagamento,
      if (formaPagamento != null) 'forma_pagamento': formaPagamento,
    });
  }

  RecebimentoTableCompanion copyWith(
      {Value<int>? id,
      Value<int>? parcelaId,
      Value<double>? valor,
      Value<DateTime>? dataPagamento,
      Value<String?>? formaPagamento}) {
    return RecebimentoTableCompanion(
      id: id ?? this.id,
      parcelaId: parcelaId ?? this.parcelaId,
      valor: valor ?? this.valor,
      dataPagamento: dataPagamento ?? this.dataPagamento,
      formaPagamento: formaPagamento ?? this.formaPagamento,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (parcelaId.present) {
      map['parcela_id'] = Variable<int>(parcelaId.value);
    }
    if (valor.present) {
      map['valor'] = Variable<double>(valor.value);
    }
    if (dataPagamento.present) {
      map['data_pagamento'] = Variable<int>($RecebimentoTableTable
          .$converterdataPagamento
          .toSql(dataPagamento.value));
    }
    if (formaPagamento.present) {
      map['forma_pagamento'] = Variable<String>(formaPagamento.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RecebimentoTableCompanion(')
          ..write('id: $id, ')
          ..write('parcelaId: $parcelaId, ')
          ..write('valor: $valor, ')
          ..write('dataPagamento: $dataPagamento, ')
          ..write('formaPagamento: $formaPagamento')
          ..write(')'))
        .toString();
  }
}

class $DespesaTableTable extends DespesaTable
    with TableInfo<$DespesaTableTable, DespesaTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DespesaTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _descricaoMeta =
      const VerificationMeta('descricao');
  @override
  late final GeneratedColumn<String> descricao = GeneratedColumn<String>(
      'descricao', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _valorMeta = const VerificationMeta('valor');
  @override
  late final GeneratedColumn<double> valor = GeneratedColumn<double>(
      'valor', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0.0));
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int> data =
      GeneratedColumn<int>('data', aliasedName, false,
              type: DriftSqlType.int, requiredDuringInsert: true)
          .withConverter<DateTime>($DespesaTableTable.$converterdata);
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('ABERTA'));
  @override
  List<GeneratedColumn> get $columns => [id, descricao, valor, data, status];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'despesa_table';
  @override
  VerificationContext validateIntegrity(Insertable<DespesaTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('descricao')) {
      context.handle(_descricaoMeta,
          descricao.isAcceptableOrUnknown(data['descricao']!, _descricaoMeta));
    } else if (isInserting) {
      context.missing(_descricaoMeta);
    }
    if (data.containsKey('valor')) {
      context.handle(
          _valorMeta, valor.isAcceptableOrUnknown(data['valor']!, _valorMeta));
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DespesaTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DespesaTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      descricao: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}descricao'])!,
      valor: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}valor'])!,
      data: $DespesaTableTable.$converterdata.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}data'])!),
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
    );
  }

  @override
  $DespesaTableTable createAlias(String alias) {
    return $DespesaTableTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, int> $converterdata =
      const SqliteEpochMsDateTimeConverter();
}

class DespesaTableData extends DataClass
    implements Insertable<DespesaTableData> {
  final int id;
  final String descricao;
  final double valor;
  final DateTime data;
  final String status;
  const DespesaTableData(
      {required this.id,
      required this.descricao,
      required this.valor,
      required this.data,
      required this.status});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['descricao'] = Variable<String>(descricao);
    map['valor'] = Variable<double>(valor);
    {
      map['data'] =
          Variable<int>($DespesaTableTable.$converterdata.toSql(data));
    }
    map['status'] = Variable<String>(status);
    return map;
  }

  DespesaTableCompanion toCompanion(bool nullToAbsent) {
    return DespesaTableCompanion(
      id: Value(id),
      descricao: Value(descricao),
      valor: Value(valor),
      data: Value(data),
      status: Value(status),
    );
  }

  factory DespesaTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DespesaTableData(
      id: serializer.fromJson<int>(json['id']),
      descricao: serializer.fromJson<String>(json['descricao']),
      valor: serializer.fromJson<double>(json['valor']),
      data: serializer.fromJson<DateTime>(json['data']),
      status: serializer.fromJson<String>(json['status']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'descricao': serializer.toJson<String>(descricao),
      'valor': serializer.toJson<double>(valor),
      'data': serializer.toJson<DateTime>(data),
      'status': serializer.toJson<String>(status),
    };
  }

  DespesaTableData copyWith(
          {int? id,
          String? descricao,
          double? valor,
          DateTime? data,
          String? status}) =>
      DespesaTableData(
        id: id ?? this.id,
        descricao: descricao ?? this.descricao,
        valor: valor ?? this.valor,
        data: data ?? this.data,
        status: status ?? this.status,
      );
  DespesaTableData copyWithCompanion(DespesaTableCompanion data) {
    return DespesaTableData(
      id: data.id.present ? data.id.value : this.id,
      descricao: data.descricao.present ? data.descricao.value : this.descricao,
      valor: data.valor.present ? data.valor.value : this.valor,
      data: data.data.present ? data.data.value : this.data,
      status: data.status.present ? data.status.value : this.status,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DespesaTableData(')
          ..write('id: $id, ')
          ..write('descricao: $descricao, ')
          ..write('valor: $valor, ')
          ..write('data: $data, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, descricao, valor, data, status);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DespesaTableData &&
          other.id == this.id &&
          other.descricao == this.descricao &&
          other.valor == this.valor &&
          other.data == this.data &&
          other.status == this.status);
}

class DespesaTableCompanion extends UpdateCompanion<DespesaTableData> {
  final Value<int> id;
  final Value<String> descricao;
  final Value<double> valor;
  final Value<DateTime> data;
  final Value<String> status;
  const DespesaTableCompanion({
    this.id = const Value.absent(),
    this.descricao = const Value.absent(),
    this.valor = const Value.absent(),
    this.data = const Value.absent(),
    this.status = const Value.absent(),
  });
  DespesaTableCompanion.insert({
    this.id = const Value.absent(),
    required String descricao,
    this.valor = const Value.absent(),
    required DateTime data,
    this.status = const Value.absent(),
  })  : descricao = Value(descricao),
        data = Value(data);
  static Insertable<DespesaTableData> custom({
    Expression<int>? id,
    Expression<String>? descricao,
    Expression<double>? valor,
    Expression<int>? data,
    Expression<String>? status,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (descricao != null) 'descricao': descricao,
      if (valor != null) 'valor': valor,
      if (data != null) 'data': data,
      if (status != null) 'status': status,
    });
  }

  DespesaTableCompanion copyWith(
      {Value<int>? id,
      Value<String>? descricao,
      Value<double>? valor,
      Value<DateTime>? data,
      Value<String>? status}) {
    return DespesaTableCompanion(
      id: id ?? this.id,
      descricao: descricao ?? this.descricao,
      valor: valor ?? this.valor,
      data: data ?? this.data,
      status: status ?? this.status,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (descricao.present) {
      map['descricao'] = Variable<String>(descricao.value);
    }
    if (valor.present) {
      map['valor'] = Variable<double>(valor.value);
    }
    if (data.present) {
      map['data'] =
          Variable<int>($DespesaTableTable.$converterdata.toSql(data.value));
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DespesaTableCompanion(')
          ..write('id: $id, ')
          ..write('descricao: $descricao, ')
          ..write('valor: $valor, ')
          ..write('data: $data, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }
}

class $FormaPagamentoTableTable extends FormaPagamentoTable
    with TableInfo<$FormaPagamentoTableTable, FormaPagamentoTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FormaPagamentoTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 32),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _descricaoMeta =
      const VerificationMeta('descricao');
  @override
  late final GeneratedColumn<String> descricao = GeneratedColumn<String>(
      'descricao', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 64),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [id, descricao];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'forma_pagamento_table';
  @override
  VerificationContext validateIntegrity(
      Insertable<FormaPagamentoTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('descricao')) {
      context.handle(_descricaoMeta,
          descricao.isAcceptableOrUnknown(data['descricao']!, _descricaoMeta));
    } else if (isInserting) {
      context.missing(_descricaoMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FormaPagamentoTableData map(Map<String, dynamic> data,
      {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FormaPagamentoTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      descricao: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}descricao'])!,
    );
  }

  @override
  $FormaPagamentoTableTable createAlias(String alias) {
    return $FormaPagamentoTableTable(attachedDatabase, alias);
  }
}

class FormaPagamentoTableData extends DataClass
    implements Insertable<FormaPagamentoTableData> {
  final String id;
  final String descricao;
  const FormaPagamentoTableData({required this.id, required this.descricao});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['descricao'] = Variable<String>(descricao);
    return map;
  }

  FormaPagamentoTableCompanion toCompanion(bool nullToAbsent) {
    return FormaPagamentoTableCompanion(
      id: Value(id),
      descricao: Value(descricao),
    );
  }

  factory FormaPagamentoTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FormaPagamentoTableData(
      id: serializer.fromJson<String>(json['id']),
      descricao: serializer.fromJson<String>(json['descricao']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'descricao': serializer.toJson<String>(descricao),
    };
  }

  FormaPagamentoTableData copyWith({String? id, String? descricao}) =>
      FormaPagamentoTableData(
        id: id ?? this.id,
        descricao: descricao ?? this.descricao,
      );
  FormaPagamentoTableData copyWithCompanion(FormaPagamentoTableCompanion data) {
    return FormaPagamentoTableData(
      id: data.id.present ? data.id.value : this.id,
      descricao: data.descricao.present ? data.descricao.value : this.descricao,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FormaPagamentoTableData(')
          ..write('id: $id, ')
          ..write('descricao: $descricao')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, descricao);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FormaPagamentoTableData &&
          other.id == this.id &&
          other.descricao == this.descricao);
}

class FormaPagamentoTableCompanion
    extends UpdateCompanion<FormaPagamentoTableData> {
  final Value<String> id;
  final Value<String> descricao;
  final Value<int> rowid;
  const FormaPagamentoTableCompanion({
    this.id = const Value.absent(),
    this.descricao = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FormaPagamentoTableCompanion.insert({
    required String id,
    required String descricao,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        descricao = Value(descricao);
  static Insertable<FormaPagamentoTableData> custom({
    Expression<String>? id,
    Expression<String>? descricao,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (descricao != null) 'descricao': descricao,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FormaPagamentoTableCompanion copyWith(
      {Value<String>? id, Value<String>? descricao, Value<int>? rowid}) {
    return FormaPagamentoTableCompanion(
      id: id ?? this.id,
      descricao: descricao ?? this.descricao,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (descricao.present) {
      map['descricao'] = Variable<String>(descricao.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FormaPagamentoTableCompanion(')
          ..write('id: $id, ')
          ..write('descricao: $descricao, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DocumentFolderTableTable extends DocumentFolderTable
    with TableInfo<$DocumentFolderTableTable, DocumentFolderTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DocumentFolderTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _clienteIdMeta =
      const VerificationMeta('clienteId');
  @override
  late final GeneratedColumn<String> clienteId = GeneratedColumn<String>(
      'cliente_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES clientes_table (id)'));
  static const VerificationMeta _accountEmailMeta =
      const VerificationMeta('accountEmail');
  @override
  late final GeneratedColumn<String> accountEmail = GeneratedColumn<String>(
      'account_email', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _driveFolderIdMeta =
      const VerificationMeta('driveFolderId');
  @override
  late final GeneratedColumn<String> driveFolderId = GeneratedColumn<String>(
      'drive_folder_id', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'));
  static const VerificationMeta _folderNameMeta =
      const VerificationMeta('folderName');
  @override
  late final GeneratedColumn<String> folderName = GeneratedColumn<String>(
      'folder_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _syncStatusMeta =
      const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
      'sync_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('SYNCED'));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        clienteId,
        accountEmail,
        driveFolderId,
        folderName,
        createdAt,
        updatedAt,
        syncStatus
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'document_folder_table';
  @override
  VerificationContext validateIntegrity(
      Insertable<DocumentFolderTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('cliente_id')) {
      context.handle(_clienteIdMeta,
          clienteId.isAcceptableOrUnknown(data['cliente_id']!, _clienteIdMeta));
    } else if (isInserting) {
      context.missing(_clienteIdMeta);
    }
    if (data.containsKey('account_email')) {
      context.handle(
          _accountEmailMeta,
          accountEmail.isAcceptableOrUnknown(
              data['account_email']!, _accountEmailMeta));
    } else if (isInserting) {
      context.missing(_accountEmailMeta);
    }
    if (data.containsKey('drive_folder_id')) {
      context.handle(
          _driveFolderIdMeta,
          driveFolderId.isAcceptableOrUnknown(
              data['drive_folder_id']!, _driveFolderIdMeta));
    }
    if (data.containsKey('folder_name')) {
      context.handle(
          _folderNameMeta,
          folderName.isAcceptableOrUnknown(
              data['folder_name']!, _folderNameMeta));
    } else if (isInserting) {
      context.missing(_folderNameMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    if (data.containsKey('sync_status')) {
      context.handle(
          _syncStatusMeta,
          syncStatus.isAcceptableOrUnknown(
              data['sync_status']!, _syncStatusMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
        {clienteId, accountEmail},
      ];
  @override
  DocumentFolderTableData map(Map<String, dynamic> data,
      {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DocumentFolderTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      clienteId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}cliente_id'])!,
      accountEmail: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}account_email'])!,
      driveFolderId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}drive_folder_id']),
      folderName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}folder_name'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
      syncStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sync_status'])!,
    );
  }

  @override
  $DocumentFolderTableTable createAlias(String alias) {
    return $DocumentFolderTableTable(attachedDatabase, alias);
  }
}

class DocumentFolderTableData extends DataClass
    implements Insertable<DocumentFolderTableData> {
  final int id;
  final String clienteId;

  /// E-mail da conta Google dona da pasta remota.
  final String accountEmail;
  final String? driveFolderId;
  final String folderName;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String syncStatus;
  const DocumentFolderTableData(
      {required this.id,
      required this.clienteId,
      required this.accountEmail,
      this.driveFolderId,
      required this.folderName,
      required this.createdAt,
      required this.updatedAt,
      required this.syncStatus});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['cliente_id'] = Variable<String>(clienteId);
    map['account_email'] = Variable<String>(accountEmail);
    if (!nullToAbsent || driveFolderId != null) {
      map['drive_folder_id'] = Variable<String>(driveFolderId);
    }
    map['folder_name'] = Variable<String>(folderName);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['sync_status'] = Variable<String>(syncStatus);
    return map;
  }

  DocumentFolderTableCompanion toCompanion(bool nullToAbsent) {
    return DocumentFolderTableCompanion(
      id: Value(id),
      clienteId: Value(clienteId),
      accountEmail: Value(accountEmail),
      driveFolderId: driveFolderId == null && nullToAbsent
          ? const Value.absent()
          : Value(driveFolderId),
      folderName: Value(folderName),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      syncStatus: Value(syncStatus),
    );
  }

  factory DocumentFolderTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DocumentFolderTableData(
      id: serializer.fromJson<int>(json['id']),
      clienteId: serializer.fromJson<String>(json['clienteId']),
      accountEmail: serializer.fromJson<String>(json['accountEmail']),
      driveFolderId: serializer.fromJson<String?>(json['driveFolderId']),
      folderName: serializer.fromJson<String>(json['folderName']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'clienteId': serializer.toJson<String>(clienteId),
      'accountEmail': serializer.toJson<String>(accountEmail),
      'driveFolderId': serializer.toJson<String?>(driveFolderId),
      'folderName': serializer.toJson<String>(folderName),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
    };
  }

  DocumentFolderTableData copyWith(
          {int? id,
          String? clienteId,
          String? accountEmail,
          Value<String?> driveFolderId = const Value.absent(),
          String? folderName,
          DateTime? createdAt,
          DateTime? updatedAt,
          String? syncStatus}) =>
      DocumentFolderTableData(
        id: id ?? this.id,
        clienteId: clienteId ?? this.clienteId,
        accountEmail: accountEmail ?? this.accountEmail,
        driveFolderId:
            driveFolderId.present ? driveFolderId.value : this.driveFolderId,
        folderName: folderName ?? this.folderName,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        syncStatus: syncStatus ?? this.syncStatus,
      );
  DocumentFolderTableData copyWithCompanion(DocumentFolderTableCompanion data) {
    return DocumentFolderTableData(
      id: data.id.present ? data.id.value : this.id,
      clienteId: data.clienteId.present ? data.clienteId.value : this.clienteId,
      accountEmail: data.accountEmail.present
          ? data.accountEmail.value
          : this.accountEmail,
      driveFolderId: data.driveFolderId.present
          ? data.driveFolderId.value
          : this.driveFolderId,
      folderName:
          data.folderName.present ? data.folderName.value : this.folderName,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DocumentFolderTableData(')
          ..write('id: $id, ')
          ..write('clienteId: $clienteId, ')
          ..write('accountEmail: $accountEmail, ')
          ..write('driveFolderId: $driveFolderId, ')
          ..write('folderName: $folderName, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, clienteId, accountEmail, driveFolderId,
      folderName, createdAt, updatedAt, syncStatus);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DocumentFolderTableData &&
          other.id == this.id &&
          other.clienteId == this.clienteId &&
          other.accountEmail == this.accountEmail &&
          other.driveFolderId == this.driveFolderId &&
          other.folderName == this.folderName &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.syncStatus == this.syncStatus);
}

class DocumentFolderTableCompanion
    extends UpdateCompanion<DocumentFolderTableData> {
  final Value<int> id;
  final Value<String> clienteId;
  final Value<String> accountEmail;
  final Value<String?> driveFolderId;
  final Value<String> folderName;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<String> syncStatus;
  const DocumentFolderTableCompanion({
    this.id = const Value.absent(),
    this.clienteId = const Value.absent(),
    this.accountEmail = const Value.absent(),
    this.driveFolderId = const Value.absent(),
    this.folderName = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
  });
  DocumentFolderTableCompanion.insert({
    this.id = const Value.absent(),
    required String clienteId,
    required String accountEmail,
    this.driveFolderId = const Value.absent(),
    required String folderName,
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
  })  : clienteId = Value(clienteId),
        accountEmail = Value(accountEmail),
        folderName = Value(folderName);
  static Insertable<DocumentFolderTableData> custom({
    Expression<int>? id,
    Expression<String>? clienteId,
    Expression<String>? accountEmail,
    Expression<String>? driveFolderId,
    Expression<String>? folderName,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<String>? syncStatus,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (clienteId != null) 'cliente_id': clienteId,
      if (accountEmail != null) 'account_email': accountEmail,
      if (driveFolderId != null) 'drive_folder_id': driveFolderId,
      if (folderName != null) 'folder_name': folderName,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
    });
  }

  DocumentFolderTableCompanion copyWith(
      {Value<int>? id,
      Value<String>? clienteId,
      Value<String>? accountEmail,
      Value<String?>? driveFolderId,
      Value<String>? folderName,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<String>? syncStatus}) {
    return DocumentFolderTableCompanion(
      id: id ?? this.id,
      clienteId: clienteId ?? this.clienteId,
      accountEmail: accountEmail ?? this.accountEmail,
      driveFolderId: driveFolderId ?? this.driveFolderId,
      folderName: folderName ?? this.folderName,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      syncStatus: syncStatus ?? this.syncStatus,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (clienteId.present) {
      map['cliente_id'] = Variable<String>(clienteId.value);
    }
    if (accountEmail.present) {
      map['account_email'] = Variable<String>(accountEmail.value);
    }
    if (driveFolderId.present) {
      map['drive_folder_id'] = Variable<String>(driveFolderId.value);
    }
    if (folderName.present) {
      map['folder_name'] = Variable<String>(folderName.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DocumentFolderTableCompanion(')
          ..write('id: $id, ')
          ..write('clienteId: $clienteId, ')
          ..write('accountEmail: $accountEmail, ')
          ..write('driveFolderId: $driveFolderId, ')
          ..write('folderName: $folderName, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus')
          ..write(')'))
        .toString();
  }
}

class $DocumentTableTable extends DocumentTable
    with TableInfo<$DocumentTableTable, DocumentTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DocumentTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _remoteKeyMeta =
      const VerificationMeta('remoteKey');
  @override
  late final GeneratedColumn<String> remoteKey = GeneratedColumn<String>(
      'remote_key', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'));
  static const VerificationMeta _clienteIdMeta =
      const VerificationMeta('clienteId');
  @override
  late final GeneratedColumn<String> clienteId = GeneratedColumn<String>(
      'cliente_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES clientes_table (id)'));
  static const VerificationMeta _folderIdMeta =
      const VerificationMeta('folderId');
  @override
  late final GeneratedColumn<int> folderId = GeneratedColumn<int>(
      'folder_id', aliasedName, true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES document_folder_table (id)'));
  static const VerificationMeta _driveFileIdMeta =
      const VerificationMeta('driveFileId');
  @override
  late final GeneratedColumn<String> driveFileId = GeneratedColumn<String>(
      'drive_file_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _originalNameMeta =
      const VerificationMeta('originalName');
  @override
  late final GeneratedColumn<String> originalName = GeneratedColumn<String>(
      'original_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _storedNameMeta =
      const VerificationMeta('storedName');
  @override
  late final GeneratedColumn<String> storedName = GeneratedColumn<String>(
      'stored_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _extensionMeta =
      const VerificationMeta('extension');
  @override
  late final GeneratedColumn<String> extension = GeneratedColumn<String>(
      'extension', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _mimeTypeMeta =
      const VerificationMeta('mimeType');
  @override
  late final GeneratedColumn<String> mimeType = GeneratedColumn<String>(
      'mime_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _fileSizeMeta =
      const VerificationMeta('fileSize');
  @override
  late final GeneratedColumn<int> fileSize = GeneratedColumn<int>(
      'file_size', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _sha256Meta = const VerificationMeta('sha256');
  @override
  late final GeneratedColumn<String> sha256 = GeneratedColumn<String>(
      'sha256', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _sourceTypeMeta =
      const VerificationMeta('sourceType');
  @override
  late final GeneratedColumn<String> sourceType = GeneratedColumn<String>(
      'source_type', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('EXTERNAL_IMPORT'));
  static const VerificationMeta _documentTypeMeta =
      const VerificationMeta('documentType');
  @override
  late final GeneratedColumn<String> documentType = GeneratedColumn<String>(
      'document_type', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdByMeta =
      const VerificationMeta('createdBy');
  @override
  late final GeneratedColumn<String> createdBy = GeneratedColumn<String>(
      'created_by', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _deletedAtMeta =
      const VerificationMeta('deletedAt');
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
      'deleted_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _syncStatusMeta =
      const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
      'sync_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('PENDING_UPLOAD'));
  static const VerificationMeta _lastSyncedAtMeta =
      const VerificationMeta('lastSyncedAt');
  @override
  late final GeneratedColumn<DateTime> lastSyncedAt = GeneratedColumn<DateTime>(
      'last_synced_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _localPathMeta =
      const VerificationMeta('localPath');
  @override
  late final GeneratedColumn<String> localPath = GeneratedColumn<String>(
      'local_path', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        remoteKey,
        clienteId,
        folderId,
        driveFileId,
        originalName,
        storedName,
        extension,
        mimeType,
        fileSize,
        sha256,
        sourceType,
        documentType,
        createdBy,
        createdAt,
        updatedAt,
        deletedAt,
        syncStatus,
        lastSyncedAt,
        localPath
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'document_table';
  @override
  VerificationContext validateIntegrity(Insertable<DocumentTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('remote_key')) {
      context.handle(_remoteKeyMeta,
          remoteKey.isAcceptableOrUnknown(data['remote_key']!, _remoteKeyMeta));
    } else if (isInserting) {
      context.missing(_remoteKeyMeta);
    }
    if (data.containsKey('cliente_id')) {
      context.handle(_clienteIdMeta,
          clienteId.isAcceptableOrUnknown(data['cliente_id']!, _clienteIdMeta));
    } else if (isInserting) {
      context.missing(_clienteIdMeta);
    }
    if (data.containsKey('folder_id')) {
      context.handle(_folderIdMeta,
          folderId.isAcceptableOrUnknown(data['folder_id']!, _folderIdMeta));
    }
    if (data.containsKey('drive_file_id')) {
      context.handle(
          _driveFileIdMeta,
          driveFileId.isAcceptableOrUnknown(
              data['drive_file_id']!, _driveFileIdMeta));
    }
    if (data.containsKey('original_name')) {
      context.handle(
          _originalNameMeta,
          originalName.isAcceptableOrUnknown(
              data['original_name']!, _originalNameMeta));
    } else if (isInserting) {
      context.missing(_originalNameMeta);
    }
    if (data.containsKey('stored_name')) {
      context.handle(
          _storedNameMeta,
          storedName.isAcceptableOrUnknown(
              data['stored_name']!, _storedNameMeta));
    } else if (isInserting) {
      context.missing(_storedNameMeta);
    }
    if (data.containsKey('extension')) {
      context.handle(_extensionMeta,
          extension.isAcceptableOrUnknown(data['extension']!, _extensionMeta));
    }
    if (data.containsKey('mime_type')) {
      context.handle(_mimeTypeMeta,
          mimeType.isAcceptableOrUnknown(data['mime_type']!, _mimeTypeMeta));
    } else if (isInserting) {
      context.missing(_mimeTypeMeta);
    }
    if (data.containsKey('file_size')) {
      context.handle(_fileSizeMeta,
          fileSize.isAcceptableOrUnknown(data['file_size']!, _fileSizeMeta));
    } else if (isInserting) {
      context.missing(_fileSizeMeta);
    }
    if (data.containsKey('sha256')) {
      context.handle(_sha256Meta,
          sha256.isAcceptableOrUnknown(data['sha256']!, _sha256Meta));
    }
    if (data.containsKey('source_type')) {
      context.handle(
          _sourceTypeMeta,
          sourceType.isAcceptableOrUnknown(
              data['source_type']!, _sourceTypeMeta));
    }
    if (data.containsKey('document_type')) {
      context.handle(
          _documentTypeMeta,
          documentType.isAcceptableOrUnknown(
              data['document_type']!, _documentTypeMeta));
    }
    if (data.containsKey('created_by')) {
      context.handle(_createdByMeta,
          createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    if (data.containsKey('deleted_at')) {
      context.handle(_deletedAtMeta,
          deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta));
    }
    if (data.containsKey('sync_status')) {
      context.handle(
          _syncStatusMeta,
          syncStatus.isAcceptableOrUnknown(
              data['sync_status']!, _syncStatusMeta));
    }
    if (data.containsKey('last_synced_at')) {
      context.handle(
          _lastSyncedAtMeta,
          lastSyncedAt.isAcceptableOrUnknown(
              data['last_synced_at']!, _lastSyncedAtMeta));
    }
    if (data.containsKey('local_path')) {
      context.handle(_localPathMeta,
          localPath.isAcceptableOrUnknown(data['local_path']!, _localPathMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DocumentTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DocumentTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      remoteKey: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}remote_key'])!,
      clienteId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}cliente_id'])!,
      folderId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}folder_id']),
      driveFileId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}drive_file_id']),
      originalName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}original_name'])!,
      storedName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}stored_name'])!,
      extension: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}extension']),
      mimeType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}mime_type'])!,
      fileSize: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}file_size'])!,
      sha256: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sha256']),
      sourceType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}source_type'])!,
      documentType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}document_type']),
      createdBy: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}created_by']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
      deletedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}deleted_at']),
      syncStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sync_status'])!,
      lastSyncedAt: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}last_synced_at']),
      localPath: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}local_path']),
    );
  }

  @override
  $DocumentTableTable createAlias(String alias) {
    return $DocumentTableTable(attachedDatabase, alias);
  }
}

class DocumentTableData extends DataClass
    implements Insertable<DocumentTableData> {
  final int id;

  /// Chave de idempotência do upload, estável e única mesmo se o banco for
  /// restaurado de um backup (o `id` inteiro pode se repetir depois disso).
  final String remoteKey;
  final String clienteId;

  /// Nulo até a pasta remota do cliente ser criada (criação sob demanda).
  final int? folderId;
  final String? driveFileId;
  final String originalName;
  final String storedName;
  final String? extension;
  final String mimeType;
  final int fileSize;
  final String? sha256;

  /// CLIENT_UPLOAD | INTERNAL_CREATION | CLIENT_REVISION | EXTERNAL_IMPORT
  final String sourceType;
  final String? documentType;
  final String? createdBy;
  final DateTime createdAt;
  final DateTime updatedAt;

  /// Exclusão lógica.
  final DateTime? deletedAt;

  /// PENDING_UPLOAD | UPLOADING | SYNCED | SYNC_ERROR | RETRY_PENDING |
  /// PENDING_DELETE | DELETED
  final String syncStatus;
  final DateTime? lastSyncedAt;

  /// Cópia local temporária enquanto o upload não é confirmado; apagada
  /// (e este campo zerado) depois que o Drive aceita o arquivo.
  final String? localPath;
  const DocumentTableData(
      {required this.id,
      required this.remoteKey,
      required this.clienteId,
      this.folderId,
      this.driveFileId,
      required this.originalName,
      required this.storedName,
      this.extension,
      required this.mimeType,
      required this.fileSize,
      this.sha256,
      required this.sourceType,
      this.documentType,
      this.createdBy,
      required this.createdAt,
      required this.updatedAt,
      this.deletedAt,
      required this.syncStatus,
      this.lastSyncedAt,
      this.localPath});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['remote_key'] = Variable<String>(remoteKey);
    map['cliente_id'] = Variable<String>(clienteId);
    if (!nullToAbsent || folderId != null) {
      map['folder_id'] = Variable<int>(folderId);
    }
    if (!nullToAbsent || driveFileId != null) {
      map['drive_file_id'] = Variable<String>(driveFileId);
    }
    map['original_name'] = Variable<String>(originalName);
    map['stored_name'] = Variable<String>(storedName);
    if (!nullToAbsent || extension != null) {
      map['extension'] = Variable<String>(extension);
    }
    map['mime_type'] = Variable<String>(mimeType);
    map['file_size'] = Variable<int>(fileSize);
    if (!nullToAbsent || sha256 != null) {
      map['sha256'] = Variable<String>(sha256);
    }
    map['source_type'] = Variable<String>(sourceType);
    if (!nullToAbsent || documentType != null) {
      map['document_type'] = Variable<String>(documentType);
    }
    if (!nullToAbsent || createdBy != null) {
      map['created_by'] = Variable<String>(createdBy);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    if (!nullToAbsent || lastSyncedAt != null) {
      map['last_synced_at'] = Variable<DateTime>(lastSyncedAt);
    }
    if (!nullToAbsent || localPath != null) {
      map['local_path'] = Variable<String>(localPath);
    }
    return map;
  }

  DocumentTableCompanion toCompanion(bool nullToAbsent) {
    return DocumentTableCompanion(
      id: Value(id),
      remoteKey: Value(remoteKey),
      clienteId: Value(clienteId),
      folderId: folderId == null && nullToAbsent
          ? const Value.absent()
          : Value(folderId),
      driveFileId: driveFileId == null && nullToAbsent
          ? const Value.absent()
          : Value(driveFileId),
      originalName: Value(originalName),
      storedName: Value(storedName),
      extension: extension == null && nullToAbsent
          ? const Value.absent()
          : Value(extension),
      mimeType: Value(mimeType),
      fileSize: Value(fileSize),
      sha256:
          sha256 == null && nullToAbsent ? const Value.absent() : Value(sha256),
      sourceType: Value(sourceType),
      documentType: documentType == null && nullToAbsent
          ? const Value.absent()
          : Value(documentType),
      createdBy: createdBy == null && nullToAbsent
          ? const Value.absent()
          : Value(createdBy),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      syncStatus: Value(syncStatus),
      lastSyncedAt: lastSyncedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSyncedAt),
      localPath: localPath == null && nullToAbsent
          ? const Value.absent()
          : Value(localPath),
    );
  }

  factory DocumentTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DocumentTableData(
      id: serializer.fromJson<int>(json['id']),
      remoteKey: serializer.fromJson<String>(json['remoteKey']),
      clienteId: serializer.fromJson<String>(json['clienteId']),
      folderId: serializer.fromJson<int?>(json['folderId']),
      driveFileId: serializer.fromJson<String?>(json['driveFileId']),
      originalName: serializer.fromJson<String>(json['originalName']),
      storedName: serializer.fromJson<String>(json['storedName']),
      extension: serializer.fromJson<String?>(json['extension']),
      mimeType: serializer.fromJson<String>(json['mimeType']),
      fileSize: serializer.fromJson<int>(json['fileSize']),
      sha256: serializer.fromJson<String?>(json['sha256']),
      sourceType: serializer.fromJson<String>(json['sourceType']),
      documentType: serializer.fromJson<String?>(json['documentType']),
      createdBy: serializer.fromJson<String?>(json['createdBy']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      lastSyncedAt: serializer.fromJson<DateTime?>(json['lastSyncedAt']),
      localPath: serializer.fromJson<String?>(json['localPath']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'remoteKey': serializer.toJson<String>(remoteKey),
      'clienteId': serializer.toJson<String>(clienteId),
      'folderId': serializer.toJson<int?>(folderId),
      'driveFileId': serializer.toJson<String?>(driveFileId),
      'originalName': serializer.toJson<String>(originalName),
      'storedName': serializer.toJson<String>(storedName),
      'extension': serializer.toJson<String?>(extension),
      'mimeType': serializer.toJson<String>(mimeType),
      'fileSize': serializer.toJson<int>(fileSize),
      'sha256': serializer.toJson<String?>(sha256),
      'sourceType': serializer.toJson<String>(sourceType),
      'documentType': serializer.toJson<String?>(documentType),
      'createdBy': serializer.toJson<String?>(createdBy),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'lastSyncedAt': serializer.toJson<DateTime?>(lastSyncedAt),
      'localPath': serializer.toJson<String?>(localPath),
    };
  }

  DocumentTableData copyWith(
          {int? id,
          String? remoteKey,
          String? clienteId,
          Value<int?> folderId = const Value.absent(),
          Value<String?> driveFileId = const Value.absent(),
          String? originalName,
          String? storedName,
          Value<String?> extension = const Value.absent(),
          String? mimeType,
          int? fileSize,
          Value<String?> sha256 = const Value.absent(),
          String? sourceType,
          Value<String?> documentType = const Value.absent(),
          Value<String?> createdBy = const Value.absent(),
          DateTime? createdAt,
          DateTime? updatedAt,
          Value<DateTime?> deletedAt = const Value.absent(),
          String? syncStatus,
          Value<DateTime?> lastSyncedAt = const Value.absent(),
          Value<String?> localPath = const Value.absent()}) =>
      DocumentTableData(
        id: id ?? this.id,
        remoteKey: remoteKey ?? this.remoteKey,
        clienteId: clienteId ?? this.clienteId,
        folderId: folderId.present ? folderId.value : this.folderId,
        driveFileId: driveFileId.present ? driveFileId.value : this.driveFileId,
        originalName: originalName ?? this.originalName,
        storedName: storedName ?? this.storedName,
        extension: extension.present ? extension.value : this.extension,
        mimeType: mimeType ?? this.mimeType,
        fileSize: fileSize ?? this.fileSize,
        sha256: sha256.present ? sha256.value : this.sha256,
        sourceType: sourceType ?? this.sourceType,
        documentType:
            documentType.present ? documentType.value : this.documentType,
        createdBy: createdBy.present ? createdBy.value : this.createdBy,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
        syncStatus: syncStatus ?? this.syncStatus,
        lastSyncedAt:
            lastSyncedAt.present ? lastSyncedAt.value : this.lastSyncedAt,
        localPath: localPath.present ? localPath.value : this.localPath,
      );
  DocumentTableData copyWithCompanion(DocumentTableCompanion data) {
    return DocumentTableData(
      id: data.id.present ? data.id.value : this.id,
      remoteKey: data.remoteKey.present ? data.remoteKey.value : this.remoteKey,
      clienteId: data.clienteId.present ? data.clienteId.value : this.clienteId,
      folderId: data.folderId.present ? data.folderId.value : this.folderId,
      driveFileId:
          data.driveFileId.present ? data.driveFileId.value : this.driveFileId,
      originalName: data.originalName.present
          ? data.originalName.value
          : this.originalName,
      storedName:
          data.storedName.present ? data.storedName.value : this.storedName,
      extension: data.extension.present ? data.extension.value : this.extension,
      mimeType: data.mimeType.present ? data.mimeType.value : this.mimeType,
      fileSize: data.fileSize.present ? data.fileSize.value : this.fileSize,
      sha256: data.sha256.present ? data.sha256.value : this.sha256,
      sourceType:
          data.sourceType.present ? data.sourceType.value : this.sourceType,
      documentType: data.documentType.present
          ? data.documentType.value
          : this.documentType,
      createdBy: data.createdBy.present ? data.createdBy.value : this.createdBy,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
      lastSyncedAt: data.lastSyncedAt.present
          ? data.lastSyncedAt.value
          : this.lastSyncedAt,
      localPath: data.localPath.present ? data.localPath.value : this.localPath,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DocumentTableData(')
          ..write('id: $id, ')
          ..write('remoteKey: $remoteKey, ')
          ..write('clienteId: $clienteId, ')
          ..write('folderId: $folderId, ')
          ..write('driveFileId: $driveFileId, ')
          ..write('originalName: $originalName, ')
          ..write('storedName: $storedName, ')
          ..write('extension: $extension, ')
          ..write('mimeType: $mimeType, ')
          ..write('fileSize: $fileSize, ')
          ..write('sha256: $sha256, ')
          ..write('sourceType: $sourceType, ')
          ..write('documentType: $documentType, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('localPath: $localPath')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      remoteKey,
      clienteId,
      folderId,
      driveFileId,
      originalName,
      storedName,
      extension,
      mimeType,
      fileSize,
      sha256,
      sourceType,
      documentType,
      createdBy,
      createdAt,
      updatedAt,
      deletedAt,
      syncStatus,
      lastSyncedAt,
      localPath);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DocumentTableData &&
          other.id == this.id &&
          other.remoteKey == this.remoteKey &&
          other.clienteId == this.clienteId &&
          other.folderId == this.folderId &&
          other.driveFileId == this.driveFileId &&
          other.originalName == this.originalName &&
          other.storedName == this.storedName &&
          other.extension == this.extension &&
          other.mimeType == this.mimeType &&
          other.fileSize == this.fileSize &&
          other.sha256 == this.sha256 &&
          other.sourceType == this.sourceType &&
          other.documentType == this.documentType &&
          other.createdBy == this.createdBy &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.syncStatus == this.syncStatus &&
          other.lastSyncedAt == this.lastSyncedAt &&
          other.localPath == this.localPath);
}

class DocumentTableCompanion extends UpdateCompanion<DocumentTableData> {
  final Value<int> id;
  final Value<String> remoteKey;
  final Value<String> clienteId;
  final Value<int?> folderId;
  final Value<String?> driveFileId;
  final Value<String> originalName;
  final Value<String> storedName;
  final Value<String?> extension;
  final Value<String> mimeType;
  final Value<int> fileSize;
  final Value<String?> sha256;
  final Value<String> sourceType;
  final Value<String?> documentType;
  final Value<String?> createdBy;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> syncStatus;
  final Value<DateTime?> lastSyncedAt;
  final Value<String?> localPath;
  const DocumentTableCompanion({
    this.id = const Value.absent(),
    this.remoteKey = const Value.absent(),
    this.clienteId = const Value.absent(),
    this.folderId = const Value.absent(),
    this.driveFileId = const Value.absent(),
    this.originalName = const Value.absent(),
    this.storedName = const Value.absent(),
    this.extension = const Value.absent(),
    this.mimeType = const Value.absent(),
    this.fileSize = const Value.absent(),
    this.sha256 = const Value.absent(),
    this.sourceType = const Value.absent(),
    this.documentType = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.localPath = const Value.absent(),
  });
  DocumentTableCompanion.insert({
    this.id = const Value.absent(),
    required String remoteKey,
    required String clienteId,
    this.folderId = const Value.absent(),
    this.driveFileId = const Value.absent(),
    required String originalName,
    required String storedName,
    this.extension = const Value.absent(),
    required String mimeType,
    required int fileSize,
    this.sha256 = const Value.absent(),
    this.sourceType = const Value.absent(),
    this.documentType = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.localPath = const Value.absent(),
  })  : remoteKey = Value(remoteKey),
        clienteId = Value(clienteId),
        originalName = Value(originalName),
        storedName = Value(storedName),
        mimeType = Value(mimeType),
        fileSize = Value(fileSize);
  static Insertable<DocumentTableData> custom({
    Expression<int>? id,
    Expression<String>? remoteKey,
    Expression<String>? clienteId,
    Expression<int>? folderId,
    Expression<String>? driveFileId,
    Expression<String>? originalName,
    Expression<String>? storedName,
    Expression<String>? extension,
    Expression<String>? mimeType,
    Expression<int>? fileSize,
    Expression<String>? sha256,
    Expression<String>? sourceType,
    Expression<String>? documentType,
    Expression<String>? createdBy,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? syncStatus,
    Expression<DateTime>? lastSyncedAt,
    Expression<String>? localPath,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (remoteKey != null) 'remote_key': remoteKey,
      if (clienteId != null) 'cliente_id': clienteId,
      if (folderId != null) 'folder_id': folderId,
      if (driveFileId != null) 'drive_file_id': driveFileId,
      if (originalName != null) 'original_name': originalName,
      if (storedName != null) 'stored_name': storedName,
      if (extension != null) 'extension': extension,
      if (mimeType != null) 'mime_type': mimeType,
      if (fileSize != null) 'file_size': fileSize,
      if (sha256 != null) 'sha256': sha256,
      if (sourceType != null) 'source_type': sourceType,
      if (documentType != null) 'document_type': documentType,
      if (createdBy != null) 'created_by': createdBy,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (lastSyncedAt != null) 'last_synced_at': lastSyncedAt,
      if (localPath != null) 'local_path': localPath,
    });
  }

  DocumentTableCompanion copyWith(
      {Value<int>? id,
      Value<String>? remoteKey,
      Value<String>? clienteId,
      Value<int?>? folderId,
      Value<String?>? driveFileId,
      Value<String>? originalName,
      Value<String>? storedName,
      Value<String?>? extension,
      Value<String>? mimeType,
      Value<int>? fileSize,
      Value<String?>? sha256,
      Value<String>? sourceType,
      Value<String?>? documentType,
      Value<String?>? createdBy,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<DateTime?>? deletedAt,
      Value<String>? syncStatus,
      Value<DateTime?>? lastSyncedAt,
      Value<String?>? localPath}) {
    return DocumentTableCompanion(
      id: id ?? this.id,
      remoteKey: remoteKey ?? this.remoteKey,
      clienteId: clienteId ?? this.clienteId,
      folderId: folderId ?? this.folderId,
      driveFileId: driveFileId ?? this.driveFileId,
      originalName: originalName ?? this.originalName,
      storedName: storedName ?? this.storedName,
      extension: extension ?? this.extension,
      mimeType: mimeType ?? this.mimeType,
      fileSize: fileSize ?? this.fileSize,
      sha256: sha256 ?? this.sha256,
      sourceType: sourceType ?? this.sourceType,
      documentType: documentType ?? this.documentType,
      createdBy: createdBy ?? this.createdBy,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
      localPath: localPath ?? this.localPath,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (remoteKey.present) {
      map['remote_key'] = Variable<String>(remoteKey.value);
    }
    if (clienteId.present) {
      map['cliente_id'] = Variable<String>(clienteId.value);
    }
    if (folderId.present) {
      map['folder_id'] = Variable<int>(folderId.value);
    }
    if (driveFileId.present) {
      map['drive_file_id'] = Variable<String>(driveFileId.value);
    }
    if (originalName.present) {
      map['original_name'] = Variable<String>(originalName.value);
    }
    if (storedName.present) {
      map['stored_name'] = Variable<String>(storedName.value);
    }
    if (extension.present) {
      map['extension'] = Variable<String>(extension.value);
    }
    if (mimeType.present) {
      map['mime_type'] = Variable<String>(mimeType.value);
    }
    if (fileSize.present) {
      map['file_size'] = Variable<int>(fileSize.value);
    }
    if (sha256.present) {
      map['sha256'] = Variable<String>(sha256.value);
    }
    if (sourceType.present) {
      map['source_type'] = Variable<String>(sourceType.value);
    }
    if (documentType.present) {
      map['document_type'] = Variable<String>(documentType.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<String>(createdBy.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (lastSyncedAt.present) {
      map['last_synced_at'] = Variable<DateTime>(lastSyncedAt.value);
    }
    if (localPath.present) {
      map['local_path'] = Variable<String>(localPath.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DocumentTableCompanion(')
          ..write('id: $id, ')
          ..write('remoteKey: $remoteKey, ')
          ..write('clienteId: $clienteId, ')
          ..write('folderId: $folderId, ')
          ..write('driveFileId: $driveFileId, ')
          ..write('originalName: $originalName, ')
          ..write('storedName: $storedName, ')
          ..write('extension: $extension, ')
          ..write('mimeType: $mimeType, ')
          ..write('fileSize: $fileSize, ')
          ..write('sha256: $sha256, ')
          ..write('sourceType: $sourceType, ')
          ..write('documentType: $documentType, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('localPath: $localPath')
          ..write(')'))
        .toString();
  }
}

class $DocumentOsLinkTableTable extends DocumentOsLinkTable
    with TableInfo<$DocumentOsLinkTableTable, DocumentOsLinkTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DocumentOsLinkTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _documentIdMeta =
      const VerificationMeta('documentId');
  @override
  late final GeneratedColumn<int> documentId = GeneratedColumn<int>(
      'document_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES document_table (id)'));
  static const VerificationMeta _ordemServicoIdMeta =
      const VerificationMeta('ordemServicoId');
  @override
  late final GeneratedColumn<int> ordemServicoId = GeneratedColumn<int>(
      'ordem_servico_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES ordem_servico_table (id)'));
  static const VerificationMeta _linkedAtMeta =
      const VerificationMeta('linkedAt');
  @override
  late final GeneratedColumn<DateTime> linkedAt = GeneratedColumn<DateTime>(
      'linked_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _linkedByMeta =
      const VerificationMeta('linkedBy');
  @override
  late final GeneratedColumn<String> linkedBy = GeneratedColumn<String>(
      'linked_by', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _purposeMeta =
      const VerificationMeta('purpose');
  @override
  late final GeneratedColumn<String> purpose = GeneratedColumn<String>(
      'purpose', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _approvalStatusMeta =
      const VerificationMeta('approvalStatus');
  @override
  late final GeneratedColumn<String> approvalStatus = GeneratedColumn<String>(
      'approval_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('NONE'));
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        documentId,
        ordemServicoId,
        linkedAt,
        linkedBy,
        purpose,
        approvalStatus,
        notes
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'document_os_link_table';
  @override
  VerificationContext validateIntegrity(
      Insertable<DocumentOsLinkTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('document_id')) {
      context.handle(
          _documentIdMeta,
          documentId.isAcceptableOrUnknown(
              data['document_id']!, _documentIdMeta));
    } else if (isInserting) {
      context.missing(_documentIdMeta);
    }
    if (data.containsKey('ordem_servico_id')) {
      context.handle(
          _ordemServicoIdMeta,
          ordemServicoId.isAcceptableOrUnknown(
              data['ordem_servico_id']!, _ordemServicoIdMeta));
    } else if (isInserting) {
      context.missing(_ordemServicoIdMeta);
    }
    if (data.containsKey('linked_at')) {
      context.handle(_linkedAtMeta,
          linkedAt.isAcceptableOrUnknown(data['linked_at']!, _linkedAtMeta));
    }
    if (data.containsKey('linked_by')) {
      context.handle(_linkedByMeta,
          linkedBy.isAcceptableOrUnknown(data['linked_by']!, _linkedByMeta));
    }
    if (data.containsKey('purpose')) {
      context.handle(_purposeMeta,
          purpose.isAcceptableOrUnknown(data['purpose']!, _purposeMeta));
    }
    if (data.containsKey('approval_status')) {
      context.handle(
          _approvalStatusMeta,
          approvalStatus.isAcceptableOrUnknown(
              data['approval_status']!, _approvalStatusMeta));
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
        {documentId, ordemServicoId},
      ];
  @override
  DocumentOsLinkTableData map(Map<String, dynamic> data,
      {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DocumentOsLinkTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      documentId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}document_id'])!,
      ordemServicoId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}ordem_servico_id'])!,
      linkedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}linked_at'])!,
      linkedBy: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}linked_by']),
      purpose: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}purpose']),
      approvalStatus: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}approval_status'])!,
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
    );
  }

  @override
  $DocumentOsLinkTableTable createAlias(String alias) {
    return $DocumentOsLinkTableTable(attachedDatabase, alias);
  }
}

class DocumentOsLinkTableData extends DataClass
    implements Insertable<DocumentOsLinkTableData> {
  final int id;
  final int documentId;
  final int ordemServicoId;
  final DateTime linkedAt;
  final String? linkedBy;
  final String? purpose;

  /// Reservado para o fluxo de aprovação (etapa posterior).
  final String approvalStatus;
  final String? notes;
  const DocumentOsLinkTableData(
      {required this.id,
      required this.documentId,
      required this.ordemServicoId,
      required this.linkedAt,
      this.linkedBy,
      this.purpose,
      required this.approvalStatus,
      this.notes});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['document_id'] = Variable<int>(documentId);
    map['ordem_servico_id'] = Variable<int>(ordemServicoId);
    map['linked_at'] = Variable<DateTime>(linkedAt);
    if (!nullToAbsent || linkedBy != null) {
      map['linked_by'] = Variable<String>(linkedBy);
    }
    if (!nullToAbsent || purpose != null) {
      map['purpose'] = Variable<String>(purpose);
    }
    map['approval_status'] = Variable<String>(approvalStatus);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  DocumentOsLinkTableCompanion toCompanion(bool nullToAbsent) {
    return DocumentOsLinkTableCompanion(
      id: Value(id),
      documentId: Value(documentId),
      ordemServicoId: Value(ordemServicoId),
      linkedAt: Value(linkedAt),
      linkedBy: linkedBy == null && nullToAbsent
          ? const Value.absent()
          : Value(linkedBy),
      purpose: purpose == null && nullToAbsent
          ? const Value.absent()
          : Value(purpose),
      approvalStatus: Value(approvalStatus),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
    );
  }

  factory DocumentOsLinkTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DocumentOsLinkTableData(
      id: serializer.fromJson<int>(json['id']),
      documentId: serializer.fromJson<int>(json['documentId']),
      ordemServicoId: serializer.fromJson<int>(json['ordemServicoId']),
      linkedAt: serializer.fromJson<DateTime>(json['linkedAt']),
      linkedBy: serializer.fromJson<String?>(json['linkedBy']),
      purpose: serializer.fromJson<String?>(json['purpose']),
      approvalStatus: serializer.fromJson<String>(json['approvalStatus']),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'documentId': serializer.toJson<int>(documentId),
      'ordemServicoId': serializer.toJson<int>(ordemServicoId),
      'linkedAt': serializer.toJson<DateTime>(linkedAt),
      'linkedBy': serializer.toJson<String?>(linkedBy),
      'purpose': serializer.toJson<String?>(purpose),
      'approvalStatus': serializer.toJson<String>(approvalStatus),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  DocumentOsLinkTableData copyWith(
          {int? id,
          int? documentId,
          int? ordemServicoId,
          DateTime? linkedAt,
          Value<String?> linkedBy = const Value.absent(),
          Value<String?> purpose = const Value.absent(),
          String? approvalStatus,
          Value<String?> notes = const Value.absent()}) =>
      DocumentOsLinkTableData(
        id: id ?? this.id,
        documentId: documentId ?? this.documentId,
        ordemServicoId: ordemServicoId ?? this.ordemServicoId,
        linkedAt: linkedAt ?? this.linkedAt,
        linkedBy: linkedBy.present ? linkedBy.value : this.linkedBy,
        purpose: purpose.present ? purpose.value : this.purpose,
        approvalStatus: approvalStatus ?? this.approvalStatus,
        notes: notes.present ? notes.value : this.notes,
      );
  DocumentOsLinkTableData copyWithCompanion(DocumentOsLinkTableCompanion data) {
    return DocumentOsLinkTableData(
      id: data.id.present ? data.id.value : this.id,
      documentId:
          data.documentId.present ? data.documentId.value : this.documentId,
      ordemServicoId: data.ordemServicoId.present
          ? data.ordemServicoId.value
          : this.ordemServicoId,
      linkedAt: data.linkedAt.present ? data.linkedAt.value : this.linkedAt,
      linkedBy: data.linkedBy.present ? data.linkedBy.value : this.linkedBy,
      purpose: data.purpose.present ? data.purpose.value : this.purpose,
      approvalStatus: data.approvalStatus.present
          ? data.approvalStatus.value
          : this.approvalStatus,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DocumentOsLinkTableData(')
          ..write('id: $id, ')
          ..write('documentId: $documentId, ')
          ..write('ordemServicoId: $ordemServicoId, ')
          ..write('linkedAt: $linkedAt, ')
          ..write('linkedBy: $linkedBy, ')
          ..write('purpose: $purpose, ')
          ..write('approvalStatus: $approvalStatus, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, documentId, ordemServicoId, linkedAt,
      linkedBy, purpose, approvalStatus, notes);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DocumentOsLinkTableData &&
          other.id == this.id &&
          other.documentId == this.documentId &&
          other.ordemServicoId == this.ordemServicoId &&
          other.linkedAt == this.linkedAt &&
          other.linkedBy == this.linkedBy &&
          other.purpose == this.purpose &&
          other.approvalStatus == this.approvalStatus &&
          other.notes == this.notes);
}

class DocumentOsLinkTableCompanion
    extends UpdateCompanion<DocumentOsLinkTableData> {
  final Value<int> id;
  final Value<int> documentId;
  final Value<int> ordemServicoId;
  final Value<DateTime> linkedAt;
  final Value<String?> linkedBy;
  final Value<String?> purpose;
  final Value<String> approvalStatus;
  final Value<String?> notes;
  const DocumentOsLinkTableCompanion({
    this.id = const Value.absent(),
    this.documentId = const Value.absent(),
    this.ordemServicoId = const Value.absent(),
    this.linkedAt = const Value.absent(),
    this.linkedBy = const Value.absent(),
    this.purpose = const Value.absent(),
    this.approvalStatus = const Value.absent(),
    this.notes = const Value.absent(),
  });
  DocumentOsLinkTableCompanion.insert({
    this.id = const Value.absent(),
    required int documentId,
    required int ordemServicoId,
    this.linkedAt = const Value.absent(),
    this.linkedBy = const Value.absent(),
    this.purpose = const Value.absent(),
    this.approvalStatus = const Value.absent(),
    this.notes = const Value.absent(),
  })  : documentId = Value(documentId),
        ordemServicoId = Value(ordemServicoId);
  static Insertable<DocumentOsLinkTableData> custom({
    Expression<int>? id,
    Expression<int>? documentId,
    Expression<int>? ordemServicoId,
    Expression<DateTime>? linkedAt,
    Expression<String>? linkedBy,
    Expression<String>? purpose,
    Expression<String>? approvalStatus,
    Expression<String>? notes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (documentId != null) 'document_id': documentId,
      if (ordemServicoId != null) 'ordem_servico_id': ordemServicoId,
      if (linkedAt != null) 'linked_at': linkedAt,
      if (linkedBy != null) 'linked_by': linkedBy,
      if (purpose != null) 'purpose': purpose,
      if (approvalStatus != null) 'approval_status': approvalStatus,
      if (notes != null) 'notes': notes,
    });
  }

  DocumentOsLinkTableCompanion copyWith(
      {Value<int>? id,
      Value<int>? documentId,
      Value<int>? ordemServicoId,
      Value<DateTime>? linkedAt,
      Value<String?>? linkedBy,
      Value<String?>? purpose,
      Value<String>? approvalStatus,
      Value<String?>? notes}) {
    return DocumentOsLinkTableCompanion(
      id: id ?? this.id,
      documentId: documentId ?? this.documentId,
      ordemServicoId: ordemServicoId ?? this.ordemServicoId,
      linkedAt: linkedAt ?? this.linkedAt,
      linkedBy: linkedBy ?? this.linkedBy,
      purpose: purpose ?? this.purpose,
      approvalStatus: approvalStatus ?? this.approvalStatus,
      notes: notes ?? this.notes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (documentId.present) {
      map['document_id'] = Variable<int>(documentId.value);
    }
    if (ordemServicoId.present) {
      map['ordem_servico_id'] = Variable<int>(ordemServicoId.value);
    }
    if (linkedAt.present) {
      map['linked_at'] = Variable<DateTime>(linkedAt.value);
    }
    if (linkedBy.present) {
      map['linked_by'] = Variable<String>(linkedBy.value);
    }
    if (purpose.present) {
      map['purpose'] = Variable<String>(purpose.value);
    }
    if (approvalStatus.present) {
      map['approval_status'] = Variable<String>(approvalStatus.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DocumentOsLinkTableCompanion(')
          ..write('id: $id, ')
          ..write('documentId: $documentId, ')
          ..write('ordemServicoId: $ordemServicoId, ')
          ..write('linkedAt: $linkedAt, ')
          ..write('linkedBy: $linkedBy, ')
          ..write('purpose: $purpose, ')
          ..write('approvalStatus: $approvalStatus, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }
}

class $DocumentSyncQueueTableTable extends DocumentSyncQueueTable
    with TableInfo<$DocumentSyncQueueTableTable, DocumentSyncQueueTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DocumentSyncQueueTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _documentIdMeta =
      const VerificationMeta('documentId');
  @override
  late final GeneratedColumn<int> documentId = GeneratedColumn<int>(
      'document_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES document_table (id)'));
  static const VerificationMeta _operationMeta =
      const VerificationMeta('operation');
  @override
  late final GeneratedColumn<String> operation = GeneratedColumn<String>(
      'operation', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _payloadMeta =
      const VerificationMeta('payload');
  @override
  late final GeneratedColumn<String> payload = GeneratedColumn<String>(
      'payload', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('{}'));
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('PENDING'));
  static const VerificationMeta _attemptCountMeta =
      const VerificationMeta('attemptCount');
  @override
  late final GeneratedColumn<int> attemptCount = GeneratedColumn<int>(
      'attempt_count', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _lastErrorMeta =
      const VerificationMeta('lastError');
  @override
  late final GeneratedColumn<String> lastError = GeneratedColumn<String>(
      'last_error', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _nextAttemptAtMeta =
      const VerificationMeta('nextAttemptAt');
  @override
  late final GeneratedColumn<DateTime> nextAttemptAt =
      GeneratedColumn<DateTime>('next_attempt_at', aliasedName, true,
          type: DriftSqlType.dateTime, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        documentId,
        operation,
        payload,
        status,
        attemptCount,
        lastError,
        createdAt,
        updatedAt,
        nextAttemptAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'document_sync_queue_table';
  @override
  VerificationContext validateIntegrity(
      Insertable<DocumentSyncQueueTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('document_id')) {
      context.handle(
          _documentIdMeta,
          documentId.isAcceptableOrUnknown(
              data['document_id']!, _documentIdMeta));
    } else if (isInserting) {
      context.missing(_documentIdMeta);
    }
    if (data.containsKey('operation')) {
      context.handle(_operationMeta,
          operation.isAcceptableOrUnknown(data['operation']!, _operationMeta));
    } else if (isInserting) {
      context.missing(_operationMeta);
    }
    if (data.containsKey('payload')) {
      context.handle(_payloadMeta,
          payload.isAcceptableOrUnknown(data['payload']!, _payloadMeta));
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    }
    if (data.containsKey('attempt_count')) {
      context.handle(
          _attemptCountMeta,
          attemptCount.isAcceptableOrUnknown(
              data['attempt_count']!, _attemptCountMeta));
    }
    if (data.containsKey('last_error')) {
      context.handle(_lastErrorMeta,
          lastError.isAcceptableOrUnknown(data['last_error']!, _lastErrorMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    if (data.containsKey('next_attempt_at')) {
      context.handle(
          _nextAttemptAtMeta,
          nextAttemptAt.isAcceptableOrUnknown(
              data['next_attempt_at']!, _nextAttemptAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DocumentSyncQueueTableData map(Map<String, dynamic> data,
      {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DocumentSyncQueueTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      documentId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}document_id'])!,
      operation: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}operation'])!,
      payload: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}payload'])!,
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      attemptCount: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}attempt_count'])!,
      lastError: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}last_error']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
      nextAttemptAt: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}next_attempt_at']),
    );
  }

  @override
  $DocumentSyncQueueTableTable createAlias(String alias) {
    return $DocumentSyncQueueTableTable(attachedDatabase, alias);
  }
}

class DocumentSyncQueueTableData extends DataClass
    implements Insertable<DocumentSyncQueueTableData> {
  final int id;
  final int documentId;

  /// UPLOAD (demais operações em etapas futuras).
  final String operation;
  final String payload;

  /// PENDING | RUNNING | ERROR | DONE
  final String status;
  final int attemptCount;
  final String? lastError;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? nextAttemptAt;
  const DocumentSyncQueueTableData(
      {required this.id,
      required this.documentId,
      required this.operation,
      required this.payload,
      required this.status,
      required this.attemptCount,
      this.lastError,
      required this.createdAt,
      required this.updatedAt,
      this.nextAttemptAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['document_id'] = Variable<int>(documentId);
    map['operation'] = Variable<String>(operation);
    map['payload'] = Variable<String>(payload);
    map['status'] = Variable<String>(status);
    map['attempt_count'] = Variable<int>(attemptCount);
    if (!nullToAbsent || lastError != null) {
      map['last_error'] = Variable<String>(lastError);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || nextAttemptAt != null) {
      map['next_attempt_at'] = Variable<DateTime>(nextAttemptAt);
    }
    return map;
  }

  DocumentSyncQueueTableCompanion toCompanion(bool nullToAbsent) {
    return DocumentSyncQueueTableCompanion(
      id: Value(id),
      documentId: Value(documentId),
      operation: Value(operation),
      payload: Value(payload),
      status: Value(status),
      attemptCount: Value(attemptCount),
      lastError: lastError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastError),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      nextAttemptAt: nextAttemptAt == null && nullToAbsent
          ? const Value.absent()
          : Value(nextAttemptAt),
    );
  }

  factory DocumentSyncQueueTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DocumentSyncQueueTableData(
      id: serializer.fromJson<int>(json['id']),
      documentId: serializer.fromJson<int>(json['documentId']),
      operation: serializer.fromJson<String>(json['operation']),
      payload: serializer.fromJson<String>(json['payload']),
      status: serializer.fromJson<String>(json['status']),
      attemptCount: serializer.fromJson<int>(json['attemptCount']),
      lastError: serializer.fromJson<String?>(json['lastError']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      nextAttemptAt: serializer.fromJson<DateTime?>(json['nextAttemptAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'documentId': serializer.toJson<int>(documentId),
      'operation': serializer.toJson<String>(operation),
      'payload': serializer.toJson<String>(payload),
      'status': serializer.toJson<String>(status),
      'attemptCount': serializer.toJson<int>(attemptCount),
      'lastError': serializer.toJson<String?>(lastError),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'nextAttemptAt': serializer.toJson<DateTime?>(nextAttemptAt),
    };
  }

  DocumentSyncQueueTableData copyWith(
          {int? id,
          int? documentId,
          String? operation,
          String? payload,
          String? status,
          int? attemptCount,
          Value<String?> lastError = const Value.absent(),
          DateTime? createdAt,
          DateTime? updatedAt,
          Value<DateTime?> nextAttemptAt = const Value.absent()}) =>
      DocumentSyncQueueTableData(
        id: id ?? this.id,
        documentId: documentId ?? this.documentId,
        operation: operation ?? this.operation,
        payload: payload ?? this.payload,
        status: status ?? this.status,
        attemptCount: attemptCount ?? this.attemptCount,
        lastError: lastError.present ? lastError.value : this.lastError,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        nextAttemptAt:
            nextAttemptAt.present ? nextAttemptAt.value : this.nextAttemptAt,
      );
  DocumentSyncQueueTableData copyWithCompanion(
      DocumentSyncQueueTableCompanion data) {
    return DocumentSyncQueueTableData(
      id: data.id.present ? data.id.value : this.id,
      documentId:
          data.documentId.present ? data.documentId.value : this.documentId,
      operation: data.operation.present ? data.operation.value : this.operation,
      payload: data.payload.present ? data.payload.value : this.payload,
      status: data.status.present ? data.status.value : this.status,
      attemptCount: data.attemptCount.present
          ? data.attemptCount.value
          : this.attemptCount,
      lastError: data.lastError.present ? data.lastError.value : this.lastError,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      nextAttemptAt: data.nextAttemptAt.present
          ? data.nextAttemptAt.value
          : this.nextAttemptAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DocumentSyncQueueTableData(')
          ..write('id: $id, ')
          ..write('documentId: $documentId, ')
          ..write('operation: $operation, ')
          ..write('payload: $payload, ')
          ..write('status: $status, ')
          ..write('attemptCount: $attemptCount, ')
          ..write('lastError: $lastError, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('nextAttemptAt: $nextAttemptAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, documentId, operation, payload, status,
      attemptCount, lastError, createdAt, updatedAt, nextAttemptAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DocumentSyncQueueTableData &&
          other.id == this.id &&
          other.documentId == this.documentId &&
          other.operation == this.operation &&
          other.payload == this.payload &&
          other.status == this.status &&
          other.attemptCount == this.attemptCount &&
          other.lastError == this.lastError &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.nextAttemptAt == this.nextAttemptAt);
}

class DocumentSyncQueueTableCompanion
    extends UpdateCompanion<DocumentSyncQueueTableData> {
  final Value<int> id;
  final Value<int> documentId;
  final Value<String> operation;
  final Value<String> payload;
  final Value<String> status;
  final Value<int> attemptCount;
  final Value<String?> lastError;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> nextAttemptAt;
  const DocumentSyncQueueTableCompanion({
    this.id = const Value.absent(),
    this.documentId = const Value.absent(),
    this.operation = const Value.absent(),
    this.payload = const Value.absent(),
    this.status = const Value.absent(),
    this.attemptCount = const Value.absent(),
    this.lastError = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.nextAttemptAt = const Value.absent(),
  });
  DocumentSyncQueueTableCompanion.insert({
    this.id = const Value.absent(),
    required int documentId,
    required String operation,
    this.payload = const Value.absent(),
    this.status = const Value.absent(),
    this.attemptCount = const Value.absent(),
    this.lastError = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.nextAttemptAt = const Value.absent(),
  })  : documentId = Value(documentId),
        operation = Value(operation);
  static Insertable<DocumentSyncQueueTableData> custom({
    Expression<int>? id,
    Expression<int>? documentId,
    Expression<String>? operation,
    Expression<String>? payload,
    Expression<String>? status,
    Expression<int>? attemptCount,
    Expression<String>? lastError,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? nextAttemptAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (documentId != null) 'document_id': documentId,
      if (operation != null) 'operation': operation,
      if (payload != null) 'payload': payload,
      if (status != null) 'status': status,
      if (attemptCount != null) 'attempt_count': attemptCount,
      if (lastError != null) 'last_error': lastError,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (nextAttemptAt != null) 'next_attempt_at': nextAttemptAt,
    });
  }

  DocumentSyncQueueTableCompanion copyWith(
      {Value<int>? id,
      Value<int>? documentId,
      Value<String>? operation,
      Value<String>? payload,
      Value<String>? status,
      Value<int>? attemptCount,
      Value<String?>? lastError,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<DateTime?>? nextAttemptAt}) {
    return DocumentSyncQueueTableCompanion(
      id: id ?? this.id,
      documentId: documentId ?? this.documentId,
      operation: operation ?? this.operation,
      payload: payload ?? this.payload,
      status: status ?? this.status,
      attemptCount: attemptCount ?? this.attemptCount,
      lastError: lastError ?? this.lastError,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      nextAttemptAt: nextAttemptAt ?? this.nextAttemptAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (documentId.present) {
      map['document_id'] = Variable<int>(documentId.value);
    }
    if (operation.present) {
      map['operation'] = Variable<String>(operation.value);
    }
    if (payload.present) {
      map['payload'] = Variable<String>(payload.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (attemptCount.present) {
      map['attempt_count'] = Variable<int>(attemptCount.value);
    }
    if (lastError.present) {
      map['last_error'] = Variable<String>(lastError.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (nextAttemptAt.present) {
      map['next_attempt_at'] = Variable<DateTime>(nextAttemptAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DocumentSyncQueueTableCompanion(')
          ..write('id: $id, ')
          ..write('documentId: $documentId, ')
          ..write('operation: $operation, ')
          ..write('payload: $payload, ')
          ..write('status: $status, ')
          ..write('attemptCount: $attemptCount, ')
          ..write('lastError: $lastError, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('nextAttemptAt: $nextAttemptAt')
          ..write(')'))
        .toString();
  }
}

class $DocumentEventTableTable extends DocumentEventTable
    with TableInfo<$DocumentEventTableTable, DocumentEventTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DocumentEventTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _documentIdMeta =
      const VerificationMeta('documentId');
  @override
  late final GeneratedColumn<int> documentId = GeneratedColumn<int>(
      'document_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _ordemServicoIdMeta =
      const VerificationMeta('ordemServicoId');
  @override
  late final GeneratedColumn<int> ordemServicoId = GeneratedColumn<int>(
      'ordem_servico_id', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _eventTypeMeta =
      const VerificationMeta('eventType');
  @override
  late final GeneratedColumn<String> eventType = GeneratedColumn<String>(
      'event_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
      'user_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _detailsMeta =
      const VerificationMeta('details');
  @override
  late final GeneratedColumn<String> details = GeneratedColumn<String>(
      'details', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns =>
      [id, documentId, ordemServicoId, eventType, userId, details, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'document_event_table';
  @override
  VerificationContext validateIntegrity(
      Insertable<DocumentEventTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('document_id')) {
      context.handle(
          _documentIdMeta,
          documentId.isAcceptableOrUnknown(
              data['document_id']!, _documentIdMeta));
    } else if (isInserting) {
      context.missing(_documentIdMeta);
    }
    if (data.containsKey('ordem_servico_id')) {
      context.handle(
          _ordemServicoIdMeta,
          ordemServicoId.isAcceptableOrUnknown(
              data['ordem_servico_id']!, _ordemServicoIdMeta));
    }
    if (data.containsKey('event_type')) {
      context.handle(_eventTypeMeta,
          eventType.isAcceptableOrUnknown(data['event_type']!, _eventTypeMeta));
    } else if (isInserting) {
      context.missing(_eventTypeMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(_userIdMeta,
          userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta));
    }
    if (data.containsKey('details')) {
      context.handle(_detailsMeta,
          details.isAcceptableOrUnknown(data['details']!, _detailsMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DocumentEventTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DocumentEventTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      documentId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}document_id'])!,
      ordemServicoId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}ordem_servico_id']),
      eventType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}event_type'])!,
      userId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}user_id']),
      details: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}details']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $DocumentEventTableTable createAlias(String alias) {
    return $DocumentEventTableTable(attachedDatabase, alias);
  }
}

class DocumentEventTableData extends DataClass
    implements Insertable<DocumentEventTableData> {
  final int id;
  final int documentId;
  final int? ordemServicoId;
  final String eventType;
  final String? userId;

  /// JSON com detalhes. Nunca guardar tokens nem dados sensíveis.
  final String? details;
  final DateTime createdAt;
  const DocumentEventTableData(
      {required this.id,
      required this.documentId,
      this.ordemServicoId,
      required this.eventType,
      this.userId,
      this.details,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['document_id'] = Variable<int>(documentId);
    if (!nullToAbsent || ordemServicoId != null) {
      map['ordem_servico_id'] = Variable<int>(ordemServicoId);
    }
    map['event_type'] = Variable<String>(eventType);
    if (!nullToAbsent || userId != null) {
      map['user_id'] = Variable<String>(userId);
    }
    if (!nullToAbsent || details != null) {
      map['details'] = Variable<String>(details);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  DocumentEventTableCompanion toCompanion(bool nullToAbsent) {
    return DocumentEventTableCompanion(
      id: Value(id),
      documentId: Value(documentId),
      ordemServicoId: ordemServicoId == null && nullToAbsent
          ? const Value.absent()
          : Value(ordemServicoId),
      eventType: Value(eventType),
      userId:
          userId == null && nullToAbsent ? const Value.absent() : Value(userId),
      details: details == null && nullToAbsent
          ? const Value.absent()
          : Value(details),
      createdAt: Value(createdAt),
    );
  }

  factory DocumentEventTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DocumentEventTableData(
      id: serializer.fromJson<int>(json['id']),
      documentId: serializer.fromJson<int>(json['documentId']),
      ordemServicoId: serializer.fromJson<int?>(json['ordemServicoId']),
      eventType: serializer.fromJson<String>(json['eventType']),
      userId: serializer.fromJson<String?>(json['userId']),
      details: serializer.fromJson<String?>(json['details']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'documentId': serializer.toJson<int>(documentId),
      'ordemServicoId': serializer.toJson<int?>(ordemServicoId),
      'eventType': serializer.toJson<String>(eventType),
      'userId': serializer.toJson<String?>(userId),
      'details': serializer.toJson<String?>(details),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  DocumentEventTableData copyWith(
          {int? id,
          int? documentId,
          Value<int?> ordemServicoId = const Value.absent(),
          String? eventType,
          Value<String?> userId = const Value.absent(),
          Value<String?> details = const Value.absent(),
          DateTime? createdAt}) =>
      DocumentEventTableData(
        id: id ?? this.id,
        documentId: documentId ?? this.documentId,
        ordemServicoId:
            ordemServicoId.present ? ordemServicoId.value : this.ordemServicoId,
        eventType: eventType ?? this.eventType,
        userId: userId.present ? userId.value : this.userId,
        details: details.present ? details.value : this.details,
        createdAt: createdAt ?? this.createdAt,
      );
  DocumentEventTableData copyWithCompanion(DocumentEventTableCompanion data) {
    return DocumentEventTableData(
      id: data.id.present ? data.id.value : this.id,
      documentId:
          data.documentId.present ? data.documentId.value : this.documentId,
      ordemServicoId: data.ordemServicoId.present
          ? data.ordemServicoId.value
          : this.ordemServicoId,
      eventType: data.eventType.present ? data.eventType.value : this.eventType,
      userId: data.userId.present ? data.userId.value : this.userId,
      details: data.details.present ? data.details.value : this.details,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DocumentEventTableData(')
          ..write('id: $id, ')
          ..write('documentId: $documentId, ')
          ..write('ordemServicoId: $ordemServicoId, ')
          ..write('eventType: $eventType, ')
          ..write('userId: $userId, ')
          ..write('details: $details, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, documentId, ordemServicoId, eventType, userId, details, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DocumentEventTableData &&
          other.id == this.id &&
          other.documentId == this.documentId &&
          other.ordemServicoId == this.ordemServicoId &&
          other.eventType == this.eventType &&
          other.userId == this.userId &&
          other.details == this.details &&
          other.createdAt == this.createdAt);
}

class DocumentEventTableCompanion
    extends UpdateCompanion<DocumentEventTableData> {
  final Value<int> id;
  final Value<int> documentId;
  final Value<int?> ordemServicoId;
  final Value<String> eventType;
  final Value<String?> userId;
  final Value<String?> details;
  final Value<DateTime> createdAt;
  const DocumentEventTableCompanion({
    this.id = const Value.absent(),
    this.documentId = const Value.absent(),
    this.ordemServicoId = const Value.absent(),
    this.eventType = const Value.absent(),
    this.userId = const Value.absent(),
    this.details = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  DocumentEventTableCompanion.insert({
    this.id = const Value.absent(),
    required int documentId,
    this.ordemServicoId = const Value.absent(),
    required String eventType,
    this.userId = const Value.absent(),
    this.details = const Value.absent(),
    this.createdAt = const Value.absent(),
  })  : documentId = Value(documentId),
        eventType = Value(eventType);
  static Insertable<DocumentEventTableData> custom({
    Expression<int>? id,
    Expression<int>? documentId,
    Expression<int>? ordemServicoId,
    Expression<String>? eventType,
    Expression<String>? userId,
    Expression<String>? details,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (documentId != null) 'document_id': documentId,
      if (ordemServicoId != null) 'ordem_servico_id': ordemServicoId,
      if (eventType != null) 'event_type': eventType,
      if (userId != null) 'user_id': userId,
      if (details != null) 'details': details,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  DocumentEventTableCompanion copyWith(
      {Value<int>? id,
      Value<int>? documentId,
      Value<int?>? ordemServicoId,
      Value<String>? eventType,
      Value<String?>? userId,
      Value<String?>? details,
      Value<DateTime>? createdAt}) {
    return DocumentEventTableCompanion(
      id: id ?? this.id,
      documentId: documentId ?? this.documentId,
      ordemServicoId: ordemServicoId ?? this.ordemServicoId,
      eventType: eventType ?? this.eventType,
      userId: userId ?? this.userId,
      details: details ?? this.details,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (documentId.present) {
      map['document_id'] = Variable<int>(documentId.value);
    }
    if (ordemServicoId.present) {
      map['ordem_servico_id'] = Variable<int>(ordemServicoId.value);
    }
    if (eventType.present) {
      map['event_type'] = Variable<String>(eventType.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (details.present) {
      map['details'] = Variable<String>(details.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DocumentEventTableCompanion(')
          ..write('id: $id, ')
          ..write('documentId: $documentId, ')
          ..write('ordemServicoId: $ordemServicoId, ')
          ..write('eventType: $eventType, ')
          ..write('userId: $userId, ')
          ..write('details: $details, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $FornecedorTableTable fornecedorTable =
      $FornecedorTableTable(this);
  late final $FormatoTableTable formatoTable = $FormatoTableTable(this);
  late final $ViaCoresTableTable viaCoresTable = $ViaCoresTableTable(this);
  late final $PapelTableTable papelTable = $PapelTableTable(this);
  late final $UfTableTable ufTable = $UfTableTable(this);
  late final $ClientesTableTable clientesTable = $ClientesTableTable(this);
  late final $OrdemServicoTableTable ordemServicoTable =
      $OrdemServicoTableTable(this);
  late final $FornecedorOrdemServicoTableTable fornecedorOrdemServicoTable =
      $FornecedorOrdemServicoTableTable(this);
  late final $ViaCoresOrdemServicoTableTable viaCoresOrdemServicoTable =
      $ViaCoresOrdemServicoTableTable(this);
  late final $FaturaTableTable faturaTable = $FaturaTableTable(this);
  late final $ParcelaTableTable parcelaTable = $ParcelaTableTable(this);
  late final $RecebimentoTableTable recebimentoTable =
      $RecebimentoTableTable(this);
  late final $DespesaTableTable despesaTable = $DespesaTableTable(this);
  late final $FormaPagamentoTableTable formaPagamentoTable =
      $FormaPagamentoTableTable(this);
  late final $DocumentFolderTableTable documentFolderTable =
      $DocumentFolderTableTable(this);
  late final $DocumentTableTable documentTable = $DocumentTableTable(this);
  late final $DocumentOsLinkTableTable documentOsLinkTable =
      $DocumentOsLinkTableTable(this);
  late final $DocumentSyncQueueTableTable documentSyncQueueTable =
      $DocumentSyncQueueTableTable(this);
  late final $DocumentEventTableTable documentEventTable =
      $DocumentEventTableTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        fornecedorTable,
        formatoTable,
        viaCoresTable,
        papelTable,
        ufTable,
        clientesTable,
        ordemServicoTable,
        fornecedorOrdemServicoTable,
        viaCoresOrdemServicoTable,
        faturaTable,
        parcelaTable,
        recebimentoTable,
        despesaTable,
        formaPagamentoTable,
        documentFolderTable,
        documentTable,
        documentOsLinkTable,
        documentSyncQueueTable,
        documentEventTable
      ];
}

typedef $$FornecedorTableTableCreateCompanionBuilder = FornecedorTableCompanion
    Function({
  Value<String> id,
  required String nome,
  required String contato,
  required String telefone,
  required String email,
  required String observacao,
  required TipoServico tipoServico,
  Value<int> rowid,
});
typedef $$FornecedorTableTableUpdateCompanionBuilder = FornecedorTableCompanion
    Function({
  Value<String> id,
  Value<String> nome,
  Value<String> contato,
  Value<String> telefone,
  Value<String> email,
  Value<String> observacao,
  Value<TipoServico> tipoServico,
  Value<int> rowid,
});

final class $$FornecedorTableTableReferences extends BaseReferences<
    _$AppDatabase, $FornecedorTableTable, FornecedorTableData> {
  $$FornecedorTableTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$FornecedorOrdemServicoTableTable,
          List<FornecedorOrdemServicoTableData>>
      _fornecedorOrdemServicoTableRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.fornecedorOrdemServicoTable,
              aliasName: $_aliasNameGenerator(db.fornecedorTable.id,
                  db.fornecedorOrdemServicoTable.fornecedorId));

  $$FornecedorOrdemServicoTableTableProcessedTableManager
      get fornecedorOrdemServicoTableRefs {
    final manager = $$FornecedorOrdemServicoTableTableTableManager(
            $_db, $_db.fornecedorOrdemServicoTable)
        .filter(
            (f) => f.fornecedorId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult
        .readTableOrNull(_fornecedorOrdemServicoTableRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$FornecedorTableTableFilterComposer
    extends Composer<_$AppDatabase, $FornecedorTableTable> {
  $$FornecedorTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nome => $composableBuilder(
      column: $table.nome, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get contato => $composableBuilder(
      column: $table.contato, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get telefone => $composableBuilder(
      column: $table.telefone, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get email => $composableBuilder(
      column: $table.email, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get observacao => $composableBuilder(
      column: $table.observacao, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<TipoServico, TipoServico, String>
      get tipoServico => $composableBuilder(
          column: $table.tipoServico,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  Expression<bool> fornecedorOrdemServicoTableRefs(
      Expression<bool> Function(
              $$FornecedorOrdemServicoTableTableFilterComposer f)
          f) {
    final $$FornecedorOrdemServicoTableTableFilterComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.fornecedorOrdemServicoTable,
            getReferencedColumn: (t) => t.fornecedorId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$FornecedorOrdemServicoTableTableFilterComposer(
                  $db: $db,
                  $table: $db.fornecedorOrdemServicoTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }
}

class $$FornecedorTableTableOrderingComposer
    extends Composer<_$AppDatabase, $FornecedorTableTable> {
  $$FornecedorTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nome => $composableBuilder(
      column: $table.nome, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get contato => $composableBuilder(
      column: $table.contato, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get telefone => $composableBuilder(
      column: $table.telefone, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get email => $composableBuilder(
      column: $table.email, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get observacao => $composableBuilder(
      column: $table.observacao, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get tipoServico => $composableBuilder(
      column: $table.tipoServico, builder: (column) => ColumnOrderings(column));
}

class $$FornecedorTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $FornecedorTableTable> {
  $$FornecedorTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nome =>
      $composableBuilder(column: $table.nome, builder: (column) => column);

  GeneratedColumn<String> get contato =>
      $composableBuilder(column: $table.contato, builder: (column) => column);

  GeneratedColumn<String> get telefone =>
      $composableBuilder(column: $table.telefone, builder: (column) => column);

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get observacao => $composableBuilder(
      column: $table.observacao, builder: (column) => column);

  GeneratedColumnWithTypeConverter<TipoServico, String> get tipoServico =>
      $composableBuilder(
          column: $table.tipoServico, builder: (column) => column);

  Expression<T> fornecedorOrdemServicoTableRefs<T extends Object>(
      Expression<T> Function(
              $$FornecedorOrdemServicoTableTableAnnotationComposer a)
          f) {
    final $$FornecedorOrdemServicoTableTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.fornecedorOrdemServicoTable,
            getReferencedColumn: (t) => t.fornecedorId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$FornecedorOrdemServicoTableTableAnnotationComposer(
                  $db: $db,
                  $table: $db.fornecedorOrdemServicoTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }
}

class $$FornecedorTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $FornecedorTableTable,
    FornecedorTableData,
    $$FornecedorTableTableFilterComposer,
    $$FornecedorTableTableOrderingComposer,
    $$FornecedorTableTableAnnotationComposer,
    $$FornecedorTableTableCreateCompanionBuilder,
    $$FornecedorTableTableUpdateCompanionBuilder,
    (FornecedorTableData, $$FornecedorTableTableReferences),
    FornecedorTableData,
    PrefetchHooks Function({bool fornecedorOrdemServicoTableRefs})> {
  $$FornecedorTableTableTableManager(
      _$AppDatabase db, $FornecedorTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FornecedorTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FornecedorTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FornecedorTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> nome = const Value.absent(),
            Value<String> contato = const Value.absent(),
            Value<String> telefone = const Value.absent(),
            Value<String> email = const Value.absent(),
            Value<String> observacao = const Value.absent(),
            Value<TipoServico> tipoServico = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              FornecedorTableCompanion(
            id: id,
            nome: nome,
            contato: contato,
            telefone: telefone,
            email: email,
            observacao: observacao,
            tipoServico: tipoServico,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            Value<String> id = const Value.absent(),
            required String nome,
            required String contato,
            required String telefone,
            required String email,
            required String observacao,
            required TipoServico tipoServico,
            Value<int> rowid = const Value.absent(),
          }) =>
              FornecedorTableCompanion.insert(
            id: id,
            nome: nome,
            contato: contato,
            telefone: telefone,
            email: email,
            observacao: observacao,
            tipoServico: tipoServico,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$FornecedorTableTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({fornecedorOrdemServicoTableRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (fornecedorOrdemServicoTableRefs)
                  db.fornecedorOrdemServicoTable
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (fornecedorOrdemServicoTableRefs)
                    await $_getPrefetchedData<
                            FornecedorTableData,
                            $FornecedorTableTable,
                            FornecedorOrdemServicoTableData>(
                        currentTable: table,
                        referencedTable: $$FornecedorTableTableReferences
                            ._fornecedorOrdemServicoTableRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$FornecedorTableTableReferences(db, table, p0)
                                .fornecedorOrdemServicoTableRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.fornecedorId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$FornecedorTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $FornecedorTableTable,
    FornecedorTableData,
    $$FornecedorTableTableFilterComposer,
    $$FornecedorTableTableOrderingComposer,
    $$FornecedorTableTableAnnotationComposer,
    $$FornecedorTableTableCreateCompanionBuilder,
    $$FornecedorTableTableUpdateCompanionBuilder,
    (FornecedorTableData, $$FornecedorTableTableReferences),
    FornecedorTableData,
    PrefetchHooks Function({bool fornecedorOrdemServicoTableRefs})>;
typedef $$FormatoTableTableCreateCompanionBuilder = FormatoTableCompanion
    Function({
  Value<String> id,
  required String descricao,
  Value<int> rowid,
});
typedef $$FormatoTableTableUpdateCompanionBuilder = FormatoTableCompanion
    Function({
  Value<String> id,
  Value<String> descricao,
  Value<int> rowid,
});

final class $$FormatoTableTableReferences extends BaseReferences<_$AppDatabase,
    $FormatoTableTable, FormatoTableData> {
  $$FormatoTableTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$OrdemServicoTableTable,
      List<OrdemServicoTableData>> _ordemServicoTableRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.ordemServicoTable,
          aliasName: $_aliasNameGenerator(
              db.formatoTable.id, db.ordemServicoTable.formatoId));

  $$OrdemServicoTableTableProcessedTableManager get ordemServicoTableRefs {
    final manager = $$OrdemServicoTableTableTableManager(
            $_db, $_db.ordemServicoTable)
        .filter((f) => f.formatoId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_ordemServicoTableRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$FormatoTableTableFilterComposer
    extends Composer<_$AppDatabase, $FormatoTableTable> {
  $$FormatoTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get descricao => $composableBuilder(
      column: $table.descricao, builder: (column) => ColumnFilters(column));

  Expression<bool> ordemServicoTableRefs(
      Expression<bool> Function($$OrdemServicoTableTableFilterComposer f) f) {
    final $$OrdemServicoTableTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.ordemServicoTable,
        getReferencedColumn: (t) => t.formatoId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$OrdemServicoTableTableFilterComposer(
              $db: $db,
              $table: $db.ordemServicoTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$FormatoTableTableOrderingComposer
    extends Composer<_$AppDatabase, $FormatoTableTable> {
  $$FormatoTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get descricao => $composableBuilder(
      column: $table.descricao, builder: (column) => ColumnOrderings(column));
}

class $$FormatoTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $FormatoTableTable> {
  $$FormatoTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get descricao =>
      $composableBuilder(column: $table.descricao, builder: (column) => column);

  Expression<T> ordemServicoTableRefs<T extends Object>(
      Expression<T> Function($$OrdemServicoTableTableAnnotationComposer a) f) {
    final $$OrdemServicoTableTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.ordemServicoTable,
            getReferencedColumn: (t) => t.formatoId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$OrdemServicoTableTableAnnotationComposer(
                  $db: $db,
                  $table: $db.ordemServicoTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }
}

class $$FormatoTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $FormatoTableTable,
    FormatoTableData,
    $$FormatoTableTableFilterComposer,
    $$FormatoTableTableOrderingComposer,
    $$FormatoTableTableAnnotationComposer,
    $$FormatoTableTableCreateCompanionBuilder,
    $$FormatoTableTableUpdateCompanionBuilder,
    (FormatoTableData, $$FormatoTableTableReferences),
    FormatoTableData,
    PrefetchHooks Function({bool ordemServicoTableRefs})> {
  $$FormatoTableTableTableManager(_$AppDatabase db, $FormatoTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FormatoTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FormatoTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FormatoTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> descricao = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              FormatoTableCompanion(
            id: id,
            descricao: descricao,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            Value<String> id = const Value.absent(),
            required String descricao,
            Value<int> rowid = const Value.absent(),
          }) =>
              FormatoTableCompanion.insert(
            id: id,
            descricao: descricao,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$FormatoTableTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({ordemServicoTableRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (ordemServicoTableRefs) db.ordemServicoTable
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (ordemServicoTableRefs)
                    await $_getPrefetchedData<FormatoTableData,
                            $FormatoTableTable, OrdemServicoTableData>(
                        currentTable: table,
                        referencedTable: $$FormatoTableTableReferences
                            ._ordemServicoTableRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$FormatoTableTableReferences(db, table, p0)
                                .ordemServicoTableRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.formatoId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$FormatoTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $FormatoTableTable,
    FormatoTableData,
    $$FormatoTableTableFilterComposer,
    $$FormatoTableTableOrderingComposer,
    $$FormatoTableTableAnnotationComposer,
    $$FormatoTableTableCreateCompanionBuilder,
    $$FormatoTableTableUpdateCompanionBuilder,
    (FormatoTableData, $$FormatoTableTableReferences),
    FormatoTableData,
    PrefetchHooks Function({bool ordemServicoTableRefs})>;
typedef $$ViaCoresTableTableCreateCompanionBuilder = ViaCoresTableCompanion
    Function({
  Value<String> id,
  required String descricao,
  Value<int> rowid,
});
typedef $$ViaCoresTableTableUpdateCompanionBuilder = ViaCoresTableCompanion
    Function({
  Value<String> id,
  Value<String> descricao,
  Value<int> rowid,
});

final class $$ViaCoresTableTableReferences extends BaseReferences<_$AppDatabase,
    $ViaCoresTableTable, ViaCoresTableData> {
  $$ViaCoresTableTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$ViaCoresOrdemServicoTableTable,
      List<ViaCoresOrdemServicoTableData>> _viaCoresOrdemServicoTableRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.viaCoresOrdemServicoTable,
          aliasName: $_aliasNameGenerator(
              db.viaCoresTable.id, db.viaCoresOrdemServicoTable.viaCoresId));

  $$ViaCoresOrdemServicoTableTableProcessedTableManager
      get viaCoresOrdemServicoTableRefs {
    final manager = $$ViaCoresOrdemServicoTableTableTableManager(
            $_db, $_db.viaCoresOrdemServicoTable)
        .filter((f) => f.viaCoresId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult
        .readTableOrNull(_viaCoresOrdemServicoTableRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$ViaCoresTableTableFilterComposer
    extends Composer<_$AppDatabase, $ViaCoresTableTable> {
  $$ViaCoresTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get descricao => $composableBuilder(
      column: $table.descricao, builder: (column) => ColumnFilters(column));

  Expression<bool> viaCoresOrdemServicoTableRefs(
      Expression<bool> Function(
              $$ViaCoresOrdemServicoTableTableFilterComposer f)
          f) {
    final $$ViaCoresOrdemServicoTableTableFilterComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.viaCoresOrdemServicoTable,
            getReferencedColumn: (t) => t.viaCoresId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$ViaCoresOrdemServicoTableTableFilterComposer(
                  $db: $db,
                  $table: $db.viaCoresOrdemServicoTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }
}

class $$ViaCoresTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ViaCoresTableTable> {
  $$ViaCoresTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get descricao => $composableBuilder(
      column: $table.descricao, builder: (column) => ColumnOrderings(column));
}

class $$ViaCoresTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ViaCoresTableTable> {
  $$ViaCoresTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get descricao =>
      $composableBuilder(column: $table.descricao, builder: (column) => column);

  Expression<T> viaCoresOrdemServicoTableRefs<T extends Object>(
      Expression<T> Function(
              $$ViaCoresOrdemServicoTableTableAnnotationComposer a)
          f) {
    final $$ViaCoresOrdemServicoTableTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.viaCoresOrdemServicoTable,
            getReferencedColumn: (t) => t.viaCoresId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$ViaCoresOrdemServicoTableTableAnnotationComposer(
                  $db: $db,
                  $table: $db.viaCoresOrdemServicoTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }
}

class $$ViaCoresTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ViaCoresTableTable,
    ViaCoresTableData,
    $$ViaCoresTableTableFilterComposer,
    $$ViaCoresTableTableOrderingComposer,
    $$ViaCoresTableTableAnnotationComposer,
    $$ViaCoresTableTableCreateCompanionBuilder,
    $$ViaCoresTableTableUpdateCompanionBuilder,
    (ViaCoresTableData, $$ViaCoresTableTableReferences),
    ViaCoresTableData,
    PrefetchHooks Function({bool viaCoresOrdemServicoTableRefs})> {
  $$ViaCoresTableTableTableManager(_$AppDatabase db, $ViaCoresTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ViaCoresTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ViaCoresTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ViaCoresTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> descricao = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ViaCoresTableCompanion(
            id: id,
            descricao: descricao,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            Value<String> id = const Value.absent(),
            required String descricao,
            Value<int> rowid = const Value.absent(),
          }) =>
              ViaCoresTableCompanion.insert(
            id: id,
            descricao: descricao,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$ViaCoresTableTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({viaCoresOrdemServicoTableRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (viaCoresOrdemServicoTableRefs) db.viaCoresOrdemServicoTable
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (viaCoresOrdemServicoTableRefs)
                    await $_getPrefetchedData<ViaCoresTableData,
                            $ViaCoresTableTable, ViaCoresOrdemServicoTableData>(
                        currentTable: table,
                        referencedTable: $$ViaCoresTableTableReferences
                            ._viaCoresOrdemServicoTableRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$ViaCoresTableTableReferences(db, table, p0)
                                .viaCoresOrdemServicoTableRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.viaCoresId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$ViaCoresTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $ViaCoresTableTable,
    ViaCoresTableData,
    $$ViaCoresTableTableFilterComposer,
    $$ViaCoresTableTableOrderingComposer,
    $$ViaCoresTableTableAnnotationComposer,
    $$ViaCoresTableTableCreateCompanionBuilder,
    $$ViaCoresTableTableUpdateCompanionBuilder,
    (ViaCoresTableData, $$ViaCoresTableTableReferences),
    ViaCoresTableData,
    PrefetchHooks Function({bool viaCoresOrdemServicoTableRefs})>;
typedef $$PapelTableTableCreateCompanionBuilder = PapelTableCompanion Function({
  Value<String> id,
  required String descricao,
  required int quantidadePapel,
  Value<int> rowid,
});
typedef $$PapelTableTableUpdateCompanionBuilder = PapelTableCompanion Function({
  Value<String> id,
  Value<String> descricao,
  Value<int> quantidadePapel,
  Value<int> rowid,
});

final class $$PapelTableTableReferences
    extends BaseReferences<_$AppDatabase, $PapelTableTable, PapelTableData> {
  $$PapelTableTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$OrdemServicoTableTable,
      List<OrdemServicoTableData>> _ordemServicoTableRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.ordemServicoTable,
          aliasName: $_aliasNameGenerator(
              db.papelTable.id, db.ordemServicoTable.papelId));

  $$OrdemServicoTableTableProcessedTableManager get ordemServicoTableRefs {
    final manager =
        $$OrdemServicoTableTableTableManager($_db, $_db.ordemServicoTable)
            .filter((f) => f.papelId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_ordemServicoTableRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$PapelTableTableFilterComposer
    extends Composer<_$AppDatabase, $PapelTableTable> {
  $$PapelTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get descricao => $composableBuilder(
      column: $table.descricao, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get quantidadePapel => $composableBuilder(
      column: $table.quantidadePapel,
      builder: (column) => ColumnFilters(column));

  Expression<bool> ordemServicoTableRefs(
      Expression<bool> Function($$OrdemServicoTableTableFilterComposer f) f) {
    final $$OrdemServicoTableTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.ordemServicoTable,
        getReferencedColumn: (t) => t.papelId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$OrdemServicoTableTableFilterComposer(
              $db: $db,
              $table: $db.ordemServicoTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$PapelTableTableOrderingComposer
    extends Composer<_$AppDatabase, $PapelTableTable> {
  $$PapelTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get descricao => $composableBuilder(
      column: $table.descricao, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get quantidadePapel => $composableBuilder(
      column: $table.quantidadePapel,
      builder: (column) => ColumnOrderings(column));
}

class $$PapelTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $PapelTableTable> {
  $$PapelTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get descricao =>
      $composableBuilder(column: $table.descricao, builder: (column) => column);

  GeneratedColumn<int> get quantidadePapel => $composableBuilder(
      column: $table.quantidadePapel, builder: (column) => column);

  Expression<T> ordemServicoTableRefs<T extends Object>(
      Expression<T> Function($$OrdemServicoTableTableAnnotationComposer a) f) {
    final $$OrdemServicoTableTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.ordemServicoTable,
            getReferencedColumn: (t) => t.papelId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$OrdemServicoTableTableAnnotationComposer(
                  $db: $db,
                  $table: $db.ordemServicoTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }
}

class $$PapelTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $PapelTableTable,
    PapelTableData,
    $$PapelTableTableFilterComposer,
    $$PapelTableTableOrderingComposer,
    $$PapelTableTableAnnotationComposer,
    $$PapelTableTableCreateCompanionBuilder,
    $$PapelTableTableUpdateCompanionBuilder,
    (PapelTableData, $$PapelTableTableReferences),
    PapelTableData,
    PrefetchHooks Function({bool ordemServicoTableRefs})> {
  $$PapelTableTableTableManager(_$AppDatabase db, $PapelTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PapelTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PapelTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PapelTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> descricao = const Value.absent(),
            Value<int> quantidadePapel = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              PapelTableCompanion(
            id: id,
            descricao: descricao,
            quantidadePapel: quantidadePapel,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            Value<String> id = const Value.absent(),
            required String descricao,
            required int quantidadePapel,
            Value<int> rowid = const Value.absent(),
          }) =>
              PapelTableCompanion.insert(
            id: id,
            descricao: descricao,
            quantidadePapel: quantidadePapel,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$PapelTableTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({ordemServicoTableRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (ordemServicoTableRefs) db.ordemServicoTable
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (ordemServicoTableRefs)
                    await $_getPrefetchedData<PapelTableData, $PapelTableTable,
                            OrdemServicoTableData>(
                        currentTable: table,
                        referencedTable: $$PapelTableTableReferences
                            ._ordemServicoTableRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$PapelTableTableReferences(db, table, p0)
                                .ordemServicoTableRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.papelId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$PapelTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $PapelTableTable,
    PapelTableData,
    $$PapelTableTableFilterComposer,
    $$PapelTableTableOrderingComposer,
    $$PapelTableTableAnnotationComposer,
    $$PapelTableTableCreateCompanionBuilder,
    $$PapelTableTableUpdateCompanionBuilder,
    (PapelTableData, $$PapelTableTableReferences),
    PapelTableData,
    PrefetchHooks Function({bool ordemServicoTableRefs})>;
typedef $$UfTableTableCreateCompanionBuilder = UfTableCompanion Function({
  Value<String> id,
  required String descricao,
  required String sigla,
  Value<int> rowid,
});
typedef $$UfTableTableUpdateCompanionBuilder = UfTableCompanion Function({
  Value<String> id,
  Value<String> descricao,
  Value<String> sigla,
  Value<int> rowid,
});

class $$UfTableTableFilterComposer
    extends Composer<_$AppDatabase, $UfTableTable> {
  $$UfTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get descricao => $composableBuilder(
      column: $table.descricao, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get sigla => $composableBuilder(
      column: $table.sigla, builder: (column) => ColumnFilters(column));
}

class $$UfTableTableOrderingComposer
    extends Composer<_$AppDatabase, $UfTableTable> {
  $$UfTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get descricao => $composableBuilder(
      column: $table.descricao, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get sigla => $composableBuilder(
      column: $table.sigla, builder: (column) => ColumnOrderings(column));
}

class $$UfTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $UfTableTable> {
  $$UfTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get descricao =>
      $composableBuilder(column: $table.descricao, builder: (column) => column);

  GeneratedColumn<String> get sigla =>
      $composableBuilder(column: $table.sigla, builder: (column) => column);
}

class $$UfTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $UfTableTable,
    UfTableData,
    $$UfTableTableFilterComposer,
    $$UfTableTableOrderingComposer,
    $$UfTableTableAnnotationComposer,
    $$UfTableTableCreateCompanionBuilder,
    $$UfTableTableUpdateCompanionBuilder,
    (UfTableData, BaseReferences<_$AppDatabase, $UfTableTable, UfTableData>),
    UfTableData,
    PrefetchHooks Function()> {
  $$UfTableTableTableManager(_$AppDatabase db, $UfTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UfTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UfTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UfTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> descricao = const Value.absent(),
            Value<String> sigla = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              UfTableCompanion(
            id: id,
            descricao: descricao,
            sigla: sigla,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            Value<String> id = const Value.absent(),
            required String descricao,
            required String sigla,
            Value<int> rowid = const Value.absent(),
          }) =>
              UfTableCompanion.insert(
            id: id,
            descricao: descricao,
            sigla: sigla,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$UfTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $UfTableTable,
    UfTableData,
    $$UfTableTableFilterComposer,
    $$UfTableTableOrderingComposer,
    $$UfTableTableAnnotationComposer,
    $$UfTableTableCreateCompanionBuilder,
    $$UfTableTableUpdateCompanionBuilder,
    (UfTableData, BaseReferences<_$AppDatabase, $UfTableTable, UfTableData>),
    UfTableData,
    PrefetchHooks Function()>;
typedef $$ClientesTableTableCreateCompanionBuilder = ClientesTableCompanion
    Function({
  Value<String> id,
  required String nomeEmpresa,
  required String documento,
  Value<String?> email,
  Value<String?> contato,
  Value<String?> telefone,
  Value<int> rowid,
});
typedef $$ClientesTableTableUpdateCompanionBuilder = ClientesTableCompanion
    Function({
  Value<String> id,
  Value<String> nomeEmpresa,
  Value<String> documento,
  Value<String?> email,
  Value<String?> contato,
  Value<String?> telefone,
  Value<int> rowid,
});

final class $$ClientesTableTableReferences extends BaseReferences<_$AppDatabase,
    $ClientesTableTable, ClientesTableData> {
  $$ClientesTableTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$OrdemServicoTableTable,
      List<OrdemServicoTableData>> _ordemServicoTableRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.ordemServicoTable,
          aliasName: $_aliasNameGenerator(
              db.clientesTable.id, db.ordemServicoTable.clienteId));

  $$OrdemServicoTableTableProcessedTableManager get ordemServicoTableRefs {
    final manager = $$OrdemServicoTableTableTableManager(
            $_db, $_db.ordemServicoTable)
        .filter((f) => f.clienteId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_ordemServicoTableRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$DocumentFolderTableTable,
      List<DocumentFolderTableData>> _documentFolderTableRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.documentFolderTable,
          aliasName: $_aliasNameGenerator(
              db.clientesTable.id, db.documentFolderTable.clienteId));

  $$DocumentFolderTableTableProcessedTableManager get documentFolderTableRefs {
    final manager = $$DocumentFolderTableTableTableManager(
            $_db, $_db.documentFolderTable)
        .filter((f) => f.clienteId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_documentFolderTableRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$DocumentTableTable, List<DocumentTableData>>
      _documentTableRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.documentTable,
              aliasName: $_aliasNameGenerator(
                  db.clientesTable.id, db.documentTable.clienteId));

  $$DocumentTableTableProcessedTableManager get documentTableRefs {
    final manager = $$DocumentTableTableTableManager($_db, $_db.documentTable)
        .filter((f) => f.clienteId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_documentTableRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$ClientesTableTableFilterComposer
    extends Composer<_$AppDatabase, $ClientesTableTable> {
  $$ClientesTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nomeEmpresa => $composableBuilder(
      column: $table.nomeEmpresa, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get documento => $composableBuilder(
      column: $table.documento, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get email => $composableBuilder(
      column: $table.email, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get contato => $composableBuilder(
      column: $table.contato, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get telefone => $composableBuilder(
      column: $table.telefone, builder: (column) => ColumnFilters(column));

  Expression<bool> ordemServicoTableRefs(
      Expression<bool> Function($$OrdemServicoTableTableFilterComposer f) f) {
    final $$OrdemServicoTableTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.ordemServicoTable,
        getReferencedColumn: (t) => t.clienteId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$OrdemServicoTableTableFilterComposer(
              $db: $db,
              $table: $db.ordemServicoTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> documentFolderTableRefs(
      Expression<bool> Function($$DocumentFolderTableTableFilterComposer f) f) {
    final $$DocumentFolderTableTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.documentFolderTable,
        getReferencedColumn: (t) => t.clienteId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DocumentFolderTableTableFilterComposer(
              $db: $db,
              $table: $db.documentFolderTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> documentTableRefs(
      Expression<bool> Function($$DocumentTableTableFilterComposer f) f) {
    final $$DocumentTableTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.documentTable,
        getReferencedColumn: (t) => t.clienteId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DocumentTableTableFilterComposer(
              $db: $db,
              $table: $db.documentTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$ClientesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ClientesTableTable> {
  $$ClientesTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nomeEmpresa => $composableBuilder(
      column: $table.nomeEmpresa, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get documento => $composableBuilder(
      column: $table.documento, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get email => $composableBuilder(
      column: $table.email, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get contato => $composableBuilder(
      column: $table.contato, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get telefone => $composableBuilder(
      column: $table.telefone, builder: (column) => ColumnOrderings(column));
}

class $$ClientesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ClientesTableTable> {
  $$ClientesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nomeEmpresa => $composableBuilder(
      column: $table.nomeEmpresa, builder: (column) => column);

  GeneratedColumn<String> get documento =>
      $composableBuilder(column: $table.documento, builder: (column) => column);

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get contato =>
      $composableBuilder(column: $table.contato, builder: (column) => column);

  GeneratedColumn<String> get telefone =>
      $composableBuilder(column: $table.telefone, builder: (column) => column);

  Expression<T> ordemServicoTableRefs<T extends Object>(
      Expression<T> Function($$OrdemServicoTableTableAnnotationComposer a) f) {
    final $$OrdemServicoTableTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.ordemServicoTable,
            getReferencedColumn: (t) => t.clienteId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$OrdemServicoTableTableAnnotationComposer(
                  $db: $db,
                  $table: $db.ordemServicoTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<T> documentFolderTableRefs<T extends Object>(
      Expression<T> Function($$DocumentFolderTableTableAnnotationComposer a)
          f) {
    final $$DocumentFolderTableTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.documentFolderTable,
            getReferencedColumn: (t) => t.clienteId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$DocumentFolderTableTableAnnotationComposer(
                  $db: $db,
                  $table: $db.documentFolderTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<T> documentTableRefs<T extends Object>(
      Expression<T> Function($$DocumentTableTableAnnotationComposer a) f) {
    final $$DocumentTableTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.documentTable,
        getReferencedColumn: (t) => t.clienteId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DocumentTableTableAnnotationComposer(
              $db: $db,
              $table: $db.documentTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$ClientesTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ClientesTableTable,
    ClientesTableData,
    $$ClientesTableTableFilterComposer,
    $$ClientesTableTableOrderingComposer,
    $$ClientesTableTableAnnotationComposer,
    $$ClientesTableTableCreateCompanionBuilder,
    $$ClientesTableTableUpdateCompanionBuilder,
    (ClientesTableData, $$ClientesTableTableReferences),
    ClientesTableData,
    PrefetchHooks Function(
        {bool ordemServicoTableRefs,
        bool documentFolderTableRefs,
        bool documentTableRefs})> {
  $$ClientesTableTableTableManager(_$AppDatabase db, $ClientesTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ClientesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ClientesTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ClientesTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> nomeEmpresa = const Value.absent(),
            Value<String> documento = const Value.absent(),
            Value<String?> email = const Value.absent(),
            Value<String?> contato = const Value.absent(),
            Value<String?> telefone = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ClientesTableCompanion(
            id: id,
            nomeEmpresa: nomeEmpresa,
            documento: documento,
            email: email,
            contato: contato,
            telefone: telefone,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            Value<String> id = const Value.absent(),
            required String nomeEmpresa,
            required String documento,
            Value<String?> email = const Value.absent(),
            Value<String?> contato = const Value.absent(),
            Value<String?> telefone = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ClientesTableCompanion.insert(
            id: id,
            nomeEmpresa: nomeEmpresa,
            documento: documento,
            email: email,
            contato: contato,
            telefone: telefone,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$ClientesTableTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {ordemServicoTableRefs = false,
              documentFolderTableRefs = false,
              documentTableRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (ordemServicoTableRefs) db.ordemServicoTable,
                if (documentFolderTableRefs) db.documentFolderTable,
                if (documentTableRefs) db.documentTable
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (ordemServicoTableRefs)
                    await $_getPrefetchedData<ClientesTableData,
                            $ClientesTableTable, OrdemServicoTableData>(
                        currentTable: table,
                        referencedTable: $$ClientesTableTableReferences
                            ._ordemServicoTableRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$ClientesTableTableReferences(db, table, p0)
                                .ordemServicoTableRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.clienteId == item.id),
                        typedResults: items),
                  if (documentFolderTableRefs)
                    await $_getPrefetchedData<ClientesTableData,
                            $ClientesTableTable, DocumentFolderTableData>(
                        currentTable: table,
                        referencedTable: $$ClientesTableTableReferences
                            ._documentFolderTableRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$ClientesTableTableReferences(db, table, p0)
                                .documentFolderTableRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.clienteId == item.id),
                        typedResults: items),
                  if (documentTableRefs)
                    await $_getPrefetchedData<ClientesTableData,
                            $ClientesTableTable, DocumentTableData>(
                        currentTable: table,
                        referencedTable: $$ClientesTableTableReferences
                            ._documentTableRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$ClientesTableTableReferences(db, table, p0)
                                .documentTableRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.clienteId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$ClientesTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $ClientesTableTable,
    ClientesTableData,
    $$ClientesTableTableFilterComposer,
    $$ClientesTableTableOrderingComposer,
    $$ClientesTableTableAnnotationComposer,
    $$ClientesTableTableCreateCompanionBuilder,
    $$ClientesTableTableUpdateCompanionBuilder,
    (ClientesTableData, $$ClientesTableTableReferences),
    ClientesTableData,
    PrefetchHooks Function(
        {bool ordemServicoTableRefs,
        bool documentFolderTableRefs,
        bool documentTableRefs})>;
typedef $$OrdemServicoTableTableCreateCompanionBuilder
    = OrdemServicoTableCompanion Function({
  Value<int> id,
  required String clienteId,
  Value<String?> formatoId,
  Value<String?> papelId,
  required String material,
  required String corFrente,
  required String corVerso,
  required int quantidadeFolha,
  Value<bool> possuiNumeracao,
  required int numeracaoInicial,
  required int numeracaoFinal,
  required String observacao,
  Value<double> valorCusto,
  Value<double> valorTotal,
  required String tamanhoImagem,
  Value<DateTime> createdAt,
});
typedef $$OrdemServicoTableTableUpdateCompanionBuilder
    = OrdemServicoTableCompanion Function({
  Value<int> id,
  Value<String> clienteId,
  Value<String?> formatoId,
  Value<String?> papelId,
  Value<String> material,
  Value<String> corFrente,
  Value<String> corVerso,
  Value<int> quantidadeFolha,
  Value<bool> possuiNumeracao,
  Value<int> numeracaoInicial,
  Value<int> numeracaoFinal,
  Value<String> observacao,
  Value<double> valorCusto,
  Value<double> valorTotal,
  Value<String> tamanhoImagem,
  Value<DateTime> createdAt,
});

final class $$OrdemServicoTableTableReferences extends BaseReferences<
    _$AppDatabase, $OrdemServicoTableTable, OrdemServicoTableData> {
  $$OrdemServicoTableTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $ClientesTableTable _clienteIdTable(_$AppDatabase db) =>
      db.clientesTable.createAlias($_aliasNameGenerator(
          db.ordemServicoTable.clienteId, db.clientesTable.id));

  $$ClientesTableTableProcessedTableManager get clienteId {
    final $_column = $_itemColumn<String>('cliente_id')!;

    final manager = $$ClientesTableTableTableManager($_db, $_db.clientesTable)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_clienteIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $FormatoTableTable _formatoIdTable(_$AppDatabase db) =>
      db.formatoTable.createAlias($_aliasNameGenerator(
          db.ordemServicoTable.formatoId, db.formatoTable.id));

  $$FormatoTableTableProcessedTableManager? get formatoId {
    final $_column = $_itemColumn<String>('formato_id');
    if ($_column == null) return null;
    final manager = $$FormatoTableTableTableManager($_db, $_db.formatoTable)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_formatoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $PapelTableTable _papelIdTable(_$AppDatabase db) =>
      db.papelTable.createAlias(
          $_aliasNameGenerator(db.ordemServicoTable.papelId, db.papelTable.id));

  $$PapelTableTableProcessedTableManager? get papelId {
    final $_column = $_itemColumn<String>('papel_id');
    if ($_column == null) return null;
    final manager = $$PapelTableTableTableManager($_db, $_db.papelTable)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_papelIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$FornecedorOrdemServicoTableTable,
          List<FornecedorOrdemServicoTableData>>
      _fornecedorOrdemServicoTableRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.fornecedorOrdemServicoTable,
              aliasName: $_aliasNameGenerator(db.ordemServicoTable.id,
                  db.fornecedorOrdemServicoTable.ordemServicoId));

  $$FornecedorOrdemServicoTableTableProcessedTableManager
      get fornecedorOrdemServicoTableRefs {
    final manager = $$FornecedorOrdemServicoTableTableTableManager(
            $_db, $_db.fornecedorOrdemServicoTable)
        .filter((f) => f.ordemServicoId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult
        .readTableOrNull(_fornecedorOrdemServicoTableRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$ViaCoresOrdemServicoTableTable,
      List<ViaCoresOrdemServicoTableData>> _viaCoresOrdemServicoTableRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.viaCoresOrdemServicoTable,
          aliasName: $_aliasNameGenerator(db.ordemServicoTable.id,
              db.viaCoresOrdemServicoTable.ordemServicoId));

  $$ViaCoresOrdemServicoTableTableProcessedTableManager
      get viaCoresOrdemServicoTableRefs {
    final manager = $$ViaCoresOrdemServicoTableTableTableManager(
            $_db, $_db.viaCoresOrdemServicoTable)
        .filter((f) => f.ordemServicoId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult
        .readTableOrNull(_viaCoresOrdemServicoTableRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$FaturaTableTable, List<FaturaTableData>>
      _faturaTableRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.faturaTable,
              aliasName: $_aliasNameGenerator(
                  db.ordemServicoTable.id, db.faturaTable.ordemServicoId));

  $$FaturaTableTableProcessedTableManager get faturaTableRefs {
    final manager = $$FaturaTableTableTableManager($_db, $_db.faturaTable)
        .filter((f) => f.ordemServicoId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_faturaTableRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$DocumentOsLinkTableTable,
      List<DocumentOsLinkTableData>> _documentOsLinkTableRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.documentOsLinkTable,
          aliasName: $_aliasNameGenerator(
              db.ordemServicoTable.id, db.documentOsLinkTable.ordemServicoId));

  $$DocumentOsLinkTableTableProcessedTableManager get documentOsLinkTableRefs {
    final manager = $$DocumentOsLinkTableTableTableManager(
            $_db, $_db.documentOsLinkTable)
        .filter((f) => f.ordemServicoId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_documentOsLinkTableRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$OrdemServicoTableTableFilterComposer
    extends Composer<_$AppDatabase, $OrdemServicoTableTable> {
  $$OrdemServicoTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get material => $composableBuilder(
      column: $table.material, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get corFrente => $composableBuilder(
      column: $table.corFrente, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get corVerso => $composableBuilder(
      column: $table.corVerso, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get quantidadeFolha => $composableBuilder(
      column: $table.quantidadeFolha,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get possuiNumeracao => $composableBuilder(
      column: $table.possuiNumeracao,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get numeracaoInicial => $composableBuilder(
      column: $table.numeracaoInicial,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get numeracaoFinal => $composableBuilder(
      column: $table.numeracaoFinal,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get observacao => $composableBuilder(
      column: $table.observacao, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get valorCusto => $composableBuilder(
      column: $table.valorCusto, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get valorTotal => $composableBuilder(
      column: $table.valorTotal, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get tamanhoImagem => $composableBuilder(
      column: $table.tamanhoImagem, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  $$ClientesTableTableFilterComposer get clienteId {
    final $$ClientesTableTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.clienteId,
        referencedTable: $db.clientesTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ClientesTableTableFilterComposer(
              $db: $db,
              $table: $db.clientesTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$FormatoTableTableFilterComposer get formatoId {
    final $$FormatoTableTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.formatoId,
        referencedTable: $db.formatoTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FormatoTableTableFilterComposer(
              $db: $db,
              $table: $db.formatoTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$PapelTableTableFilterComposer get papelId {
    final $$PapelTableTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.papelId,
        referencedTable: $db.papelTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PapelTableTableFilterComposer(
              $db: $db,
              $table: $db.papelTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> fornecedorOrdemServicoTableRefs(
      Expression<bool> Function(
              $$FornecedorOrdemServicoTableTableFilterComposer f)
          f) {
    final $$FornecedorOrdemServicoTableTableFilterComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.fornecedorOrdemServicoTable,
            getReferencedColumn: (t) => t.ordemServicoId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$FornecedorOrdemServicoTableTableFilterComposer(
                  $db: $db,
                  $table: $db.fornecedorOrdemServicoTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<bool> viaCoresOrdemServicoTableRefs(
      Expression<bool> Function(
              $$ViaCoresOrdemServicoTableTableFilterComposer f)
          f) {
    final $$ViaCoresOrdemServicoTableTableFilterComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.viaCoresOrdemServicoTable,
            getReferencedColumn: (t) => t.ordemServicoId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$ViaCoresOrdemServicoTableTableFilterComposer(
                  $db: $db,
                  $table: $db.viaCoresOrdemServicoTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<bool> faturaTableRefs(
      Expression<bool> Function($$FaturaTableTableFilterComposer f) f) {
    final $$FaturaTableTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.faturaTable,
        getReferencedColumn: (t) => t.ordemServicoId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FaturaTableTableFilterComposer(
              $db: $db,
              $table: $db.faturaTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> documentOsLinkTableRefs(
      Expression<bool> Function($$DocumentOsLinkTableTableFilterComposer f) f) {
    final $$DocumentOsLinkTableTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.documentOsLinkTable,
        getReferencedColumn: (t) => t.ordemServicoId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DocumentOsLinkTableTableFilterComposer(
              $db: $db,
              $table: $db.documentOsLinkTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$OrdemServicoTableTableOrderingComposer
    extends Composer<_$AppDatabase, $OrdemServicoTableTable> {
  $$OrdemServicoTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get material => $composableBuilder(
      column: $table.material, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get corFrente => $composableBuilder(
      column: $table.corFrente, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get corVerso => $composableBuilder(
      column: $table.corVerso, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get quantidadeFolha => $composableBuilder(
      column: $table.quantidadeFolha,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get possuiNumeracao => $composableBuilder(
      column: $table.possuiNumeracao,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get numeracaoInicial => $composableBuilder(
      column: $table.numeracaoInicial,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get numeracaoFinal => $composableBuilder(
      column: $table.numeracaoFinal,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get observacao => $composableBuilder(
      column: $table.observacao, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get valorCusto => $composableBuilder(
      column: $table.valorCusto, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get valorTotal => $composableBuilder(
      column: $table.valorTotal, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get tamanhoImagem => $composableBuilder(
      column: $table.tamanhoImagem,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  $$ClientesTableTableOrderingComposer get clienteId {
    final $$ClientesTableTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.clienteId,
        referencedTable: $db.clientesTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ClientesTableTableOrderingComposer(
              $db: $db,
              $table: $db.clientesTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$FormatoTableTableOrderingComposer get formatoId {
    final $$FormatoTableTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.formatoId,
        referencedTable: $db.formatoTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FormatoTableTableOrderingComposer(
              $db: $db,
              $table: $db.formatoTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$PapelTableTableOrderingComposer get papelId {
    final $$PapelTableTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.papelId,
        referencedTable: $db.papelTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PapelTableTableOrderingComposer(
              $db: $db,
              $table: $db.papelTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$OrdemServicoTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $OrdemServicoTableTable> {
  $$OrdemServicoTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get material =>
      $composableBuilder(column: $table.material, builder: (column) => column);

  GeneratedColumn<String> get corFrente =>
      $composableBuilder(column: $table.corFrente, builder: (column) => column);

  GeneratedColumn<String> get corVerso =>
      $composableBuilder(column: $table.corVerso, builder: (column) => column);

  GeneratedColumn<int> get quantidadeFolha => $composableBuilder(
      column: $table.quantidadeFolha, builder: (column) => column);

  GeneratedColumn<bool> get possuiNumeracao => $composableBuilder(
      column: $table.possuiNumeracao, builder: (column) => column);

  GeneratedColumn<int> get numeracaoInicial => $composableBuilder(
      column: $table.numeracaoInicial, builder: (column) => column);

  GeneratedColumn<int> get numeracaoFinal => $composableBuilder(
      column: $table.numeracaoFinal, builder: (column) => column);

  GeneratedColumn<String> get observacao => $composableBuilder(
      column: $table.observacao, builder: (column) => column);

  GeneratedColumn<double> get valorCusto => $composableBuilder(
      column: $table.valorCusto, builder: (column) => column);

  GeneratedColumn<double> get valorTotal => $composableBuilder(
      column: $table.valorTotal, builder: (column) => column);

  GeneratedColumn<String> get tamanhoImagem => $composableBuilder(
      column: $table.tamanhoImagem, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$ClientesTableTableAnnotationComposer get clienteId {
    final $$ClientesTableTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.clienteId,
        referencedTable: $db.clientesTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ClientesTableTableAnnotationComposer(
              $db: $db,
              $table: $db.clientesTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$FormatoTableTableAnnotationComposer get formatoId {
    final $$FormatoTableTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.formatoId,
        referencedTable: $db.formatoTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FormatoTableTableAnnotationComposer(
              $db: $db,
              $table: $db.formatoTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$PapelTableTableAnnotationComposer get papelId {
    final $$PapelTableTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.papelId,
        referencedTable: $db.papelTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PapelTableTableAnnotationComposer(
              $db: $db,
              $table: $db.papelTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> fornecedorOrdemServicoTableRefs<T extends Object>(
      Expression<T> Function(
              $$FornecedorOrdemServicoTableTableAnnotationComposer a)
          f) {
    final $$FornecedorOrdemServicoTableTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.fornecedorOrdemServicoTable,
            getReferencedColumn: (t) => t.ordemServicoId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$FornecedorOrdemServicoTableTableAnnotationComposer(
                  $db: $db,
                  $table: $db.fornecedorOrdemServicoTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<T> viaCoresOrdemServicoTableRefs<T extends Object>(
      Expression<T> Function(
              $$ViaCoresOrdemServicoTableTableAnnotationComposer a)
          f) {
    final $$ViaCoresOrdemServicoTableTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.viaCoresOrdemServicoTable,
            getReferencedColumn: (t) => t.ordemServicoId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$ViaCoresOrdemServicoTableTableAnnotationComposer(
                  $db: $db,
                  $table: $db.viaCoresOrdemServicoTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<T> faturaTableRefs<T extends Object>(
      Expression<T> Function($$FaturaTableTableAnnotationComposer a) f) {
    final $$FaturaTableTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.faturaTable,
        getReferencedColumn: (t) => t.ordemServicoId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FaturaTableTableAnnotationComposer(
              $db: $db,
              $table: $db.faturaTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> documentOsLinkTableRefs<T extends Object>(
      Expression<T> Function($$DocumentOsLinkTableTableAnnotationComposer a)
          f) {
    final $$DocumentOsLinkTableTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.documentOsLinkTable,
            getReferencedColumn: (t) => t.ordemServicoId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$DocumentOsLinkTableTableAnnotationComposer(
                  $db: $db,
                  $table: $db.documentOsLinkTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }
}

class $$OrdemServicoTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $OrdemServicoTableTable,
    OrdemServicoTableData,
    $$OrdemServicoTableTableFilterComposer,
    $$OrdemServicoTableTableOrderingComposer,
    $$OrdemServicoTableTableAnnotationComposer,
    $$OrdemServicoTableTableCreateCompanionBuilder,
    $$OrdemServicoTableTableUpdateCompanionBuilder,
    (OrdemServicoTableData, $$OrdemServicoTableTableReferences),
    OrdemServicoTableData,
    PrefetchHooks Function(
        {bool clienteId,
        bool formatoId,
        bool papelId,
        bool fornecedorOrdemServicoTableRefs,
        bool viaCoresOrdemServicoTableRefs,
        bool faturaTableRefs,
        bool documentOsLinkTableRefs})> {
  $$OrdemServicoTableTableTableManager(
      _$AppDatabase db, $OrdemServicoTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OrdemServicoTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OrdemServicoTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OrdemServicoTableTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> clienteId = const Value.absent(),
            Value<String?> formatoId = const Value.absent(),
            Value<String?> papelId = const Value.absent(),
            Value<String> material = const Value.absent(),
            Value<String> corFrente = const Value.absent(),
            Value<String> corVerso = const Value.absent(),
            Value<int> quantidadeFolha = const Value.absent(),
            Value<bool> possuiNumeracao = const Value.absent(),
            Value<int> numeracaoInicial = const Value.absent(),
            Value<int> numeracaoFinal = const Value.absent(),
            Value<String> observacao = const Value.absent(),
            Value<double> valorCusto = const Value.absent(),
            Value<double> valorTotal = const Value.absent(),
            Value<String> tamanhoImagem = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              OrdemServicoTableCompanion(
            id: id,
            clienteId: clienteId,
            formatoId: formatoId,
            papelId: papelId,
            material: material,
            corFrente: corFrente,
            corVerso: corVerso,
            quantidadeFolha: quantidadeFolha,
            possuiNumeracao: possuiNumeracao,
            numeracaoInicial: numeracaoInicial,
            numeracaoFinal: numeracaoFinal,
            observacao: observacao,
            valorCusto: valorCusto,
            valorTotal: valorTotal,
            tamanhoImagem: tamanhoImagem,
            createdAt: createdAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String clienteId,
            Value<String?> formatoId = const Value.absent(),
            Value<String?> papelId = const Value.absent(),
            required String material,
            required String corFrente,
            required String corVerso,
            required int quantidadeFolha,
            Value<bool> possuiNumeracao = const Value.absent(),
            required int numeracaoInicial,
            required int numeracaoFinal,
            required String observacao,
            Value<double> valorCusto = const Value.absent(),
            Value<double> valorTotal = const Value.absent(),
            required String tamanhoImagem,
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              OrdemServicoTableCompanion.insert(
            id: id,
            clienteId: clienteId,
            formatoId: formatoId,
            papelId: papelId,
            material: material,
            corFrente: corFrente,
            corVerso: corVerso,
            quantidadeFolha: quantidadeFolha,
            possuiNumeracao: possuiNumeracao,
            numeracaoInicial: numeracaoInicial,
            numeracaoFinal: numeracaoFinal,
            observacao: observacao,
            valorCusto: valorCusto,
            valorTotal: valorTotal,
            tamanhoImagem: tamanhoImagem,
            createdAt: createdAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$OrdemServicoTableTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {clienteId = false,
              formatoId = false,
              papelId = false,
              fornecedorOrdemServicoTableRefs = false,
              viaCoresOrdemServicoTableRefs = false,
              faturaTableRefs = false,
              documentOsLinkTableRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (fornecedorOrdemServicoTableRefs)
                  db.fornecedorOrdemServicoTable,
                if (viaCoresOrdemServicoTableRefs) db.viaCoresOrdemServicoTable,
                if (faturaTableRefs) db.faturaTable,
                if (documentOsLinkTableRefs) db.documentOsLinkTable
              ],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (clienteId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.clienteId,
                    referencedTable:
                        $$OrdemServicoTableTableReferences._clienteIdTable(db),
                    referencedColumn: $$OrdemServicoTableTableReferences
                        ._clienteIdTable(db)
                        .id,
                  ) as T;
                }
                if (formatoId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.formatoId,
                    referencedTable:
                        $$OrdemServicoTableTableReferences._formatoIdTable(db),
                    referencedColumn: $$OrdemServicoTableTableReferences
                        ._formatoIdTable(db)
                        .id,
                  ) as T;
                }
                if (papelId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.papelId,
                    referencedTable:
                        $$OrdemServicoTableTableReferences._papelIdTable(db),
                    referencedColumn:
                        $$OrdemServicoTableTableReferences._papelIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (fornecedorOrdemServicoTableRefs)
                    await $_getPrefetchedData<
                            OrdemServicoTableData,
                            $OrdemServicoTableTable,
                            FornecedorOrdemServicoTableData>(
                        currentTable: table,
                        referencedTable: $$OrdemServicoTableTableReferences
                            ._fornecedorOrdemServicoTableRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$OrdemServicoTableTableReferences(db, table, p0)
                                .fornecedorOrdemServicoTableRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.ordemServicoId == item.id),
                        typedResults: items),
                  if (viaCoresOrdemServicoTableRefs)
                    await $_getPrefetchedData<
                            OrdemServicoTableData,
                            $OrdemServicoTableTable,
                            ViaCoresOrdemServicoTableData>(
                        currentTable: table,
                        referencedTable: $$OrdemServicoTableTableReferences
                            ._viaCoresOrdemServicoTableRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$OrdemServicoTableTableReferences(db, table, p0)
                                .viaCoresOrdemServicoTableRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.ordemServicoId == item.id),
                        typedResults: items),
                  if (faturaTableRefs)
                    await $_getPrefetchedData<OrdemServicoTableData,
                            $OrdemServicoTableTable, FaturaTableData>(
                        currentTable: table,
                        referencedTable: $$OrdemServicoTableTableReferences
                            ._faturaTableRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$OrdemServicoTableTableReferences(db, table, p0)
                                .faturaTableRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.ordemServicoId == item.id),
                        typedResults: items),
                  if (documentOsLinkTableRefs)
                    await $_getPrefetchedData<OrdemServicoTableData,
                            $OrdemServicoTableTable, DocumentOsLinkTableData>(
                        currentTable: table,
                        referencedTable: $$OrdemServicoTableTableReferences
                            ._documentOsLinkTableRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$OrdemServicoTableTableReferences(db, table, p0)
                                .documentOsLinkTableRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.ordemServicoId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$OrdemServicoTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $OrdemServicoTableTable,
    OrdemServicoTableData,
    $$OrdemServicoTableTableFilterComposer,
    $$OrdemServicoTableTableOrderingComposer,
    $$OrdemServicoTableTableAnnotationComposer,
    $$OrdemServicoTableTableCreateCompanionBuilder,
    $$OrdemServicoTableTableUpdateCompanionBuilder,
    (OrdemServicoTableData, $$OrdemServicoTableTableReferences),
    OrdemServicoTableData,
    PrefetchHooks Function(
        {bool clienteId,
        bool formatoId,
        bool papelId,
        bool fornecedorOrdemServicoTableRefs,
        bool viaCoresOrdemServicoTableRefs,
        bool faturaTableRefs,
        bool documentOsLinkTableRefs})>;
typedef $$FornecedorOrdemServicoTableTableCreateCompanionBuilder
    = FornecedorOrdemServicoTableCompanion Function({
  Value<String> id,
  required int ordemServicoId,
  required String fornecedorId,
  Value<double> custo,
  Value<int> rowid,
});
typedef $$FornecedorOrdemServicoTableTableUpdateCompanionBuilder
    = FornecedorOrdemServicoTableCompanion Function({
  Value<String> id,
  Value<int> ordemServicoId,
  Value<String> fornecedorId,
  Value<double> custo,
  Value<int> rowid,
});

final class $$FornecedorOrdemServicoTableTableReferences extends BaseReferences<
    _$AppDatabase,
    $FornecedorOrdemServicoTableTable,
    FornecedorOrdemServicoTableData> {
  $$FornecedorOrdemServicoTableTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $OrdemServicoTableTable _ordemServicoIdTable(_$AppDatabase db) =>
      db.ordemServicoTable.createAlias($_aliasNameGenerator(
          db.fornecedorOrdemServicoTable.ordemServicoId,
          db.ordemServicoTable.id));

  $$OrdemServicoTableTableProcessedTableManager get ordemServicoId {
    final $_column = $_itemColumn<int>('ordem_servico_id')!;

    final manager =
        $$OrdemServicoTableTableTableManager($_db, $_db.ordemServicoTable)
            .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_ordemServicoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $FornecedorTableTable _fornecedorIdTable(_$AppDatabase db) =>
      db.fornecedorTable.createAlias($_aliasNameGenerator(
          db.fornecedorOrdemServicoTable.fornecedorId, db.fornecedorTable.id));

  $$FornecedorTableTableProcessedTableManager get fornecedorId {
    final $_column = $_itemColumn<String>('fornecedor_id')!;

    final manager =
        $$FornecedorTableTableTableManager($_db, $_db.fornecedorTable)
            .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_fornecedorIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$FornecedorOrdemServicoTableTableFilterComposer
    extends Composer<_$AppDatabase, $FornecedorOrdemServicoTableTable> {
  $$FornecedorOrdemServicoTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get custo => $composableBuilder(
      column: $table.custo, builder: (column) => ColumnFilters(column));

  $$OrdemServicoTableTableFilterComposer get ordemServicoId {
    final $$OrdemServicoTableTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.ordemServicoId,
        referencedTable: $db.ordemServicoTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$OrdemServicoTableTableFilterComposer(
              $db: $db,
              $table: $db.ordemServicoTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$FornecedorTableTableFilterComposer get fornecedorId {
    final $$FornecedorTableTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.fornecedorId,
        referencedTable: $db.fornecedorTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FornecedorTableTableFilterComposer(
              $db: $db,
              $table: $db.fornecedorTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$FornecedorOrdemServicoTableTableOrderingComposer
    extends Composer<_$AppDatabase, $FornecedorOrdemServicoTableTable> {
  $$FornecedorOrdemServicoTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get custo => $composableBuilder(
      column: $table.custo, builder: (column) => ColumnOrderings(column));

  $$OrdemServicoTableTableOrderingComposer get ordemServicoId {
    final $$OrdemServicoTableTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.ordemServicoId,
        referencedTable: $db.ordemServicoTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$OrdemServicoTableTableOrderingComposer(
              $db: $db,
              $table: $db.ordemServicoTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$FornecedorTableTableOrderingComposer get fornecedorId {
    final $$FornecedorTableTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.fornecedorId,
        referencedTable: $db.fornecedorTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FornecedorTableTableOrderingComposer(
              $db: $db,
              $table: $db.fornecedorTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$FornecedorOrdemServicoTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $FornecedorOrdemServicoTableTable> {
  $$FornecedorOrdemServicoTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get custo =>
      $composableBuilder(column: $table.custo, builder: (column) => column);

  $$OrdemServicoTableTableAnnotationComposer get ordemServicoId {
    final $$OrdemServicoTableTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.ordemServicoId,
            referencedTable: $db.ordemServicoTable,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$OrdemServicoTableTableAnnotationComposer(
                  $db: $db,
                  $table: $db.ordemServicoTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }

  $$FornecedorTableTableAnnotationComposer get fornecedorId {
    final $$FornecedorTableTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.fornecedorId,
        referencedTable: $db.fornecedorTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FornecedorTableTableAnnotationComposer(
              $db: $db,
              $table: $db.fornecedorTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$FornecedorOrdemServicoTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $FornecedorOrdemServicoTableTable,
    FornecedorOrdemServicoTableData,
    $$FornecedorOrdemServicoTableTableFilterComposer,
    $$FornecedorOrdemServicoTableTableOrderingComposer,
    $$FornecedorOrdemServicoTableTableAnnotationComposer,
    $$FornecedorOrdemServicoTableTableCreateCompanionBuilder,
    $$FornecedorOrdemServicoTableTableUpdateCompanionBuilder,
    (
      FornecedorOrdemServicoTableData,
      $$FornecedorOrdemServicoTableTableReferences
    ),
    FornecedorOrdemServicoTableData,
    PrefetchHooks Function({bool ordemServicoId, bool fornecedorId})> {
  $$FornecedorOrdemServicoTableTableTableManager(
      _$AppDatabase db, $FornecedorOrdemServicoTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FornecedorOrdemServicoTableTableFilterComposer(
                  $db: db, $table: table),
          createOrderingComposer: () =>
              $$FornecedorOrdemServicoTableTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FornecedorOrdemServicoTableTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<int> ordemServicoId = const Value.absent(),
            Value<String> fornecedorId = const Value.absent(),
            Value<double> custo = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              FornecedorOrdemServicoTableCompanion(
            id: id,
            ordemServicoId: ordemServicoId,
            fornecedorId: fornecedorId,
            custo: custo,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            Value<String> id = const Value.absent(),
            required int ordemServicoId,
            required String fornecedorId,
            Value<double> custo = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              FornecedorOrdemServicoTableCompanion.insert(
            id: id,
            ordemServicoId: ordemServicoId,
            fornecedorId: fornecedorId,
            custo: custo,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$FornecedorOrdemServicoTableTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {ordemServicoId = false, fornecedorId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (ordemServicoId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.ordemServicoId,
                    referencedTable:
                        $$FornecedorOrdemServicoTableTableReferences
                            ._ordemServicoIdTable(db),
                    referencedColumn:
                        $$FornecedorOrdemServicoTableTableReferences
                            ._ordemServicoIdTable(db)
                            .id,
                  ) as T;
                }
                if (fornecedorId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.fornecedorId,
                    referencedTable:
                        $$FornecedorOrdemServicoTableTableReferences
                            ._fornecedorIdTable(db),
                    referencedColumn:
                        $$FornecedorOrdemServicoTableTableReferences
                            ._fornecedorIdTable(db)
                            .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$FornecedorOrdemServicoTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $FornecedorOrdemServicoTableTable,
    FornecedorOrdemServicoTableData,
    $$FornecedorOrdemServicoTableTableFilterComposer,
    $$FornecedorOrdemServicoTableTableOrderingComposer,
    $$FornecedorOrdemServicoTableTableAnnotationComposer,
    $$FornecedorOrdemServicoTableTableCreateCompanionBuilder,
    $$FornecedorOrdemServicoTableTableUpdateCompanionBuilder,
    (
      FornecedorOrdemServicoTableData,
      $$FornecedorOrdemServicoTableTableReferences
    ),
    FornecedorOrdemServicoTableData,
    PrefetchHooks Function({bool ordemServicoId, bool fornecedorId})>;
typedef $$ViaCoresOrdemServicoTableTableCreateCompanionBuilder
    = ViaCoresOrdemServicoTableCompanion Function({
  Value<String> id,
  required int ordemServicoId,
  required String viaCoresId,
  Value<int> ordem,
  Value<int> rowid,
});
typedef $$ViaCoresOrdemServicoTableTableUpdateCompanionBuilder
    = ViaCoresOrdemServicoTableCompanion Function({
  Value<String> id,
  Value<int> ordemServicoId,
  Value<String> viaCoresId,
  Value<int> ordem,
  Value<int> rowid,
});

final class $$ViaCoresOrdemServicoTableTableReferences extends BaseReferences<
    _$AppDatabase,
    $ViaCoresOrdemServicoTableTable,
    ViaCoresOrdemServicoTableData> {
  $$ViaCoresOrdemServicoTableTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $OrdemServicoTableTable _ordemServicoIdTable(_$AppDatabase db) =>
      db.ordemServicoTable.createAlias($_aliasNameGenerator(
          db.viaCoresOrdemServicoTable.ordemServicoId,
          db.ordemServicoTable.id));

  $$OrdemServicoTableTableProcessedTableManager get ordemServicoId {
    final $_column = $_itemColumn<int>('ordem_servico_id')!;

    final manager =
        $$OrdemServicoTableTableTableManager($_db, $_db.ordemServicoTable)
            .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_ordemServicoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $ViaCoresTableTable _viaCoresIdTable(_$AppDatabase db) =>
      db.viaCoresTable.createAlias($_aliasNameGenerator(
          db.viaCoresOrdemServicoTable.viaCoresId, db.viaCoresTable.id));

  $$ViaCoresTableTableProcessedTableManager get viaCoresId {
    final $_column = $_itemColumn<String>('via_cores_id')!;

    final manager = $$ViaCoresTableTableTableManager($_db, $_db.viaCoresTable)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_viaCoresIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$ViaCoresOrdemServicoTableTableFilterComposer
    extends Composer<_$AppDatabase, $ViaCoresOrdemServicoTableTable> {
  $$ViaCoresOrdemServicoTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get ordem => $composableBuilder(
      column: $table.ordem, builder: (column) => ColumnFilters(column));

  $$OrdemServicoTableTableFilterComposer get ordemServicoId {
    final $$OrdemServicoTableTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.ordemServicoId,
        referencedTable: $db.ordemServicoTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$OrdemServicoTableTableFilterComposer(
              $db: $db,
              $table: $db.ordemServicoTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$ViaCoresTableTableFilterComposer get viaCoresId {
    final $$ViaCoresTableTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.viaCoresId,
        referencedTable: $db.viaCoresTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ViaCoresTableTableFilterComposer(
              $db: $db,
              $table: $db.viaCoresTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ViaCoresOrdemServicoTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ViaCoresOrdemServicoTableTable> {
  $$ViaCoresOrdemServicoTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get ordem => $composableBuilder(
      column: $table.ordem, builder: (column) => ColumnOrderings(column));

  $$OrdemServicoTableTableOrderingComposer get ordemServicoId {
    final $$OrdemServicoTableTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.ordemServicoId,
        referencedTable: $db.ordemServicoTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$OrdemServicoTableTableOrderingComposer(
              $db: $db,
              $table: $db.ordemServicoTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$ViaCoresTableTableOrderingComposer get viaCoresId {
    final $$ViaCoresTableTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.viaCoresId,
        referencedTable: $db.viaCoresTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ViaCoresTableTableOrderingComposer(
              $db: $db,
              $table: $db.viaCoresTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ViaCoresOrdemServicoTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ViaCoresOrdemServicoTableTable> {
  $$ViaCoresOrdemServicoTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get ordem =>
      $composableBuilder(column: $table.ordem, builder: (column) => column);

  $$OrdemServicoTableTableAnnotationComposer get ordemServicoId {
    final $$OrdemServicoTableTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.ordemServicoId,
            referencedTable: $db.ordemServicoTable,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$OrdemServicoTableTableAnnotationComposer(
                  $db: $db,
                  $table: $db.ordemServicoTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }

  $$ViaCoresTableTableAnnotationComposer get viaCoresId {
    final $$ViaCoresTableTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.viaCoresId,
        referencedTable: $db.viaCoresTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ViaCoresTableTableAnnotationComposer(
              $db: $db,
              $table: $db.viaCoresTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ViaCoresOrdemServicoTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ViaCoresOrdemServicoTableTable,
    ViaCoresOrdemServicoTableData,
    $$ViaCoresOrdemServicoTableTableFilterComposer,
    $$ViaCoresOrdemServicoTableTableOrderingComposer,
    $$ViaCoresOrdemServicoTableTableAnnotationComposer,
    $$ViaCoresOrdemServicoTableTableCreateCompanionBuilder,
    $$ViaCoresOrdemServicoTableTableUpdateCompanionBuilder,
    (ViaCoresOrdemServicoTableData, $$ViaCoresOrdemServicoTableTableReferences),
    ViaCoresOrdemServicoTableData,
    PrefetchHooks Function({bool ordemServicoId, bool viaCoresId})> {
  $$ViaCoresOrdemServicoTableTableTableManager(
      _$AppDatabase db, $ViaCoresOrdemServicoTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ViaCoresOrdemServicoTableTableFilterComposer(
                  $db: db, $table: table),
          createOrderingComposer: () =>
              $$ViaCoresOrdemServicoTableTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ViaCoresOrdemServicoTableTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<int> ordemServicoId = const Value.absent(),
            Value<String> viaCoresId = const Value.absent(),
            Value<int> ordem = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ViaCoresOrdemServicoTableCompanion(
            id: id,
            ordemServicoId: ordemServicoId,
            viaCoresId: viaCoresId,
            ordem: ordem,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            Value<String> id = const Value.absent(),
            required int ordemServicoId,
            required String viaCoresId,
            Value<int> ordem = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ViaCoresOrdemServicoTableCompanion.insert(
            id: id,
            ordemServicoId: ordemServicoId,
            viaCoresId: viaCoresId,
            ordem: ordem,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$ViaCoresOrdemServicoTableTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {ordemServicoId = false, viaCoresId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (ordemServicoId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.ordemServicoId,
                    referencedTable: $$ViaCoresOrdemServicoTableTableReferences
                        ._ordemServicoIdTable(db),
                    referencedColumn: $$ViaCoresOrdemServicoTableTableReferences
                        ._ordemServicoIdTable(db)
                        .id,
                  ) as T;
                }
                if (viaCoresId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.viaCoresId,
                    referencedTable: $$ViaCoresOrdemServicoTableTableReferences
                        ._viaCoresIdTable(db),
                    referencedColumn: $$ViaCoresOrdemServicoTableTableReferences
                        ._viaCoresIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$ViaCoresOrdemServicoTableTableProcessedTableManager
    = ProcessedTableManager<
        _$AppDatabase,
        $ViaCoresOrdemServicoTableTable,
        ViaCoresOrdemServicoTableData,
        $$ViaCoresOrdemServicoTableTableFilterComposer,
        $$ViaCoresOrdemServicoTableTableOrderingComposer,
        $$ViaCoresOrdemServicoTableTableAnnotationComposer,
        $$ViaCoresOrdemServicoTableTableCreateCompanionBuilder,
        $$ViaCoresOrdemServicoTableTableUpdateCompanionBuilder,
        (
          ViaCoresOrdemServicoTableData,
          $$ViaCoresOrdemServicoTableTableReferences
        ),
        ViaCoresOrdemServicoTableData,
        PrefetchHooks Function({bool ordemServicoId, bool viaCoresId})>;
typedef $$FaturaTableTableCreateCompanionBuilder = FaturaTableCompanion
    Function({
  Value<int> id,
  Value<int?> ordemServicoId,
  Value<String?> descricao,
  Value<double> valorTotal,
  Value<String> status,
  required DateTime createdAt,
});
typedef $$FaturaTableTableUpdateCompanionBuilder = FaturaTableCompanion
    Function({
  Value<int> id,
  Value<int?> ordemServicoId,
  Value<String?> descricao,
  Value<double> valorTotal,
  Value<String> status,
  Value<DateTime> createdAt,
});

final class $$FaturaTableTableReferences
    extends BaseReferences<_$AppDatabase, $FaturaTableTable, FaturaTableData> {
  $$FaturaTableTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $OrdemServicoTableTable _ordemServicoIdTable(_$AppDatabase db) =>
      db.ordemServicoTable.createAlias($_aliasNameGenerator(
          db.faturaTable.ordemServicoId, db.ordemServicoTable.id));

  $$OrdemServicoTableTableProcessedTableManager? get ordemServicoId {
    final $_column = $_itemColumn<int>('ordem_servico_id');
    if ($_column == null) return null;
    final manager =
        $$OrdemServicoTableTableTableManager($_db, $_db.ordemServicoTable)
            .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_ordemServicoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$ParcelaTableTable, List<ParcelaTableData>>
      _parcelaTableRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.parcelaTable,
              aliasName: $_aliasNameGenerator(
                  db.faturaTable.id, db.parcelaTable.faturaId));

  $$ParcelaTableTableProcessedTableManager get parcelaTableRefs {
    final manager = $$ParcelaTableTableTableManager($_db, $_db.parcelaTable)
        .filter((f) => f.faturaId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_parcelaTableRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$FaturaTableTableFilterComposer
    extends Composer<_$AppDatabase, $FaturaTableTable> {
  $$FaturaTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get descricao => $composableBuilder(
      column: $table.descricao, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get valorTotal => $composableBuilder(
      column: $table.valorTotal, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<DateTime, DateTime, int> get createdAt =>
      $composableBuilder(
          column: $table.createdAt,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  $$OrdemServicoTableTableFilterComposer get ordemServicoId {
    final $$OrdemServicoTableTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.ordemServicoId,
        referencedTable: $db.ordemServicoTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$OrdemServicoTableTableFilterComposer(
              $db: $db,
              $table: $db.ordemServicoTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> parcelaTableRefs(
      Expression<bool> Function($$ParcelaTableTableFilterComposer f) f) {
    final $$ParcelaTableTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.parcelaTable,
        getReferencedColumn: (t) => t.faturaId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ParcelaTableTableFilterComposer(
              $db: $db,
              $table: $db.parcelaTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$FaturaTableTableOrderingComposer
    extends Composer<_$AppDatabase, $FaturaTableTable> {
  $$FaturaTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get descricao => $composableBuilder(
      column: $table.descricao, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get valorTotal => $composableBuilder(
      column: $table.valorTotal, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  $$OrdemServicoTableTableOrderingComposer get ordemServicoId {
    final $$OrdemServicoTableTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.ordemServicoId,
        referencedTable: $db.ordemServicoTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$OrdemServicoTableTableOrderingComposer(
              $db: $db,
              $table: $db.ordemServicoTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$FaturaTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $FaturaTableTable> {
  $$FaturaTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get descricao =>
      $composableBuilder(column: $table.descricao, builder: (column) => column);

  GeneratedColumn<double> get valorTotal => $composableBuilder(
      column: $table.valorTotal, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$OrdemServicoTableTableAnnotationComposer get ordemServicoId {
    final $$OrdemServicoTableTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.ordemServicoId,
            referencedTable: $db.ordemServicoTable,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$OrdemServicoTableTableAnnotationComposer(
                  $db: $db,
                  $table: $db.ordemServicoTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }

  Expression<T> parcelaTableRefs<T extends Object>(
      Expression<T> Function($$ParcelaTableTableAnnotationComposer a) f) {
    final $$ParcelaTableTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.parcelaTable,
        getReferencedColumn: (t) => t.faturaId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ParcelaTableTableAnnotationComposer(
              $db: $db,
              $table: $db.parcelaTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$FaturaTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $FaturaTableTable,
    FaturaTableData,
    $$FaturaTableTableFilterComposer,
    $$FaturaTableTableOrderingComposer,
    $$FaturaTableTableAnnotationComposer,
    $$FaturaTableTableCreateCompanionBuilder,
    $$FaturaTableTableUpdateCompanionBuilder,
    (FaturaTableData, $$FaturaTableTableReferences),
    FaturaTableData,
    PrefetchHooks Function({bool ordemServicoId, bool parcelaTableRefs})> {
  $$FaturaTableTableTableManager(_$AppDatabase db, $FaturaTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FaturaTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FaturaTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FaturaTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int?> ordemServicoId = const Value.absent(),
            Value<String?> descricao = const Value.absent(),
            Value<double> valorTotal = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              FaturaTableCompanion(
            id: id,
            ordemServicoId: ordemServicoId,
            descricao: descricao,
            valorTotal: valorTotal,
            status: status,
            createdAt: createdAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int?> ordemServicoId = const Value.absent(),
            Value<String?> descricao = const Value.absent(),
            Value<double> valorTotal = const Value.absent(),
            Value<String> status = const Value.absent(),
            required DateTime createdAt,
          }) =>
              FaturaTableCompanion.insert(
            id: id,
            ordemServicoId: ordemServicoId,
            descricao: descricao,
            valorTotal: valorTotal,
            status: status,
            createdAt: createdAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$FaturaTableTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {ordemServicoId = false, parcelaTableRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (parcelaTableRefs) db.parcelaTable],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (ordemServicoId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.ordemServicoId,
                    referencedTable:
                        $$FaturaTableTableReferences._ordemServicoIdTable(db),
                    referencedColumn: $$FaturaTableTableReferences
                        ._ordemServicoIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (parcelaTableRefs)
                    await $_getPrefetchedData<FaturaTableData,
                            $FaturaTableTable, ParcelaTableData>(
                        currentTable: table,
                        referencedTable: $$FaturaTableTableReferences
                            ._parcelaTableRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$FaturaTableTableReferences(db, table, p0)
                                .parcelaTableRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.faturaId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$FaturaTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $FaturaTableTable,
    FaturaTableData,
    $$FaturaTableTableFilterComposer,
    $$FaturaTableTableOrderingComposer,
    $$FaturaTableTableAnnotationComposer,
    $$FaturaTableTableCreateCompanionBuilder,
    $$FaturaTableTableUpdateCompanionBuilder,
    (FaturaTableData, $$FaturaTableTableReferences),
    FaturaTableData,
    PrefetchHooks Function({bool ordemServicoId, bool parcelaTableRefs})>;
typedef $$ParcelaTableTableCreateCompanionBuilder = ParcelaTableCompanion
    Function({
  Value<int> id,
  required int faturaId,
  Value<int> numero,
  Value<double> valor,
  Value<DateTime> dataEmissao,
  required DateTime vencimento,
  Value<String> status,
});
typedef $$ParcelaTableTableUpdateCompanionBuilder = ParcelaTableCompanion
    Function({
  Value<int> id,
  Value<int> faturaId,
  Value<int> numero,
  Value<double> valor,
  Value<DateTime> dataEmissao,
  Value<DateTime> vencimento,
  Value<String> status,
});

final class $$ParcelaTableTableReferences extends BaseReferences<_$AppDatabase,
    $ParcelaTableTable, ParcelaTableData> {
  $$ParcelaTableTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $FaturaTableTable _faturaIdTable(_$AppDatabase db) =>
      db.faturaTable.createAlias(
          $_aliasNameGenerator(db.parcelaTable.faturaId, db.faturaTable.id));

  $$FaturaTableTableProcessedTableManager get faturaId {
    final $_column = $_itemColumn<int>('fatura_id')!;

    final manager = $$FaturaTableTableTableManager($_db, $_db.faturaTable)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_faturaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$RecebimentoTableTable, List<RecebimentoTableData>>
      _recebimentoTableRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.recebimentoTable,
              aliasName: $_aliasNameGenerator(
                  db.parcelaTable.id, db.recebimentoTable.parcelaId));

  $$RecebimentoTableTableProcessedTableManager get recebimentoTableRefs {
    final manager =
        $$RecebimentoTableTableTableManager($_db, $_db.recebimentoTable)
            .filter((f) => f.parcelaId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_recebimentoTableRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$ParcelaTableTableFilterComposer
    extends Composer<_$AppDatabase, $ParcelaTableTable> {
  $$ParcelaTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get numero => $composableBuilder(
      column: $table.numero, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get valor => $composableBuilder(
      column: $table.valor, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<DateTime, DateTime, int> get dataEmissao =>
      $composableBuilder(
          column: $table.dataEmissao,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnWithTypeConverterFilters<DateTime, DateTime, int> get vencimento =>
      $composableBuilder(
          column: $table.vencimento,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));

  $$FaturaTableTableFilterComposer get faturaId {
    final $$FaturaTableTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.faturaId,
        referencedTable: $db.faturaTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FaturaTableTableFilterComposer(
              $db: $db,
              $table: $db.faturaTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> recebimentoTableRefs(
      Expression<bool> Function($$RecebimentoTableTableFilterComposer f) f) {
    final $$RecebimentoTableTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.recebimentoTable,
        getReferencedColumn: (t) => t.parcelaId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RecebimentoTableTableFilterComposer(
              $db: $db,
              $table: $db.recebimentoTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$ParcelaTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ParcelaTableTable> {
  $$ParcelaTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get numero => $composableBuilder(
      column: $table.numero, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get valor => $composableBuilder(
      column: $table.valor, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get dataEmissao => $composableBuilder(
      column: $table.dataEmissao, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get vencimento => $composableBuilder(
      column: $table.vencimento, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  $$FaturaTableTableOrderingComposer get faturaId {
    final $$FaturaTableTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.faturaId,
        referencedTable: $db.faturaTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FaturaTableTableOrderingComposer(
              $db: $db,
              $table: $db.faturaTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ParcelaTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ParcelaTableTable> {
  $$ParcelaTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get numero =>
      $composableBuilder(column: $table.numero, builder: (column) => column);

  GeneratedColumn<double> get valor =>
      $composableBuilder(column: $table.valor, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, int> get dataEmissao =>
      $composableBuilder(
          column: $table.dataEmissao, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, int> get vencimento =>
      $composableBuilder(
          column: $table.vencimento, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  $$FaturaTableTableAnnotationComposer get faturaId {
    final $$FaturaTableTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.faturaId,
        referencedTable: $db.faturaTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FaturaTableTableAnnotationComposer(
              $db: $db,
              $table: $db.faturaTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> recebimentoTableRefs<T extends Object>(
      Expression<T> Function($$RecebimentoTableTableAnnotationComposer a) f) {
    final $$RecebimentoTableTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.recebimentoTable,
        getReferencedColumn: (t) => t.parcelaId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RecebimentoTableTableAnnotationComposer(
              $db: $db,
              $table: $db.recebimentoTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$ParcelaTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ParcelaTableTable,
    ParcelaTableData,
    $$ParcelaTableTableFilterComposer,
    $$ParcelaTableTableOrderingComposer,
    $$ParcelaTableTableAnnotationComposer,
    $$ParcelaTableTableCreateCompanionBuilder,
    $$ParcelaTableTableUpdateCompanionBuilder,
    (ParcelaTableData, $$ParcelaTableTableReferences),
    ParcelaTableData,
    PrefetchHooks Function({bool faturaId, bool recebimentoTableRefs})> {
  $$ParcelaTableTableTableManager(_$AppDatabase db, $ParcelaTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ParcelaTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ParcelaTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ParcelaTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> faturaId = const Value.absent(),
            Value<int> numero = const Value.absent(),
            Value<double> valor = const Value.absent(),
            Value<DateTime> dataEmissao = const Value.absent(),
            Value<DateTime> vencimento = const Value.absent(),
            Value<String> status = const Value.absent(),
          }) =>
              ParcelaTableCompanion(
            id: id,
            faturaId: faturaId,
            numero: numero,
            valor: valor,
            dataEmissao: dataEmissao,
            vencimento: vencimento,
            status: status,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int faturaId,
            Value<int> numero = const Value.absent(),
            Value<double> valor = const Value.absent(),
            Value<DateTime> dataEmissao = const Value.absent(),
            required DateTime vencimento,
            Value<String> status = const Value.absent(),
          }) =>
              ParcelaTableCompanion.insert(
            id: id,
            faturaId: faturaId,
            numero: numero,
            valor: valor,
            dataEmissao: dataEmissao,
            vencimento: vencimento,
            status: status,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$ParcelaTableTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {faturaId = false, recebimentoTableRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (recebimentoTableRefs) db.recebimentoTable
              ],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (faturaId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.faturaId,
                    referencedTable:
                        $$ParcelaTableTableReferences._faturaIdTable(db),
                    referencedColumn:
                        $$ParcelaTableTableReferences._faturaIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (recebimentoTableRefs)
                    await $_getPrefetchedData<ParcelaTableData,
                            $ParcelaTableTable, RecebimentoTableData>(
                        currentTable: table,
                        referencedTable: $$ParcelaTableTableReferences
                            ._recebimentoTableRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$ParcelaTableTableReferences(db, table, p0)
                                .recebimentoTableRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.parcelaId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$ParcelaTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $ParcelaTableTable,
    ParcelaTableData,
    $$ParcelaTableTableFilterComposer,
    $$ParcelaTableTableOrderingComposer,
    $$ParcelaTableTableAnnotationComposer,
    $$ParcelaTableTableCreateCompanionBuilder,
    $$ParcelaTableTableUpdateCompanionBuilder,
    (ParcelaTableData, $$ParcelaTableTableReferences),
    ParcelaTableData,
    PrefetchHooks Function({bool faturaId, bool recebimentoTableRefs})>;
typedef $$RecebimentoTableTableCreateCompanionBuilder
    = RecebimentoTableCompanion Function({
  Value<int> id,
  required int parcelaId,
  Value<double> valor,
  required DateTime dataPagamento,
  Value<String?> formaPagamento,
});
typedef $$RecebimentoTableTableUpdateCompanionBuilder
    = RecebimentoTableCompanion Function({
  Value<int> id,
  Value<int> parcelaId,
  Value<double> valor,
  Value<DateTime> dataPagamento,
  Value<String?> formaPagamento,
});

final class $$RecebimentoTableTableReferences extends BaseReferences<
    _$AppDatabase, $RecebimentoTableTable, RecebimentoTableData> {
  $$RecebimentoTableTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $ParcelaTableTable _parcelaIdTable(_$AppDatabase db) =>
      db.parcelaTable.createAlias($_aliasNameGenerator(
          db.recebimentoTable.parcelaId, db.parcelaTable.id));

  $$ParcelaTableTableProcessedTableManager get parcelaId {
    final $_column = $_itemColumn<int>('parcela_id')!;

    final manager = $$ParcelaTableTableTableManager($_db, $_db.parcelaTable)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_parcelaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$RecebimentoTableTableFilterComposer
    extends Composer<_$AppDatabase, $RecebimentoTableTable> {
  $$RecebimentoTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get valor => $composableBuilder(
      column: $table.valor, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<DateTime, DateTime, int> get dataPagamento =>
      $composableBuilder(
          column: $table.dataPagamento,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<String> get formaPagamento => $composableBuilder(
      column: $table.formaPagamento,
      builder: (column) => ColumnFilters(column));

  $$ParcelaTableTableFilterComposer get parcelaId {
    final $$ParcelaTableTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.parcelaId,
        referencedTable: $db.parcelaTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ParcelaTableTableFilterComposer(
              $db: $db,
              $table: $db.parcelaTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$RecebimentoTableTableOrderingComposer
    extends Composer<_$AppDatabase, $RecebimentoTableTable> {
  $$RecebimentoTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get valor => $composableBuilder(
      column: $table.valor, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get dataPagamento => $composableBuilder(
      column: $table.dataPagamento,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get formaPagamento => $composableBuilder(
      column: $table.formaPagamento,
      builder: (column) => ColumnOrderings(column));

  $$ParcelaTableTableOrderingComposer get parcelaId {
    final $$ParcelaTableTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.parcelaId,
        referencedTable: $db.parcelaTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ParcelaTableTableOrderingComposer(
              $db: $db,
              $table: $db.parcelaTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$RecebimentoTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $RecebimentoTableTable> {
  $$RecebimentoTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get valor =>
      $composableBuilder(column: $table.valor, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, int> get dataPagamento =>
      $composableBuilder(
          column: $table.dataPagamento, builder: (column) => column);

  GeneratedColumn<String> get formaPagamento => $composableBuilder(
      column: $table.formaPagamento, builder: (column) => column);

  $$ParcelaTableTableAnnotationComposer get parcelaId {
    final $$ParcelaTableTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.parcelaId,
        referencedTable: $db.parcelaTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ParcelaTableTableAnnotationComposer(
              $db: $db,
              $table: $db.parcelaTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$RecebimentoTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $RecebimentoTableTable,
    RecebimentoTableData,
    $$RecebimentoTableTableFilterComposer,
    $$RecebimentoTableTableOrderingComposer,
    $$RecebimentoTableTableAnnotationComposer,
    $$RecebimentoTableTableCreateCompanionBuilder,
    $$RecebimentoTableTableUpdateCompanionBuilder,
    (RecebimentoTableData, $$RecebimentoTableTableReferences),
    RecebimentoTableData,
    PrefetchHooks Function({bool parcelaId})> {
  $$RecebimentoTableTableTableManager(
      _$AppDatabase db, $RecebimentoTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RecebimentoTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RecebimentoTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RecebimentoTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> parcelaId = const Value.absent(),
            Value<double> valor = const Value.absent(),
            Value<DateTime> dataPagamento = const Value.absent(),
            Value<String?> formaPagamento = const Value.absent(),
          }) =>
              RecebimentoTableCompanion(
            id: id,
            parcelaId: parcelaId,
            valor: valor,
            dataPagamento: dataPagamento,
            formaPagamento: formaPagamento,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int parcelaId,
            Value<double> valor = const Value.absent(),
            required DateTime dataPagamento,
            Value<String?> formaPagamento = const Value.absent(),
          }) =>
              RecebimentoTableCompanion.insert(
            id: id,
            parcelaId: parcelaId,
            valor: valor,
            dataPagamento: dataPagamento,
            formaPagamento: formaPagamento,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$RecebimentoTableTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({parcelaId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (parcelaId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.parcelaId,
                    referencedTable:
                        $$RecebimentoTableTableReferences._parcelaIdTable(db),
                    referencedColumn: $$RecebimentoTableTableReferences
                        ._parcelaIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$RecebimentoTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $RecebimentoTableTable,
    RecebimentoTableData,
    $$RecebimentoTableTableFilterComposer,
    $$RecebimentoTableTableOrderingComposer,
    $$RecebimentoTableTableAnnotationComposer,
    $$RecebimentoTableTableCreateCompanionBuilder,
    $$RecebimentoTableTableUpdateCompanionBuilder,
    (RecebimentoTableData, $$RecebimentoTableTableReferences),
    RecebimentoTableData,
    PrefetchHooks Function({bool parcelaId})>;
typedef $$DespesaTableTableCreateCompanionBuilder = DespesaTableCompanion
    Function({
  Value<int> id,
  required String descricao,
  Value<double> valor,
  required DateTime data,
  Value<String> status,
});
typedef $$DespesaTableTableUpdateCompanionBuilder = DespesaTableCompanion
    Function({
  Value<int> id,
  Value<String> descricao,
  Value<double> valor,
  Value<DateTime> data,
  Value<String> status,
});

class $$DespesaTableTableFilterComposer
    extends Composer<_$AppDatabase, $DespesaTableTable> {
  $$DespesaTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get descricao => $composableBuilder(
      column: $table.descricao, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get valor => $composableBuilder(
      column: $table.valor, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<DateTime, DateTime, int> get data =>
      $composableBuilder(
          column: $table.data,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));
}

class $$DespesaTableTableOrderingComposer
    extends Composer<_$AppDatabase, $DespesaTableTable> {
  $$DespesaTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get descricao => $composableBuilder(
      column: $table.descricao, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get valor => $composableBuilder(
      column: $table.valor, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get data => $composableBuilder(
      column: $table.data, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));
}

class $$DespesaTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $DespesaTableTable> {
  $$DespesaTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get descricao =>
      $composableBuilder(column: $table.descricao, builder: (column) => column);

  GeneratedColumn<double> get valor =>
      $composableBuilder(column: $table.valor, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, int> get data =>
      $composableBuilder(column: $table.data, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);
}

class $$DespesaTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $DespesaTableTable,
    DespesaTableData,
    $$DespesaTableTableFilterComposer,
    $$DespesaTableTableOrderingComposer,
    $$DespesaTableTableAnnotationComposer,
    $$DespesaTableTableCreateCompanionBuilder,
    $$DespesaTableTableUpdateCompanionBuilder,
    (
      DespesaTableData,
      BaseReferences<_$AppDatabase, $DespesaTableTable, DespesaTableData>
    ),
    DespesaTableData,
    PrefetchHooks Function()> {
  $$DespesaTableTableTableManager(_$AppDatabase db, $DespesaTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DespesaTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DespesaTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DespesaTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> descricao = const Value.absent(),
            Value<double> valor = const Value.absent(),
            Value<DateTime> data = const Value.absent(),
            Value<String> status = const Value.absent(),
          }) =>
              DespesaTableCompanion(
            id: id,
            descricao: descricao,
            valor: valor,
            data: data,
            status: status,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String descricao,
            Value<double> valor = const Value.absent(),
            required DateTime data,
            Value<String> status = const Value.absent(),
          }) =>
              DespesaTableCompanion.insert(
            id: id,
            descricao: descricao,
            valor: valor,
            data: data,
            status: status,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$DespesaTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $DespesaTableTable,
    DespesaTableData,
    $$DespesaTableTableFilterComposer,
    $$DespesaTableTableOrderingComposer,
    $$DespesaTableTableAnnotationComposer,
    $$DespesaTableTableCreateCompanionBuilder,
    $$DespesaTableTableUpdateCompanionBuilder,
    (
      DespesaTableData,
      BaseReferences<_$AppDatabase, $DespesaTableTable, DespesaTableData>
    ),
    DespesaTableData,
    PrefetchHooks Function()>;
typedef $$FormaPagamentoTableTableCreateCompanionBuilder
    = FormaPagamentoTableCompanion Function({
  required String id,
  required String descricao,
  Value<int> rowid,
});
typedef $$FormaPagamentoTableTableUpdateCompanionBuilder
    = FormaPagamentoTableCompanion Function({
  Value<String> id,
  Value<String> descricao,
  Value<int> rowid,
});

class $$FormaPagamentoTableTableFilterComposer
    extends Composer<_$AppDatabase, $FormaPagamentoTableTable> {
  $$FormaPagamentoTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get descricao => $composableBuilder(
      column: $table.descricao, builder: (column) => ColumnFilters(column));
}

class $$FormaPagamentoTableTableOrderingComposer
    extends Composer<_$AppDatabase, $FormaPagamentoTableTable> {
  $$FormaPagamentoTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get descricao => $composableBuilder(
      column: $table.descricao, builder: (column) => ColumnOrderings(column));
}

class $$FormaPagamentoTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $FormaPagamentoTableTable> {
  $$FormaPagamentoTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get descricao =>
      $composableBuilder(column: $table.descricao, builder: (column) => column);
}

class $$FormaPagamentoTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $FormaPagamentoTableTable,
    FormaPagamentoTableData,
    $$FormaPagamentoTableTableFilterComposer,
    $$FormaPagamentoTableTableOrderingComposer,
    $$FormaPagamentoTableTableAnnotationComposer,
    $$FormaPagamentoTableTableCreateCompanionBuilder,
    $$FormaPagamentoTableTableUpdateCompanionBuilder,
    (
      FormaPagamentoTableData,
      BaseReferences<_$AppDatabase, $FormaPagamentoTableTable,
          FormaPagamentoTableData>
    ),
    FormaPagamentoTableData,
    PrefetchHooks Function()> {
  $$FormaPagamentoTableTableTableManager(
      _$AppDatabase db, $FormaPagamentoTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FormaPagamentoTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FormaPagamentoTableTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FormaPagamentoTableTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> descricao = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              FormaPagamentoTableCompanion(
            id: id,
            descricao: descricao,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String descricao,
            Value<int> rowid = const Value.absent(),
          }) =>
              FormaPagamentoTableCompanion.insert(
            id: id,
            descricao: descricao,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$FormaPagamentoTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $FormaPagamentoTableTable,
    FormaPagamentoTableData,
    $$FormaPagamentoTableTableFilterComposer,
    $$FormaPagamentoTableTableOrderingComposer,
    $$FormaPagamentoTableTableAnnotationComposer,
    $$FormaPagamentoTableTableCreateCompanionBuilder,
    $$FormaPagamentoTableTableUpdateCompanionBuilder,
    (
      FormaPagamentoTableData,
      BaseReferences<_$AppDatabase, $FormaPagamentoTableTable,
          FormaPagamentoTableData>
    ),
    FormaPagamentoTableData,
    PrefetchHooks Function()>;
typedef $$DocumentFolderTableTableCreateCompanionBuilder
    = DocumentFolderTableCompanion Function({
  Value<int> id,
  required String clienteId,
  required String accountEmail,
  Value<String?> driveFolderId,
  required String folderName,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<String> syncStatus,
});
typedef $$DocumentFolderTableTableUpdateCompanionBuilder
    = DocumentFolderTableCompanion Function({
  Value<int> id,
  Value<String> clienteId,
  Value<String> accountEmail,
  Value<String?> driveFolderId,
  Value<String> folderName,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<String> syncStatus,
});

final class $$DocumentFolderTableTableReferences extends BaseReferences<
    _$AppDatabase, $DocumentFolderTableTable, DocumentFolderTableData> {
  $$DocumentFolderTableTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $ClientesTableTable _clienteIdTable(_$AppDatabase db) =>
      db.clientesTable.createAlias($_aliasNameGenerator(
          db.documentFolderTable.clienteId, db.clientesTable.id));

  $$ClientesTableTableProcessedTableManager get clienteId {
    final $_column = $_itemColumn<String>('cliente_id')!;

    final manager = $$ClientesTableTableTableManager($_db, $_db.clientesTable)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_clienteIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$DocumentTableTable, List<DocumentTableData>>
      _documentTableRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.documentTable,
              aliasName: $_aliasNameGenerator(
                  db.documentFolderTable.id, db.documentTable.folderId));

  $$DocumentTableTableProcessedTableManager get documentTableRefs {
    final manager = $$DocumentTableTableTableManager($_db, $_db.documentTable)
        .filter((f) => f.folderId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_documentTableRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$DocumentFolderTableTableFilterComposer
    extends Composer<_$AppDatabase, $DocumentFolderTableTable> {
  $$DocumentFolderTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get accountEmail => $composableBuilder(
      column: $table.accountEmail, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get driveFolderId => $composableBuilder(
      column: $table.driveFolderId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get folderName => $composableBuilder(
      column: $table.folderName, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnFilters(column));

  $$ClientesTableTableFilterComposer get clienteId {
    final $$ClientesTableTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.clienteId,
        referencedTable: $db.clientesTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ClientesTableTableFilterComposer(
              $db: $db,
              $table: $db.clientesTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> documentTableRefs(
      Expression<bool> Function($$DocumentTableTableFilterComposer f) f) {
    final $$DocumentTableTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.documentTable,
        getReferencedColumn: (t) => t.folderId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DocumentTableTableFilterComposer(
              $db: $db,
              $table: $db.documentTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$DocumentFolderTableTableOrderingComposer
    extends Composer<_$AppDatabase, $DocumentFolderTableTable> {
  $$DocumentFolderTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get accountEmail => $composableBuilder(
      column: $table.accountEmail,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get driveFolderId => $composableBuilder(
      column: $table.driveFolderId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get folderName => $composableBuilder(
      column: $table.folderName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnOrderings(column));

  $$ClientesTableTableOrderingComposer get clienteId {
    final $$ClientesTableTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.clienteId,
        referencedTable: $db.clientesTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ClientesTableTableOrderingComposer(
              $db: $db,
              $table: $db.clientesTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$DocumentFolderTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $DocumentFolderTableTable> {
  $$DocumentFolderTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get accountEmail => $composableBuilder(
      column: $table.accountEmail, builder: (column) => column);

  GeneratedColumn<String> get driveFolderId => $composableBuilder(
      column: $table.driveFolderId, builder: (column) => column);

  GeneratedColumn<String> get folderName => $composableBuilder(
      column: $table.folderName, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => column);

  $$ClientesTableTableAnnotationComposer get clienteId {
    final $$ClientesTableTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.clienteId,
        referencedTable: $db.clientesTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ClientesTableTableAnnotationComposer(
              $db: $db,
              $table: $db.clientesTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> documentTableRefs<T extends Object>(
      Expression<T> Function($$DocumentTableTableAnnotationComposer a) f) {
    final $$DocumentTableTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.documentTable,
        getReferencedColumn: (t) => t.folderId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DocumentTableTableAnnotationComposer(
              $db: $db,
              $table: $db.documentTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$DocumentFolderTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $DocumentFolderTableTable,
    DocumentFolderTableData,
    $$DocumentFolderTableTableFilterComposer,
    $$DocumentFolderTableTableOrderingComposer,
    $$DocumentFolderTableTableAnnotationComposer,
    $$DocumentFolderTableTableCreateCompanionBuilder,
    $$DocumentFolderTableTableUpdateCompanionBuilder,
    (DocumentFolderTableData, $$DocumentFolderTableTableReferences),
    DocumentFolderTableData,
    PrefetchHooks Function({bool clienteId, bool documentTableRefs})> {
  $$DocumentFolderTableTableTableManager(
      _$AppDatabase db, $DocumentFolderTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DocumentFolderTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DocumentFolderTableTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DocumentFolderTableTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> clienteId = const Value.absent(),
            Value<String> accountEmail = const Value.absent(),
            Value<String?> driveFolderId = const Value.absent(),
            Value<String> folderName = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
          }) =>
              DocumentFolderTableCompanion(
            id: id,
            clienteId: clienteId,
            accountEmail: accountEmail,
            driveFolderId: driveFolderId,
            folderName: folderName,
            createdAt: createdAt,
            updatedAt: updatedAt,
            syncStatus: syncStatus,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String clienteId,
            required String accountEmail,
            Value<String?> driveFolderId = const Value.absent(),
            required String folderName,
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
          }) =>
              DocumentFolderTableCompanion.insert(
            id: id,
            clienteId: clienteId,
            accountEmail: accountEmail,
            driveFolderId: driveFolderId,
            folderName: folderName,
            createdAt: createdAt,
            updatedAt: updatedAt,
            syncStatus: syncStatus,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$DocumentFolderTableTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {clienteId = false, documentTableRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (documentTableRefs) db.documentTable
              ],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (clienteId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.clienteId,
                    referencedTable: $$DocumentFolderTableTableReferences
                        ._clienteIdTable(db),
                    referencedColumn: $$DocumentFolderTableTableReferences
                        ._clienteIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (documentTableRefs)
                    await $_getPrefetchedData<DocumentFolderTableData,
                            $DocumentFolderTableTable, DocumentTableData>(
                        currentTable: table,
                        referencedTable: $$DocumentFolderTableTableReferences
                            ._documentTableRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$DocumentFolderTableTableReferences(db, table, p0)
                                .documentTableRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.folderId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$DocumentFolderTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $DocumentFolderTableTable,
    DocumentFolderTableData,
    $$DocumentFolderTableTableFilterComposer,
    $$DocumentFolderTableTableOrderingComposer,
    $$DocumentFolderTableTableAnnotationComposer,
    $$DocumentFolderTableTableCreateCompanionBuilder,
    $$DocumentFolderTableTableUpdateCompanionBuilder,
    (DocumentFolderTableData, $$DocumentFolderTableTableReferences),
    DocumentFolderTableData,
    PrefetchHooks Function({bool clienteId, bool documentTableRefs})>;
typedef $$DocumentTableTableCreateCompanionBuilder = DocumentTableCompanion
    Function({
  Value<int> id,
  required String remoteKey,
  required String clienteId,
  Value<int?> folderId,
  Value<String?> driveFileId,
  required String originalName,
  required String storedName,
  Value<String?> extension,
  required String mimeType,
  required int fileSize,
  Value<String?> sha256,
  Value<String> sourceType,
  Value<String?> documentType,
  Value<String?> createdBy,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<DateTime?> deletedAt,
  Value<String> syncStatus,
  Value<DateTime?> lastSyncedAt,
  Value<String?> localPath,
});
typedef $$DocumentTableTableUpdateCompanionBuilder = DocumentTableCompanion
    Function({
  Value<int> id,
  Value<String> remoteKey,
  Value<String> clienteId,
  Value<int?> folderId,
  Value<String?> driveFileId,
  Value<String> originalName,
  Value<String> storedName,
  Value<String?> extension,
  Value<String> mimeType,
  Value<int> fileSize,
  Value<String?> sha256,
  Value<String> sourceType,
  Value<String?> documentType,
  Value<String?> createdBy,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<DateTime?> deletedAt,
  Value<String> syncStatus,
  Value<DateTime?> lastSyncedAt,
  Value<String?> localPath,
});

final class $$DocumentTableTableReferences extends BaseReferences<_$AppDatabase,
    $DocumentTableTable, DocumentTableData> {
  $$DocumentTableTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $ClientesTableTable _clienteIdTable(_$AppDatabase db) =>
      db.clientesTable.createAlias($_aliasNameGenerator(
          db.documentTable.clienteId, db.clientesTable.id));

  $$ClientesTableTableProcessedTableManager get clienteId {
    final $_column = $_itemColumn<String>('cliente_id')!;

    final manager = $$ClientesTableTableTableManager($_db, $_db.clientesTable)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_clienteIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $DocumentFolderTableTable _folderIdTable(_$AppDatabase db) =>
      db.documentFolderTable.createAlias($_aliasNameGenerator(
          db.documentTable.folderId, db.documentFolderTable.id));

  $$DocumentFolderTableTableProcessedTableManager? get folderId {
    final $_column = $_itemColumn<int>('folder_id');
    if ($_column == null) return null;
    final manager =
        $$DocumentFolderTableTableTableManager($_db, $_db.documentFolderTable)
            .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_folderIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$DocumentOsLinkTableTable,
      List<DocumentOsLinkTableData>> _documentOsLinkTableRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.documentOsLinkTable,
          aliasName: $_aliasNameGenerator(
              db.documentTable.id, db.documentOsLinkTable.documentId));

  $$DocumentOsLinkTableTableProcessedTableManager get documentOsLinkTableRefs {
    final manager =
        $$DocumentOsLinkTableTableTableManager($_db, $_db.documentOsLinkTable)
            .filter((f) => f.documentId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_documentOsLinkTableRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$DocumentSyncQueueTableTable,
      List<DocumentSyncQueueTableData>> _documentSyncQueueTableRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.documentSyncQueueTable,
          aliasName: $_aliasNameGenerator(
              db.documentTable.id, db.documentSyncQueueTable.documentId));

  $$DocumentSyncQueueTableTableProcessedTableManager
      get documentSyncQueueTableRefs {
    final manager = $$DocumentSyncQueueTableTableTableManager(
            $_db, $_db.documentSyncQueueTable)
        .filter((f) => f.documentId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_documentSyncQueueTableRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$DocumentTableTableFilterComposer
    extends Composer<_$AppDatabase, $DocumentTableTable> {
  $$DocumentTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get remoteKey => $composableBuilder(
      column: $table.remoteKey, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get driveFileId => $composableBuilder(
      column: $table.driveFileId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get originalName => $composableBuilder(
      column: $table.originalName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get storedName => $composableBuilder(
      column: $table.storedName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get extension => $composableBuilder(
      column: $table.extension, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get mimeType => $composableBuilder(
      column: $table.mimeType, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get fileSize => $composableBuilder(
      column: $table.fileSize, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get sha256 => $composableBuilder(
      column: $table.sha256, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get sourceType => $composableBuilder(
      column: $table.sourceType, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get documentType => $composableBuilder(
      column: $table.documentType, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get createdBy => $composableBuilder(
      column: $table.createdBy, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get localPath => $composableBuilder(
      column: $table.localPath, builder: (column) => ColumnFilters(column));

  $$ClientesTableTableFilterComposer get clienteId {
    final $$ClientesTableTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.clienteId,
        referencedTable: $db.clientesTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ClientesTableTableFilterComposer(
              $db: $db,
              $table: $db.clientesTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$DocumentFolderTableTableFilterComposer get folderId {
    final $$DocumentFolderTableTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.folderId,
        referencedTable: $db.documentFolderTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DocumentFolderTableTableFilterComposer(
              $db: $db,
              $table: $db.documentFolderTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> documentOsLinkTableRefs(
      Expression<bool> Function($$DocumentOsLinkTableTableFilterComposer f) f) {
    final $$DocumentOsLinkTableTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.documentOsLinkTable,
        getReferencedColumn: (t) => t.documentId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DocumentOsLinkTableTableFilterComposer(
              $db: $db,
              $table: $db.documentOsLinkTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> documentSyncQueueTableRefs(
      Expression<bool> Function($$DocumentSyncQueueTableTableFilterComposer f)
          f) {
    final $$DocumentSyncQueueTableTableFilterComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.documentSyncQueueTable,
            getReferencedColumn: (t) => t.documentId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$DocumentSyncQueueTableTableFilterComposer(
                  $db: $db,
                  $table: $db.documentSyncQueueTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }
}

class $$DocumentTableTableOrderingComposer
    extends Composer<_$AppDatabase, $DocumentTableTable> {
  $$DocumentTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get remoteKey => $composableBuilder(
      column: $table.remoteKey, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get driveFileId => $composableBuilder(
      column: $table.driveFileId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get originalName => $composableBuilder(
      column: $table.originalName,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get storedName => $composableBuilder(
      column: $table.storedName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get extension => $composableBuilder(
      column: $table.extension, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get mimeType => $composableBuilder(
      column: $table.mimeType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get fileSize => $composableBuilder(
      column: $table.fileSize, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get sha256 => $composableBuilder(
      column: $table.sha256, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get sourceType => $composableBuilder(
      column: $table.sourceType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get documentType => $composableBuilder(
      column: $table.documentType,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get createdBy => $composableBuilder(
      column: $table.createdBy, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get localPath => $composableBuilder(
      column: $table.localPath, builder: (column) => ColumnOrderings(column));

  $$ClientesTableTableOrderingComposer get clienteId {
    final $$ClientesTableTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.clienteId,
        referencedTable: $db.clientesTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ClientesTableTableOrderingComposer(
              $db: $db,
              $table: $db.clientesTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$DocumentFolderTableTableOrderingComposer get folderId {
    final $$DocumentFolderTableTableOrderingComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.folderId,
            referencedTable: $db.documentFolderTable,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$DocumentFolderTableTableOrderingComposer(
                  $db: $db,
                  $table: $db.documentFolderTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }
}

class $$DocumentTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $DocumentTableTable> {
  $$DocumentTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get remoteKey =>
      $composableBuilder(column: $table.remoteKey, builder: (column) => column);

  GeneratedColumn<String> get driveFileId => $composableBuilder(
      column: $table.driveFileId, builder: (column) => column);

  GeneratedColumn<String> get originalName => $composableBuilder(
      column: $table.originalName, builder: (column) => column);

  GeneratedColumn<String> get storedName => $composableBuilder(
      column: $table.storedName, builder: (column) => column);

  GeneratedColumn<String> get extension =>
      $composableBuilder(column: $table.extension, builder: (column) => column);

  GeneratedColumn<String> get mimeType =>
      $composableBuilder(column: $table.mimeType, builder: (column) => column);

  GeneratedColumn<int> get fileSize =>
      $composableBuilder(column: $table.fileSize, builder: (column) => column);

  GeneratedColumn<String> get sha256 =>
      $composableBuilder(column: $table.sha256, builder: (column) => column);

  GeneratedColumn<String> get sourceType => $composableBuilder(
      column: $table.sourceType, builder: (column) => column);

  GeneratedColumn<String> get documentType => $composableBuilder(
      column: $table.documentType, builder: (column) => column);

  GeneratedColumn<String> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => column);

  GeneratedColumn<DateTime> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt, builder: (column) => column);

  GeneratedColumn<String> get localPath =>
      $composableBuilder(column: $table.localPath, builder: (column) => column);

  $$ClientesTableTableAnnotationComposer get clienteId {
    final $$ClientesTableTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.clienteId,
        referencedTable: $db.clientesTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ClientesTableTableAnnotationComposer(
              $db: $db,
              $table: $db.clientesTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$DocumentFolderTableTableAnnotationComposer get folderId {
    final $$DocumentFolderTableTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.folderId,
            referencedTable: $db.documentFolderTable,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$DocumentFolderTableTableAnnotationComposer(
                  $db: $db,
                  $table: $db.documentFolderTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }

  Expression<T> documentOsLinkTableRefs<T extends Object>(
      Expression<T> Function($$DocumentOsLinkTableTableAnnotationComposer a)
          f) {
    final $$DocumentOsLinkTableTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.documentOsLinkTable,
            getReferencedColumn: (t) => t.documentId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$DocumentOsLinkTableTableAnnotationComposer(
                  $db: $db,
                  $table: $db.documentOsLinkTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<T> documentSyncQueueTableRefs<T extends Object>(
      Expression<T> Function($$DocumentSyncQueueTableTableAnnotationComposer a)
          f) {
    final $$DocumentSyncQueueTableTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.documentSyncQueueTable,
            getReferencedColumn: (t) => t.documentId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$DocumentSyncQueueTableTableAnnotationComposer(
                  $db: $db,
                  $table: $db.documentSyncQueueTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }
}

class $$DocumentTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $DocumentTableTable,
    DocumentTableData,
    $$DocumentTableTableFilterComposer,
    $$DocumentTableTableOrderingComposer,
    $$DocumentTableTableAnnotationComposer,
    $$DocumentTableTableCreateCompanionBuilder,
    $$DocumentTableTableUpdateCompanionBuilder,
    (DocumentTableData, $$DocumentTableTableReferences),
    DocumentTableData,
    PrefetchHooks Function(
        {bool clienteId,
        bool folderId,
        bool documentOsLinkTableRefs,
        bool documentSyncQueueTableRefs})> {
  $$DocumentTableTableTableManager(_$AppDatabase db, $DocumentTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DocumentTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DocumentTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DocumentTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> remoteKey = const Value.absent(),
            Value<String> clienteId = const Value.absent(),
            Value<int?> folderId = const Value.absent(),
            Value<String?> driveFileId = const Value.absent(),
            Value<String> originalName = const Value.absent(),
            Value<String> storedName = const Value.absent(),
            Value<String?> extension = const Value.absent(),
            Value<String> mimeType = const Value.absent(),
            Value<int> fileSize = const Value.absent(),
            Value<String?> sha256 = const Value.absent(),
            Value<String> sourceType = const Value.absent(),
            Value<String?> documentType = const Value.absent(),
            Value<String?> createdBy = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<DateTime?> deletedAt = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            Value<DateTime?> lastSyncedAt = const Value.absent(),
            Value<String?> localPath = const Value.absent(),
          }) =>
              DocumentTableCompanion(
            id: id,
            remoteKey: remoteKey,
            clienteId: clienteId,
            folderId: folderId,
            driveFileId: driveFileId,
            originalName: originalName,
            storedName: storedName,
            extension: extension,
            mimeType: mimeType,
            fileSize: fileSize,
            sha256: sha256,
            sourceType: sourceType,
            documentType: documentType,
            createdBy: createdBy,
            createdAt: createdAt,
            updatedAt: updatedAt,
            deletedAt: deletedAt,
            syncStatus: syncStatus,
            lastSyncedAt: lastSyncedAt,
            localPath: localPath,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String remoteKey,
            required String clienteId,
            Value<int?> folderId = const Value.absent(),
            Value<String?> driveFileId = const Value.absent(),
            required String originalName,
            required String storedName,
            Value<String?> extension = const Value.absent(),
            required String mimeType,
            required int fileSize,
            Value<String?> sha256 = const Value.absent(),
            Value<String> sourceType = const Value.absent(),
            Value<String?> documentType = const Value.absent(),
            Value<String?> createdBy = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<DateTime?> deletedAt = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            Value<DateTime?> lastSyncedAt = const Value.absent(),
            Value<String?> localPath = const Value.absent(),
          }) =>
              DocumentTableCompanion.insert(
            id: id,
            remoteKey: remoteKey,
            clienteId: clienteId,
            folderId: folderId,
            driveFileId: driveFileId,
            originalName: originalName,
            storedName: storedName,
            extension: extension,
            mimeType: mimeType,
            fileSize: fileSize,
            sha256: sha256,
            sourceType: sourceType,
            documentType: documentType,
            createdBy: createdBy,
            createdAt: createdAt,
            updatedAt: updatedAt,
            deletedAt: deletedAt,
            syncStatus: syncStatus,
            lastSyncedAt: lastSyncedAt,
            localPath: localPath,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$DocumentTableTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {clienteId = false,
              folderId = false,
              documentOsLinkTableRefs = false,
              documentSyncQueueTableRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (documentOsLinkTableRefs) db.documentOsLinkTable,
                if (documentSyncQueueTableRefs) db.documentSyncQueueTable
              ],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (clienteId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.clienteId,
                    referencedTable:
                        $$DocumentTableTableReferences._clienteIdTable(db),
                    referencedColumn:
                        $$DocumentTableTableReferences._clienteIdTable(db).id,
                  ) as T;
                }
                if (folderId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.folderId,
                    referencedTable:
                        $$DocumentTableTableReferences._folderIdTable(db),
                    referencedColumn:
                        $$DocumentTableTableReferences._folderIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (documentOsLinkTableRefs)
                    await $_getPrefetchedData<DocumentTableData,
                            $DocumentTableTable, DocumentOsLinkTableData>(
                        currentTable: table,
                        referencedTable: $$DocumentTableTableReferences
                            ._documentOsLinkTableRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$DocumentTableTableReferences(db, table, p0)
                                .documentOsLinkTableRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.documentId == item.id),
                        typedResults: items),
                  if (documentSyncQueueTableRefs)
                    await $_getPrefetchedData<DocumentTableData,
                            $DocumentTableTable, DocumentSyncQueueTableData>(
                        currentTable: table,
                        referencedTable: $$DocumentTableTableReferences
                            ._documentSyncQueueTableRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$DocumentTableTableReferences(db, table, p0)
                                .documentSyncQueueTableRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.documentId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$DocumentTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $DocumentTableTable,
    DocumentTableData,
    $$DocumentTableTableFilterComposer,
    $$DocumentTableTableOrderingComposer,
    $$DocumentTableTableAnnotationComposer,
    $$DocumentTableTableCreateCompanionBuilder,
    $$DocumentTableTableUpdateCompanionBuilder,
    (DocumentTableData, $$DocumentTableTableReferences),
    DocumentTableData,
    PrefetchHooks Function(
        {bool clienteId,
        bool folderId,
        bool documentOsLinkTableRefs,
        bool documentSyncQueueTableRefs})>;
typedef $$DocumentOsLinkTableTableCreateCompanionBuilder
    = DocumentOsLinkTableCompanion Function({
  Value<int> id,
  required int documentId,
  required int ordemServicoId,
  Value<DateTime> linkedAt,
  Value<String?> linkedBy,
  Value<String?> purpose,
  Value<String> approvalStatus,
  Value<String?> notes,
});
typedef $$DocumentOsLinkTableTableUpdateCompanionBuilder
    = DocumentOsLinkTableCompanion Function({
  Value<int> id,
  Value<int> documentId,
  Value<int> ordemServicoId,
  Value<DateTime> linkedAt,
  Value<String?> linkedBy,
  Value<String?> purpose,
  Value<String> approvalStatus,
  Value<String?> notes,
});

final class $$DocumentOsLinkTableTableReferences extends BaseReferences<
    _$AppDatabase, $DocumentOsLinkTableTable, DocumentOsLinkTableData> {
  $$DocumentOsLinkTableTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $DocumentTableTable _documentIdTable(_$AppDatabase db) =>
      db.documentTable.createAlias($_aliasNameGenerator(
          db.documentOsLinkTable.documentId, db.documentTable.id));

  $$DocumentTableTableProcessedTableManager get documentId {
    final $_column = $_itemColumn<int>('document_id')!;

    final manager = $$DocumentTableTableTableManager($_db, $_db.documentTable)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_documentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $OrdemServicoTableTable _ordemServicoIdTable(_$AppDatabase db) =>
      db.ordemServicoTable.createAlias($_aliasNameGenerator(
          db.documentOsLinkTable.ordemServicoId, db.ordemServicoTable.id));

  $$OrdemServicoTableTableProcessedTableManager get ordemServicoId {
    final $_column = $_itemColumn<int>('ordem_servico_id')!;

    final manager =
        $$OrdemServicoTableTableTableManager($_db, $_db.ordemServicoTable)
            .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_ordemServicoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$DocumentOsLinkTableTableFilterComposer
    extends Composer<_$AppDatabase, $DocumentOsLinkTableTable> {
  $$DocumentOsLinkTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get linkedAt => $composableBuilder(
      column: $table.linkedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get linkedBy => $composableBuilder(
      column: $table.linkedBy, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get purpose => $composableBuilder(
      column: $table.purpose, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get approvalStatus => $composableBuilder(
      column: $table.approvalStatus,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));

  $$DocumentTableTableFilterComposer get documentId {
    final $$DocumentTableTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.documentId,
        referencedTable: $db.documentTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DocumentTableTableFilterComposer(
              $db: $db,
              $table: $db.documentTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$OrdemServicoTableTableFilterComposer get ordemServicoId {
    final $$OrdemServicoTableTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.ordemServicoId,
        referencedTable: $db.ordemServicoTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$OrdemServicoTableTableFilterComposer(
              $db: $db,
              $table: $db.ordemServicoTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$DocumentOsLinkTableTableOrderingComposer
    extends Composer<_$AppDatabase, $DocumentOsLinkTableTable> {
  $$DocumentOsLinkTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get linkedAt => $composableBuilder(
      column: $table.linkedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get linkedBy => $composableBuilder(
      column: $table.linkedBy, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get purpose => $composableBuilder(
      column: $table.purpose, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get approvalStatus => $composableBuilder(
      column: $table.approvalStatus,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));

  $$DocumentTableTableOrderingComposer get documentId {
    final $$DocumentTableTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.documentId,
        referencedTable: $db.documentTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DocumentTableTableOrderingComposer(
              $db: $db,
              $table: $db.documentTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$OrdemServicoTableTableOrderingComposer get ordemServicoId {
    final $$OrdemServicoTableTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.ordemServicoId,
        referencedTable: $db.ordemServicoTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$OrdemServicoTableTableOrderingComposer(
              $db: $db,
              $table: $db.ordemServicoTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$DocumentOsLinkTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $DocumentOsLinkTableTable> {
  $$DocumentOsLinkTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get linkedAt =>
      $composableBuilder(column: $table.linkedAt, builder: (column) => column);

  GeneratedColumn<String> get linkedBy =>
      $composableBuilder(column: $table.linkedBy, builder: (column) => column);

  GeneratedColumn<String> get purpose =>
      $composableBuilder(column: $table.purpose, builder: (column) => column);

  GeneratedColumn<String> get approvalStatus => $composableBuilder(
      column: $table.approvalStatus, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  $$DocumentTableTableAnnotationComposer get documentId {
    final $$DocumentTableTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.documentId,
        referencedTable: $db.documentTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DocumentTableTableAnnotationComposer(
              $db: $db,
              $table: $db.documentTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$OrdemServicoTableTableAnnotationComposer get ordemServicoId {
    final $$OrdemServicoTableTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.ordemServicoId,
            referencedTable: $db.ordemServicoTable,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$OrdemServicoTableTableAnnotationComposer(
                  $db: $db,
                  $table: $db.ordemServicoTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }
}

class $$DocumentOsLinkTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $DocumentOsLinkTableTable,
    DocumentOsLinkTableData,
    $$DocumentOsLinkTableTableFilterComposer,
    $$DocumentOsLinkTableTableOrderingComposer,
    $$DocumentOsLinkTableTableAnnotationComposer,
    $$DocumentOsLinkTableTableCreateCompanionBuilder,
    $$DocumentOsLinkTableTableUpdateCompanionBuilder,
    (DocumentOsLinkTableData, $$DocumentOsLinkTableTableReferences),
    DocumentOsLinkTableData,
    PrefetchHooks Function({bool documentId, bool ordemServicoId})> {
  $$DocumentOsLinkTableTableTableManager(
      _$AppDatabase db, $DocumentOsLinkTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DocumentOsLinkTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DocumentOsLinkTableTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DocumentOsLinkTableTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> documentId = const Value.absent(),
            Value<int> ordemServicoId = const Value.absent(),
            Value<DateTime> linkedAt = const Value.absent(),
            Value<String?> linkedBy = const Value.absent(),
            Value<String?> purpose = const Value.absent(),
            Value<String> approvalStatus = const Value.absent(),
            Value<String?> notes = const Value.absent(),
          }) =>
              DocumentOsLinkTableCompanion(
            id: id,
            documentId: documentId,
            ordemServicoId: ordemServicoId,
            linkedAt: linkedAt,
            linkedBy: linkedBy,
            purpose: purpose,
            approvalStatus: approvalStatus,
            notes: notes,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int documentId,
            required int ordemServicoId,
            Value<DateTime> linkedAt = const Value.absent(),
            Value<String?> linkedBy = const Value.absent(),
            Value<String?> purpose = const Value.absent(),
            Value<String> approvalStatus = const Value.absent(),
            Value<String?> notes = const Value.absent(),
          }) =>
              DocumentOsLinkTableCompanion.insert(
            id: id,
            documentId: documentId,
            ordemServicoId: ordemServicoId,
            linkedAt: linkedAt,
            linkedBy: linkedBy,
            purpose: purpose,
            approvalStatus: approvalStatus,
            notes: notes,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$DocumentOsLinkTableTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {documentId = false, ordemServicoId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (documentId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.documentId,
                    referencedTable: $$DocumentOsLinkTableTableReferences
                        ._documentIdTable(db),
                    referencedColumn: $$DocumentOsLinkTableTableReferences
                        ._documentIdTable(db)
                        .id,
                  ) as T;
                }
                if (ordemServicoId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.ordemServicoId,
                    referencedTable: $$DocumentOsLinkTableTableReferences
                        ._ordemServicoIdTable(db),
                    referencedColumn: $$DocumentOsLinkTableTableReferences
                        ._ordemServicoIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$DocumentOsLinkTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $DocumentOsLinkTableTable,
    DocumentOsLinkTableData,
    $$DocumentOsLinkTableTableFilterComposer,
    $$DocumentOsLinkTableTableOrderingComposer,
    $$DocumentOsLinkTableTableAnnotationComposer,
    $$DocumentOsLinkTableTableCreateCompanionBuilder,
    $$DocumentOsLinkTableTableUpdateCompanionBuilder,
    (DocumentOsLinkTableData, $$DocumentOsLinkTableTableReferences),
    DocumentOsLinkTableData,
    PrefetchHooks Function({bool documentId, bool ordemServicoId})>;
typedef $$DocumentSyncQueueTableTableCreateCompanionBuilder
    = DocumentSyncQueueTableCompanion Function({
  Value<int> id,
  required int documentId,
  required String operation,
  Value<String> payload,
  Value<String> status,
  Value<int> attemptCount,
  Value<String?> lastError,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<DateTime?> nextAttemptAt,
});
typedef $$DocumentSyncQueueTableTableUpdateCompanionBuilder
    = DocumentSyncQueueTableCompanion Function({
  Value<int> id,
  Value<int> documentId,
  Value<String> operation,
  Value<String> payload,
  Value<String> status,
  Value<int> attemptCount,
  Value<String?> lastError,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<DateTime?> nextAttemptAt,
});

final class $$DocumentSyncQueueTableTableReferences extends BaseReferences<
    _$AppDatabase, $DocumentSyncQueueTableTable, DocumentSyncQueueTableData> {
  $$DocumentSyncQueueTableTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $DocumentTableTable _documentIdTable(_$AppDatabase db) =>
      db.documentTable.createAlias($_aliasNameGenerator(
          db.documentSyncQueueTable.documentId, db.documentTable.id));

  $$DocumentTableTableProcessedTableManager get documentId {
    final $_column = $_itemColumn<int>('document_id')!;

    final manager = $$DocumentTableTableTableManager($_db, $_db.documentTable)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_documentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$DocumentSyncQueueTableTableFilterComposer
    extends Composer<_$AppDatabase, $DocumentSyncQueueTableTable> {
  $$DocumentSyncQueueTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get operation => $composableBuilder(
      column: $table.operation, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get payload => $composableBuilder(
      column: $table.payload, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get attemptCount => $composableBuilder(
      column: $table.attemptCount, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lastError => $composableBuilder(
      column: $table.lastError, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get nextAttemptAt => $composableBuilder(
      column: $table.nextAttemptAt, builder: (column) => ColumnFilters(column));

  $$DocumentTableTableFilterComposer get documentId {
    final $$DocumentTableTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.documentId,
        referencedTable: $db.documentTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DocumentTableTableFilterComposer(
              $db: $db,
              $table: $db.documentTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$DocumentSyncQueueTableTableOrderingComposer
    extends Composer<_$AppDatabase, $DocumentSyncQueueTableTable> {
  $$DocumentSyncQueueTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get operation => $composableBuilder(
      column: $table.operation, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get payload => $composableBuilder(
      column: $table.payload, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get attemptCount => $composableBuilder(
      column: $table.attemptCount,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lastError => $composableBuilder(
      column: $table.lastError, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get nextAttemptAt => $composableBuilder(
      column: $table.nextAttemptAt,
      builder: (column) => ColumnOrderings(column));

  $$DocumentTableTableOrderingComposer get documentId {
    final $$DocumentTableTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.documentId,
        referencedTable: $db.documentTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DocumentTableTableOrderingComposer(
              $db: $db,
              $table: $db.documentTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$DocumentSyncQueueTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $DocumentSyncQueueTableTable> {
  $$DocumentSyncQueueTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get operation =>
      $composableBuilder(column: $table.operation, builder: (column) => column);

  GeneratedColumn<String> get payload =>
      $composableBuilder(column: $table.payload, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get attemptCount => $composableBuilder(
      column: $table.attemptCount, builder: (column) => column);

  GeneratedColumn<String> get lastError =>
      $composableBuilder(column: $table.lastError, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get nextAttemptAt => $composableBuilder(
      column: $table.nextAttemptAt, builder: (column) => column);

  $$DocumentTableTableAnnotationComposer get documentId {
    final $$DocumentTableTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.documentId,
        referencedTable: $db.documentTable,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DocumentTableTableAnnotationComposer(
              $db: $db,
              $table: $db.documentTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$DocumentSyncQueueTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $DocumentSyncQueueTableTable,
    DocumentSyncQueueTableData,
    $$DocumentSyncQueueTableTableFilterComposer,
    $$DocumentSyncQueueTableTableOrderingComposer,
    $$DocumentSyncQueueTableTableAnnotationComposer,
    $$DocumentSyncQueueTableTableCreateCompanionBuilder,
    $$DocumentSyncQueueTableTableUpdateCompanionBuilder,
    (DocumentSyncQueueTableData, $$DocumentSyncQueueTableTableReferences),
    DocumentSyncQueueTableData,
    PrefetchHooks Function({bool documentId})> {
  $$DocumentSyncQueueTableTableTableManager(
      _$AppDatabase db, $DocumentSyncQueueTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DocumentSyncQueueTableTableFilterComposer(
                  $db: db, $table: table),
          createOrderingComposer: () =>
              $$DocumentSyncQueueTableTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DocumentSyncQueueTableTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> documentId = const Value.absent(),
            Value<String> operation = const Value.absent(),
            Value<String> payload = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<int> attemptCount = const Value.absent(),
            Value<String?> lastError = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<DateTime?> nextAttemptAt = const Value.absent(),
          }) =>
              DocumentSyncQueueTableCompanion(
            id: id,
            documentId: documentId,
            operation: operation,
            payload: payload,
            status: status,
            attemptCount: attemptCount,
            lastError: lastError,
            createdAt: createdAt,
            updatedAt: updatedAt,
            nextAttemptAt: nextAttemptAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int documentId,
            required String operation,
            Value<String> payload = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<int> attemptCount = const Value.absent(),
            Value<String?> lastError = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<DateTime?> nextAttemptAt = const Value.absent(),
          }) =>
              DocumentSyncQueueTableCompanion.insert(
            id: id,
            documentId: documentId,
            operation: operation,
            payload: payload,
            status: status,
            attemptCount: attemptCount,
            lastError: lastError,
            createdAt: createdAt,
            updatedAt: updatedAt,
            nextAttemptAt: nextAttemptAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$DocumentSyncQueueTableTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({documentId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (documentId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.documentId,
                    referencedTable: $$DocumentSyncQueueTableTableReferences
                        ._documentIdTable(db),
                    referencedColumn: $$DocumentSyncQueueTableTableReferences
                        ._documentIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$DocumentSyncQueueTableTableProcessedTableManager
    = ProcessedTableManager<
        _$AppDatabase,
        $DocumentSyncQueueTableTable,
        DocumentSyncQueueTableData,
        $$DocumentSyncQueueTableTableFilterComposer,
        $$DocumentSyncQueueTableTableOrderingComposer,
        $$DocumentSyncQueueTableTableAnnotationComposer,
        $$DocumentSyncQueueTableTableCreateCompanionBuilder,
        $$DocumentSyncQueueTableTableUpdateCompanionBuilder,
        (DocumentSyncQueueTableData, $$DocumentSyncQueueTableTableReferences),
        DocumentSyncQueueTableData,
        PrefetchHooks Function({bool documentId})>;
typedef $$DocumentEventTableTableCreateCompanionBuilder
    = DocumentEventTableCompanion Function({
  Value<int> id,
  required int documentId,
  Value<int?> ordemServicoId,
  required String eventType,
  Value<String?> userId,
  Value<String?> details,
  Value<DateTime> createdAt,
});
typedef $$DocumentEventTableTableUpdateCompanionBuilder
    = DocumentEventTableCompanion Function({
  Value<int> id,
  Value<int> documentId,
  Value<int?> ordemServicoId,
  Value<String> eventType,
  Value<String?> userId,
  Value<String?> details,
  Value<DateTime> createdAt,
});

class $$DocumentEventTableTableFilterComposer
    extends Composer<_$AppDatabase, $DocumentEventTableTable> {
  $$DocumentEventTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get documentId => $composableBuilder(
      column: $table.documentId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get ordemServicoId => $composableBuilder(
      column: $table.ordemServicoId,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get eventType => $composableBuilder(
      column: $table.eventType, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get userId => $composableBuilder(
      column: $table.userId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get details => $composableBuilder(
      column: $table.details, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));
}

class $$DocumentEventTableTableOrderingComposer
    extends Composer<_$AppDatabase, $DocumentEventTableTable> {
  $$DocumentEventTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get documentId => $composableBuilder(
      column: $table.documentId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get ordemServicoId => $composableBuilder(
      column: $table.ordemServicoId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get eventType => $composableBuilder(
      column: $table.eventType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get userId => $composableBuilder(
      column: $table.userId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get details => $composableBuilder(
      column: $table.details, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));
}

class $$DocumentEventTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $DocumentEventTableTable> {
  $$DocumentEventTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get documentId => $composableBuilder(
      column: $table.documentId, builder: (column) => column);

  GeneratedColumn<int> get ordemServicoId => $composableBuilder(
      column: $table.ordemServicoId, builder: (column) => column);

  GeneratedColumn<String> get eventType =>
      $composableBuilder(column: $table.eventType, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get details =>
      $composableBuilder(column: $table.details, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$DocumentEventTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $DocumentEventTableTable,
    DocumentEventTableData,
    $$DocumentEventTableTableFilterComposer,
    $$DocumentEventTableTableOrderingComposer,
    $$DocumentEventTableTableAnnotationComposer,
    $$DocumentEventTableTableCreateCompanionBuilder,
    $$DocumentEventTableTableUpdateCompanionBuilder,
    (
      DocumentEventTableData,
      BaseReferences<_$AppDatabase, $DocumentEventTableTable,
          DocumentEventTableData>
    ),
    DocumentEventTableData,
    PrefetchHooks Function()> {
  $$DocumentEventTableTableTableManager(
      _$AppDatabase db, $DocumentEventTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DocumentEventTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DocumentEventTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DocumentEventTableTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> documentId = const Value.absent(),
            Value<int?> ordemServicoId = const Value.absent(),
            Value<String> eventType = const Value.absent(),
            Value<String?> userId = const Value.absent(),
            Value<String?> details = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              DocumentEventTableCompanion(
            id: id,
            documentId: documentId,
            ordemServicoId: ordemServicoId,
            eventType: eventType,
            userId: userId,
            details: details,
            createdAt: createdAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int documentId,
            Value<int?> ordemServicoId = const Value.absent(),
            required String eventType,
            Value<String?> userId = const Value.absent(),
            Value<String?> details = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              DocumentEventTableCompanion.insert(
            id: id,
            documentId: documentId,
            ordemServicoId: ordemServicoId,
            eventType: eventType,
            userId: userId,
            details: details,
            createdAt: createdAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$DocumentEventTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $DocumentEventTableTable,
    DocumentEventTableData,
    $$DocumentEventTableTableFilterComposer,
    $$DocumentEventTableTableOrderingComposer,
    $$DocumentEventTableTableAnnotationComposer,
    $$DocumentEventTableTableCreateCompanionBuilder,
    $$DocumentEventTableTableUpdateCompanionBuilder,
    (
      DocumentEventTableData,
      BaseReferences<_$AppDatabase, $DocumentEventTableTable,
          DocumentEventTableData>
    ),
    DocumentEventTableData,
    PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$FornecedorTableTableTableManager get fornecedorTable =>
      $$FornecedorTableTableTableManager(_db, _db.fornecedorTable);
  $$FormatoTableTableTableManager get formatoTable =>
      $$FormatoTableTableTableManager(_db, _db.formatoTable);
  $$ViaCoresTableTableTableManager get viaCoresTable =>
      $$ViaCoresTableTableTableManager(_db, _db.viaCoresTable);
  $$PapelTableTableTableManager get papelTable =>
      $$PapelTableTableTableManager(_db, _db.papelTable);
  $$UfTableTableTableManager get ufTable =>
      $$UfTableTableTableManager(_db, _db.ufTable);
  $$ClientesTableTableTableManager get clientesTable =>
      $$ClientesTableTableTableManager(_db, _db.clientesTable);
  $$OrdemServicoTableTableTableManager get ordemServicoTable =>
      $$OrdemServicoTableTableTableManager(_db, _db.ordemServicoTable);
  $$FornecedorOrdemServicoTableTableTableManager
      get fornecedorOrdemServicoTable =>
          $$FornecedorOrdemServicoTableTableTableManager(
              _db, _db.fornecedorOrdemServicoTable);
  $$ViaCoresOrdemServicoTableTableTableManager get viaCoresOrdemServicoTable =>
      $$ViaCoresOrdemServicoTableTableTableManager(
          _db, _db.viaCoresOrdemServicoTable);
  $$FaturaTableTableTableManager get faturaTable =>
      $$FaturaTableTableTableManager(_db, _db.faturaTable);
  $$ParcelaTableTableTableManager get parcelaTable =>
      $$ParcelaTableTableTableManager(_db, _db.parcelaTable);
  $$RecebimentoTableTableTableManager get recebimentoTable =>
      $$RecebimentoTableTableTableManager(_db, _db.recebimentoTable);
  $$DespesaTableTableTableManager get despesaTable =>
      $$DespesaTableTableTableManager(_db, _db.despesaTable);
  $$FormaPagamentoTableTableTableManager get formaPagamentoTable =>
      $$FormaPagamentoTableTableTableManager(_db, _db.formaPagamentoTable);
  $$DocumentFolderTableTableTableManager get documentFolderTable =>
      $$DocumentFolderTableTableTableManager(_db, _db.documentFolderTable);
  $$DocumentTableTableTableManager get documentTable =>
      $$DocumentTableTableTableManager(_db, _db.documentTable);
  $$DocumentOsLinkTableTableTableManager get documentOsLinkTable =>
      $$DocumentOsLinkTableTableTableManager(_db, _db.documentOsLinkTable);
  $$DocumentSyncQueueTableTableTableManager get documentSyncQueueTable =>
      $$DocumentSyncQueueTableTableTableManager(
          _db, _db.documentSyncQueueTable);
  $$DocumentEventTableTableTableManager get documentEventTable =>
      $$DocumentEventTableTableTableManager(_db, _db.documentEventTable);
}
