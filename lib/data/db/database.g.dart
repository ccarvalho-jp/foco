// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $DisciplinesTable extends Disciplines
    with TableInfo<$DisciplinesTable, DisciplineRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DisciplinesTable(this.attachedDatabase, [this._alias]);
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
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 60,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _colorMeta = const VerificationMeta('color');
  @override
  late final GeneratedColumn<int> color = GeneratedColumn<int>(
    'color',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _teacherMeta = const VerificationMeta(
    'teacher',
  );
  @override
  late final GeneratedColumn<String> teacher = GeneratedColumn<String>(
    'teacher',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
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
    name,
    color,
    teacher,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'disciplines';
  @override
  VerificationContext validateIntegrity(
    Insertable<DisciplineRow> instance, {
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
    if (data.containsKey('color')) {
      context.handle(
        _colorMeta,
        color.isAcceptableOrUnknown(data['color']!, _colorMeta),
      );
    } else if (isInserting) {
      context.missing(_colorMeta);
    }
    if (data.containsKey('teacher')) {
      context.handle(
        _teacherMeta,
        teacher.isAcceptableOrUnknown(data['teacher']!, _teacherMeta),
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
  DisciplineRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DisciplineRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      color: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}color'],
      )!,
      teacher: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}teacher'],
      ),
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
  $DisciplinesTable createAlias(String alias) {
    return $DisciplinesTable(attachedDatabase, alias);
  }
}

class DisciplineRow extends DataClass implements Insertable<DisciplineRow> {
  final String id;
  final String name;
  final int color;
  final String? teacher;
  final DateTime createdAt;
  final DateTime updatedAt;
  const DisciplineRow({
    required this.id,
    required this.name,
    required this.color,
    this.teacher,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['color'] = Variable<int>(color);
    if (!nullToAbsent || teacher != null) {
      map['teacher'] = Variable<String>(teacher);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  DisciplinesCompanion toCompanion(bool nullToAbsent) {
    return DisciplinesCompanion(
      id: Value(id),
      name: Value(name),
      color: Value(color),
      teacher: teacher == null && nullToAbsent
          ? const Value.absent()
          : Value(teacher),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory DisciplineRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DisciplineRow(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      color: serializer.fromJson<int>(json['color']),
      teacher: serializer.fromJson<String?>(json['teacher']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'color': serializer.toJson<int>(color),
      'teacher': serializer.toJson<String?>(teacher),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  DisciplineRow copyWith({
    String? id,
    String? name,
    int? color,
    Value<String?> teacher = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => DisciplineRow(
    id: id ?? this.id,
    name: name ?? this.name,
    color: color ?? this.color,
    teacher: teacher.present ? teacher.value : this.teacher,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  DisciplineRow copyWithCompanion(DisciplinesCompanion data) {
    return DisciplineRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      color: data.color.present ? data.color.value : this.color,
      teacher: data.teacher.present ? data.teacher.value : this.teacher,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DisciplineRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('color: $color, ')
          ..write('teacher: $teacher, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, name, color, teacher, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DisciplineRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.color == this.color &&
          other.teacher == this.teacher &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class DisciplinesCompanion extends UpdateCompanion<DisciplineRow> {
  final Value<String> id;
  final Value<String> name;
  final Value<int> color;
  final Value<String?> teacher;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const DisciplinesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.color = const Value.absent(),
    this.teacher = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DisciplinesCompanion.insert({
    required String id,
    required String name,
    required int color,
    this.teacher = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       color = Value(color),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<DisciplineRow> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<int>? color,
    Expression<String>? teacher,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (color != null) 'color': color,
      if (teacher != null) 'teacher': teacher,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DisciplinesCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<int>? color,
    Value<String?>? teacher,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return DisciplinesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      color: color ?? this.color,
      teacher: teacher ?? this.teacher,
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
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (color.present) {
      map['color'] = Variable<int>(color.value);
    }
    if (teacher.present) {
      map['teacher'] = Variable<String>(teacher.value);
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
    return (StringBuffer('DisciplinesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('color: $color, ')
          ..write('teacher: $teacher, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TasksTable extends Tasks with TableInfo<$TasksTable, TaskRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TasksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _disciplineIdMeta = const VerificationMeta(
    'disciplineId',
  );
  @override
  late final GeneratedColumn<String> disciplineId = GeneratedColumn<String>(
    'discipline_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES disciplines (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 120,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dueAtMeta = const VerificationMeta('dueAt');
  @override
  late final GeneratedColumn<DateTime> dueAt = GeneratedColumn<DateTime>(
    'due_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<Priority, String> priority =
      GeneratedColumn<String>(
        'priority',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<Priority>($TasksTable.$converterpriority);
  @override
  late final GeneratedColumnWithTypeConverter<TaskStatus, String> status =
      GeneratedColumn<String>(
        'status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<TaskStatus>($TasksTable.$converterstatus);
  static const VerificationMeta _completedAtMeta = const VerificationMeta(
    'completedAt',
  );
  @override
  late final GeneratedColumn<DateTime> completedAt = GeneratedColumn<DateTime>(
    'completed_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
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
    disciplineId,
    title,
    dueAt,
    priority,
    status,
    completedAt,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tasks';
  @override
  VerificationContext validateIntegrity(
    Insertable<TaskRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('discipline_id')) {
      context.handle(
        _disciplineIdMeta,
        disciplineId.isAcceptableOrUnknown(
          data['discipline_id']!,
          _disciplineIdMeta,
        ),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('due_at')) {
      context.handle(
        _dueAtMeta,
        dueAt.isAcceptableOrUnknown(data['due_at']!, _dueAtMeta),
      );
    }
    if (data.containsKey('completed_at')) {
      context.handle(
        _completedAtMeta,
        completedAt.isAcceptableOrUnknown(
          data['completed_at']!,
          _completedAtMeta,
        ),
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
  TaskRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TaskRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      disciplineId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}discipline_id'],
      ),
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      dueAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}due_at'],
      ),
      priority: $TasksTable.$converterpriority.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}priority'],
        )!,
      ),
      status: $TasksTable.$converterstatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}status'],
        )!,
      ),
      completedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}completed_at'],
      ),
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
  $TasksTable createAlias(String alias) {
    return $TasksTable(attachedDatabase, alias);
  }

  static TypeConverter<Priority, String> $converterpriority =
      const PriorityConverter();
  static TypeConverter<TaskStatus, String> $converterstatus =
      const TaskStatusConverter();
}

class TaskRow extends DataClass implements Insertable<TaskRow> {
  final String id;
  final String? disciplineId;
  final String title;
  final DateTime? dueAt;
  final Priority priority;
  final TaskStatus status;
  final DateTime? completedAt;
  final DateTime createdAt;
  final DateTime updatedAt;
  const TaskRow({
    required this.id,
    this.disciplineId,
    required this.title,
    this.dueAt,
    required this.priority,
    required this.status,
    this.completedAt,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || disciplineId != null) {
      map['discipline_id'] = Variable<String>(disciplineId);
    }
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || dueAt != null) {
      map['due_at'] = Variable<DateTime>(dueAt);
    }
    {
      map['priority'] = Variable<String>(
        $TasksTable.$converterpriority.toSql(priority),
      );
    }
    {
      map['status'] = Variable<String>(
        $TasksTable.$converterstatus.toSql(status),
      );
    }
    if (!nullToAbsent || completedAt != null) {
      map['completed_at'] = Variable<DateTime>(completedAt);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  TasksCompanion toCompanion(bool nullToAbsent) {
    return TasksCompanion(
      id: Value(id),
      disciplineId: disciplineId == null && nullToAbsent
          ? const Value.absent()
          : Value(disciplineId),
      title: Value(title),
      dueAt: dueAt == null && nullToAbsent
          ? const Value.absent()
          : Value(dueAt),
      priority: Value(priority),
      status: Value(status),
      completedAt: completedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(completedAt),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory TaskRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TaskRow(
      id: serializer.fromJson<String>(json['id']),
      disciplineId: serializer.fromJson<String?>(json['disciplineId']),
      title: serializer.fromJson<String>(json['title']),
      dueAt: serializer.fromJson<DateTime?>(json['dueAt']),
      priority: serializer.fromJson<Priority>(json['priority']),
      status: serializer.fromJson<TaskStatus>(json['status']),
      completedAt: serializer.fromJson<DateTime?>(json['completedAt']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'disciplineId': serializer.toJson<String?>(disciplineId),
      'title': serializer.toJson<String>(title),
      'dueAt': serializer.toJson<DateTime?>(dueAt),
      'priority': serializer.toJson<Priority>(priority),
      'status': serializer.toJson<TaskStatus>(status),
      'completedAt': serializer.toJson<DateTime?>(completedAt),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  TaskRow copyWith({
    String? id,
    Value<String?> disciplineId = const Value.absent(),
    String? title,
    Value<DateTime?> dueAt = const Value.absent(),
    Priority? priority,
    TaskStatus? status,
    Value<DateTime?> completedAt = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => TaskRow(
    id: id ?? this.id,
    disciplineId: disciplineId.present ? disciplineId.value : this.disciplineId,
    title: title ?? this.title,
    dueAt: dueAt.present ? dueAt.value : this.dueAt,
    priority: priority ?? this.priority,
    status: status ?? this.status,
    completedAt: completedAt.present ? completedAt.value : this.completedAt,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  TaskRow copyWithCompanion(TasksCompanion data) {
    return TaskRow(
      id: data.id.present ? data.id.value : this.id,
      disciplineId: data.disciplineId.present
          ? data.disciplineId.value
          : this.disciplineId,
      title: data.title.present ? data.title.value : this.title,
      dueAt: data.dueAt.present ? data.dueAt.value : this.dueAt,
      priority: data.priority.present ? data.priority.value : this.priority,
      status: data.status.present ? data.status.value : this.status,
      completedAt: data.completedAt.present
          ? data.completedAt.value
          : this.completedAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TaskRow(')
          ..write('id: $id, ')
          ..write('disciplineId: $disciplineId, ')
          ..write('title: $title, ')
          ..write('dueAt: $dueAt, ')
          ..write('priority: $priority, ')
          ..write('status: $status, ')
          ..write('completedAt: $completedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    disciplineId,
    title,
    dueAt,
    priority,
    status,
    completedAt,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TaskRow &&
          other.id == this.id &&
          other.disciplineId == this.disciplineId &&
          other.title == this.title &&
          other.dueAt == this.dueAt &&
          other.priority == this.priority &&
          other.status == this.status &&
          other.completedAt == this.completedAt &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class TasksCompanion extends UpdateCompanion<TaskRow> {
  final Value<String> id;
  final Value<String?> disciplineId;
  final Value<String> title;
  final Value<DateTime?> dueAt;
  final Value<Priority> priority;
  final Value<TaskStatus> status;
  final Value<DateTime?> completedAt;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const TasksCompanion({
    this.id = const Value.absent(),
    this.disciplineId = const Value.absent(),
    this.title = const Value.absent(),
    this.dueAt = const Value.absent(),
    this.priority = const Value.absent(),
    this.status = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TasksCompanion.insert({
    required String id,
    this.disciplineId = const Value.absent(),
    required String title,
    this.dueAt = const Value.absent(),
    required Priority priority,
    required TaskStatus status,
    this.completedAt = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       title = Value(title),
       priority = Value(priority),
       status = Value(status),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<TaskRow> custom({
    Expression<String>? id,
    Expression<String>? disciplineId,
    Expression<String>? title,
    Expression<DateTime>? dueAt,
    Expression<String>? priority,
    Expression<String>? status,
    Expression<DateTime>? completedAt,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (disciplineId != null) 'discipline_id': disciplineId,
      if (title != null) 'title': title,
      if (dueAt != null) 'due_at': dueAt,
      if (priority != null) 'priority': priority,
      if (status != null) 'status': status,
      if (completedAt != null) 'completed_at': completedAt,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TasksCompanion copyWith({
    Value<String>? id,
    Value<String?>? disciplineId,
    Value<String>? title,
    Value<DateTime?>? dueAt,
    Value<Priority>? priority,
    Value<TaskStatus>? status,
    Value<DateTime?>? completedAt,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return TasksCompanion(
      id: id ?? this.id,
      disciplineId: disciplineId ?? this.disciplineId,
      title: title ?? this.title,
      dueAt: dueAt ?? this.dueAt,
      priority: priority ?? this.priority,
      status: status ?? this.status,
      completedAt: completedAt ?? this.completedAt,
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
    if (disciplineId.present) {
      map['discipline_id'] = Variable<String>(disciplineId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (dueAt.present) {
      map['due_at'] = Variable<DateTime>(dueAt.value);
    }
    if (priority.present) {
      map['priority'] = Variable<String>(
        $TasksTable.$converterpriority.toSql(priority.value),
      );
    }
    if (status.present) {
      map['status'] = Variable<String>(
        $TasksTable.$converterstatus.toSql(status.value),
      );
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<DateTime>(completedAt.value);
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
    return (StringBuffer('TasksCompanion(')
          ..write('id: $id, ')
          ..write('disciplineId: $disciplineId, ')
          ..write('title: $title, ')
          ..write('dueAt: $dueAt, ')
          ..write('priority: $priority, ')
          ..write('status: $status, ')
          ..write('completedAt: $completedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $StudySessionsTable extends StudySessions
    with TableInfo<$StudySessionsTable, StudySessionRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StudySessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _disciplineIdMeta = const VerificationMeta(
    'disciplineId',
  );
  @override
  late final GeneratedColumn<String> disciplineId = GeneratedColumn<String>(
    'discipline_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES disciplines (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _startedAtMeta = const VerificationMeta(
    'startedAt',
  );
  @override
  late final GeneratedColumn<DateTime> startedAt = GeneratedColumn<DateTime>(
    'started_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endedAtMeta = const VerificationMeta(
    'endedAt',
  );
  @override
  late final GeneratedColumn<DateTime> endedAt = GeneratedColumn<DateTime>(
    'ended_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _minutesMeta = const VerificationMeta(
    'minutes',
  );
  @override
  late final GeneratedColumn<int> minutes = GeneratedColumn<int>(
    'minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _localDateMeta = const VerificationMeta(
    'localDate',
  );
  @override
  late final GeneratedColumn<String> localDate = GeneratedColumn<String>(
    'local_date',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 10,
      maxTextLength: 10,
    ),
    type: DriftSqlType.string,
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
  List<GeneratedColumn> get $columns => [
    id,
    disciplineId,
    startedAt,
    endedAt,
    minutes,
    localDate,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'study_sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<StudySessionRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('discipline_id')) {
      context.handle(
        _disciplineIdMeta,
        disciplineId.isAcceptableOrUnknown(
          data['discipline_id']!,
          _disciplineIdMeta,
        ),
      );
    }
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startedAtMeta);
    }
    if (data.containsKey('ended_at')) {
      context.handle(
        _endedAtMeta,
        endedAt.isAcceptableOrUnknown(data['ended_at']!, _endedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_endedAtMeta);
    }
    if (data.containsKey('minutes')) {
      context.handle(
        _minutesMeta,
        minutes.isAcceptableOrUnknown(data['minutes']!, _minutesMeta),
      );
    } else if (isInserting) {
      context.missing(_minutesMeta);
    }
    if (data.containsKey('local_date')) {
      context.handle(
        _localDateMeta,
        localDate.isAcceptableOrUnknown(data['local_date']!, _localDateMeta),
      );
    } else if (isInserting) {
      context.missing(_localDateMeta);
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
  StudySessionRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StudySessionRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      disciplineId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}discipline_id'],
      ),
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}started_at'],
      )!,
      endedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}ended_at'],
      )!,
      minutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}minutes'],
      )!,
      localDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_date'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $StudySessionsTable createAlias(String alias) {
    return $StudySessionsTable(attachedDatabase, alias);
  }
}

class StudySessionRow extends DataClass implements Insertable<StudySessionRow> {
  final String id;
  final String? disciplineId;
  final DateTime startedAt;
  final DateTime endedAt;
  final int minutes;
  final String localDate;
  final DateTime createdAt;
  const StudySessionRow({
    required this.id,
    this.disciplineId,
    required this.startedAt,
    required this.endedAt,
    required this.minutes,
    required this.localDate,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || disciplineId != null) {
      map['discipline_id'] = Variable<String>(disciplineId);
    }
    map['started_at'] = Variable<DateTime>(startedAt);
    map['ended_at'] = Variable<DateTime>(endedAt);
    map['minutes'] = Variable<int>(minutes);
    map['local_date'] = Variable<String>(localDate);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  StudySessionsCompanion toCompanion(bool nullToAbsent) {
    return StudySessionsCompanion(
      id: Value(id),
      disciplineId: disciplineId == null && nullToAbsent
          ? const Value.absent()
          : Value(disciplineId),
      startedAt: Value(startedAt),
      endedAt: Value(endedAt),
      minutes: Value(minutes),
      localDate: Value(localDate),
      createdAt: Value(createdAt),
    );
  }

  factory StudySessionRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StudySessionRow(
      id: serializer.fromJson<String>(json['id']),
      disciplineId: serializer.fromJson<String?>(json['disciplineId']),
      startedAt: serializer.fromJson<DateTime>(json['startedAt']),
      endedAt: serializer.fromJson<DateTime>(json['endedAt']),
      minutes: serializer.fromJson<int>(json['minutes']),
      localDate: serializer.fromJson<String>(json['localDate']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'disciplineId': serializer.toJson<String?>(disciplineId),
      'startedAt': serializer.toJson<DateTime>(startedAt),
      'endedAt': serializer.toJson<DateTime>(endedAt),
      'minutes': serializer.toJson<int>(minutes),
      'localDate': serializer.toJson<String>(localDate),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  StudySessionRow copyWith({
    String? id,
    Value<String?> disciplineId = const Value.absent(),
    DateTime? startedAt,
    DateTime? endedAt,
    int? minutes,
    String? localDate,
    DateTime? createdAt,
  }) => StudySessionRow(
    id: id ?? this.id,
    disciplineId: disciplineId.present ? disciplineId.value : this.disciplineId,
    startedAt: startedAt ?? this.startedAt,
    endedAt: endedAt ?? this.endedAt,
    minutes: minutes ?? this.minutes,
    localDate: localDate ?? this.localDate,
    createdAt: createdAt ?? this.createdAt,
  );
  StudySessionRow copyWithCompanion(StudySessionsCompanion data) {
    return StudySessionRow(
      id: data.id.present ? data.id.value : this.id,
      disciplineId: data.disciplineId.present
          ? data.disciplineId.value
          : this.disciplineId,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      endedAt: data.endedAt.present ? data.endedAt.value : this.endedAt,
      minutes: data.minutes.present ? data.minutes.value : this.minutes,
      localDate: data.localDate.present ? data.localDate.value : this.localDate,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StudySessionRow(')
          ..write('id: $id, ')
          ..write('disciplineId: $disciplineId, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('minutes: $minutes, ')
          ..write('localDate: $localDate, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    disciplineId,
    startedAt,
    endedAt,
    minutes,
    localDate,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StudySessionRow &&
          other.id == this.id &&
          other.disciplineId == this.disciplineId &&
          other.startedAt == this.startedAt &&
          other.endedAt == this.endedAt &&
          other.minutes == this.minutes &&
          other.localDate == this.localDate &&
          other.createdAt == this.createdAt);
}

class StudySessionsCompanion extends UpdateCompanion<StudySessionRow> {
  final Value<String> id;
  final Value<String?> disciplineId;
  final Value<DateTime> startedAt;
  final Value<DateTime> endedAt;
  final Value<int> minutes;
  final Value<String> localDate;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const StudySessionsCompanion({
    this.id = const Value.absent(),
    this.disciplineId = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.endedAt = const Value.absent(),
    this.minutes = const Value.absent(),
    this.localDate = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  StudySessionsCompanion.insert({
    required String id,
    this.disciplineId = const Value.absent(),
    required DateTime startedAt,
    required DateTime endedAt,
    required int minutes,
    required String localDate,
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       startedAt = Value(startedAt),
       endedAt = Value(endedAt),
       minutes = Value(minutes),
       localDate = Value(localDate),
       createdAt = Value(createdAt);
  static Insertable<StudySessionRow> custom({
    Expression<String>? id,
    Expression<String>? disciplineId,
    Expression<DateTime>? startedAt,
    Expression<DateTime>? endedAt,
    Expression<int>? minutes,
    Expression<String>? localDate,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (disciplineId != null) 'discipline_id': disciplineId,
      if (startedAt != null) 'started_at': startedAt,
      if (endedAt != null) 'ended_at': endedAt,
      if (minutes != null) 'minutes': minutes,
      if (localDate != null) 'local_date': localDate,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  StudySessionsCompanion copyWith({
    Value<String>? id,
    Value<String?>? disciplineId,
    Value<DateTime>? startedAt,
    Value<DateTime>? endedAt,
    Value<int>? minutes,
    Value<String>? localDate,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return StudySessionsCompanion(
      id: id ?? this.id,
      disciplineId: disciplineId ?? this.disciplineId,
      startedAt: startedAt ?? this.startedAt,
      endedAt: endedAt ?? this.endedAt,
      minutes: minutes ?? this.minutes,
      localDate: localDate ?? this.localDate,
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
    if (disciplineId.present) {
      map['discipline_id'] = Variable<String>(disciplineId.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (endedAt.present) {
      map['ended_at'] = Variable<DateTime>(endedAt.value);
    }
    if (minutes.present) {
      map['minutes'] = Variable<int>(minutes.value);
    }
    if (localDate.present) {
      map['local_date'] = Variable<String>(localDate.value);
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
    return (StringBuffer('StudySessionsCompanion(')
          ..write('id: $id, ')
          ..write('disciplineId: $disciplineId, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('minutes: $minutes, ')
          ..write('localDate: $localDate, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PomodoroStatesTable extends PomodoroStates
    with TableInfo<$PomodoroStatesTable, PomodoroStateRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PomodoroStatesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL CHECK (id = 1)',
  );
  static const VerificationMeta _disciplineIdMeta = const VerificationMeta(
    'disciplineId',
  );
  @override
  late final GeneratedColumn<String> disciplineId = GeneratedColumn<String>(
    'discipline_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES disciplines (id) ON DELETE SET NULL',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<PomodoroPhase, String> phase =
      GeneratedColumn<String>(
        'phase',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<PomodoroPhase>($PomodoroStatesTable.$converterphase);
  @override
  late final GeneratedColumnWithTypeConverter<PomodoroStatus, String> status =
      GeneratedColumn<String>(
        'status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<PomodoroStatus>($PomodoroStatesTable.$converterstatus);
  static const VerificationMeta _plannedMinutesMeta = const VerificationMeta(
    'plannedMinutes',
  );
  @override
  late final GeneratedColumn<int> plannedMinutes = GeneratedColumn<int>(
    'planned_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _phaseStartedAtMeta = const VerificationMeta(
    'phaseStartedAt',
  );
  @override
  late final GeneratedColumn<DateTime> phaseStartedAt =
      GeneratedColumn<DateTime>(
        'phase_started_at',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _lastResumedAtMeta = const VerificationMeta(
    'lastResumedAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastResumedAt =
      GeneratedColumn<DateTime>(
        'last_resumed_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _accumulatedSecondsMeta =
      const VerificationMeta('accumulatedSeconds');
  @override
  late final GeneratedColumn<int> accumulatedSeconds = GeneratedColumn<int>(
    'accumulated_seconds',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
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
    disciplineId,
    phase,
    status,
    plannedMinutes,
    phaseStartedAt,
    lastResumedAt,
    accumulatedSeconds,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pomodoro_state';
  @override
  VerificationContext validateIntegrity(
    Insertable<PomodoroStateRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('discipline_id')) {
      context.handle(
        _disciplineIdMeta,
        disciplineId.isAcceptableOrUnknown(
          data['discipline_id']!,
          _disciplineIdMeta,
        ),
      );
    }
    if (data.containsKey('planned_minutes')) {
      context.handle(
        _plannedMinutesMeta,
        plannedMinutes.isAcceptableOrUnknown(
          data['planned_minutes']!,
          _plannedMinutesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_plannedMinutesMeta);
    }
    if (data.containsKey('phase_started_at')) {
      context.handle(
        _phaseStartedAtMeta,
        phaseStartedAt.isAcceptableOrUnknown(
          data['phase_started_at']!,
          _phaseStartedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_phaseStartedAtMeta);
    }
    if (data.containsKey('last_resumed_at')) {
      context.handle(
        _lastResumedAtMeta,
        lastResumedAt.isAcceptableOrUnknown(
          data['last_resumed_at']!,
          _lastResumedAtMeta,
        ),
      );
    }
    if (data.containsKey('accumulated_seconds')) {
      context.handle(
        _accumulatedSecondsMeta,
        accumulatedSeconds.isAcceptableOrUnknown(
          data['accumulated_seconds']!,
          _accumulatedSecondsMeta,
        ),
      );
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
  PomodoroStateRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PomodoroStateRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      disciplineId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}discipline_id'],
      ),
      phase: $PomodoroStatesTable.$converterphase.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}phase'],
        )!,
      ),
      status: $PomodoroStatesTable.$converterstatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}status'],
        )!,
      ),
      plannedMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}planned_minutes'],
      )!,
      phaseStartedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}phase_started_at'],
      )!,
      lastResumedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_resumed_at'],
      ),
      accumulatedSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}accumulated_seconds'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $PomodoroStatesTable createAlias(String alias) {
    return $PomodoroStatesTable(attachedDatabase, alias);
  }

  static TypeConverter<PomodoroPhase, String> $converterphase =
      const PomodoroPhaseConverter();
  static TypeConverter<PomodoroStatus, String> $converterstatus =
      const PomodoroStatusConverter();
}

class PomodoroStateRow extends DataClass
    implements Insertable<PomodoroStateRow> {
  final int id;
  final String? disciplineId;
  final PomodoroPhase phase;
  final PomodoroStatus status;
  final int plannedMinutes;
  final DateTime phaseStartedAt;
  final DateTime? lastResumedAt;
  final int accumulatedSeconds;
  final DateTime updatedAt;
  const PomodoroStateRow({
    required this.id,
    this.disciplineId,
    required this.phase,
    required this.status,
    required this.plannedMinutes,
    required this.phaseStartedAt,
    this.lastResumedAt,
    required this.accumulatedSeconds,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || disciplineId != null) {
      map['discipline_id'] = Variable<String>(disciplineId);
    }
    {
      map['phase'] = Variable<String>(
        $PomodoroStatesTable.$converterphase.toSql(phase),
      );
    }
    {
      map['status'] = Variable<String>(
        $PomodoroStatesTable.$converterstatus.toSql(status),
      );
    }
    map['planned_minutes'] = Variable<int>(plannedMinutes);
    map['phase_started_at'] = Variable<DateTime>(phaseStartedAt);
    if (!nullToAbsent || lastResumedAt != null) {
      map['last_resumed_at'] = Variable<DateTime>(lastResumedAt);
    }
    map['accumulated_seconds'] = Variable<int>(accumulatedSeconds);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  PomodoroStatesCompanion toCompanion(bool nullToAbsent) {
    return PomodoroStatesCompanion(
      id: Value(id),
      disciplineId: disciplineId == null && nullToAbsent
          ? const Value.absent()
          : Value(disciplineId),
      phase: Value(phase),
      status: Value(status),
      plannedMinutes: Value(plannedMinutes),
      phaseStartedAt: Value(phaseStartedAt),
      lastResumedAt: lastResumedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastResumedAt),
      accumulatedSeconds: Value(accumulatedSeconds),
      updatedAt: Value(updatedAt),
    );
  }

  factory PomodoroStateRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PomodoroStateRow(
      id: serializer.fromJson<int>(json['id']),
      disciplineId: serializer.fromJson<String?>(json['disciplineId']),
      phase: serializer.fromJson<PomodoroPhase>(json['phase']),
      status: serializer.fromJson<PomodoroStatus>(json['status']),
      plannedMinutes: serializer.fromJson<int>(json['plannedMinutes']),
      phaseStartedAt: serializer.fromJson<DateTime>(json['phaseStartedAt']),
      lastResumedAt: serializer.fromJson<DateTime?>(json['lastResumedAt']),
      accumulatedSeconds: serializer.fromJson<int>(json['accumulatedSeconds']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'disciplineId': serializer.toJson<String?>(disciplineId),
      'phase': serializer.toJson<PomodoroPhase>(phase),
      'status': serializer.toJson<PomodoroStatus>(status),
      'plannedMinutes': serializer.toJson<int>(plannedMinutes),
      'phaseStartedAt': serializer.toJson<DateTime>(phaseStartedAt),
      'lastResumedAt': serializer.toJson<DateTime?>(lastResumedAt),
      'accumulatedSeconds': serializer.toJson<int>(accumulatedSeconds),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  PomodoroStateRow copyWith({
    int? id,
    Value<String?> disciplineId = const Value.absent(),
    PomodoroPhase? phase,
    PomodoroStatus? status,
    int? plannedMinutes,
    DateTime? phaseStartedAt,
    Value<DateTime?> lastResumedAt = const Value.absent(),
    int? accumulatedSeconds,
    DateTime? updatedAt,
  }) => PomodoroStateRow(
    id: id ?? this.id,
    disciplineId: disciplineId.present ? disciplineId.value : this.disciplineId,
    phase: phase ?? this.phase,
    status: status ?? this.status,
    plannedMinutes: plannedMinutes ?? this.plannedMinutes,
    phaseStartedAt: phaseStartedAt ?? this.phaseStartedAt,
    lastResumedAt: lastResumedAt.present
        ? lastResumedAt.value
        : this.lastResumedAt,
    accumulatedSeconds: accumulatedSeconds ?? this.accumulatedSeconds,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  PomodoroStateRow copyWithCompanion(PomodoroStatesCompanion data) {
    return PomodoroStateRow(
      id: data.id.present ? data.id.value : this.id,
      disciplineId: data.disciplineId.present
          ? data.disciplineId.value
          : this.disciplineId,
      phase: data.phase.present ? data.phase.value : this.phase,
      status: data.status.present ? data.status.value : this.status,
      plannedMinutes: data.plannedMinutes.present
          ? data.plannedMinutes.value
          : this.plannedMinutes,
      phaseStartedAt: data.phaseStartedAt.present
          ? data.phaseStartedAt.value
          : this.phaseStartedAt,
      lastResumedAt: data.lastResumedAt.present
          ? data.lastResumedAt.value
          : this.lastResumedAt,
      accumulatedSeconds: data.accumulatedSeconds.present
          ? data.accumulatedSeconds.value
          : this.accumulatedSeconds,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PomodoroStateRow(')
          ..write('id: $id, ')
          ..write('disciplineId: $disciplineId, ')
          ..write('phase: $phase, ')
          ..write('status: $status, ')
          ..write('plannedMinutes: $plannedMinutes, ')
          ..write('phaseStartedAt: $phaseStartedAt, ')
          ..write('lastResumedAt: $lastResumedAt, ')
          ..write('accumulatedSeconds: $accumulatedSeconds, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    disciplineId,
    phase,
    status,
    plannedMinutes,
    phaseStartedAt,
    lastResumedAt,
    accumulatedSeconds,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PomodoroStateRow &&
          other.id == this.id &&
          other.disciplineId == this.disciplineId &&
          other.phase == this.phase &&
          other.status == this.status &&
          other.plannedMinutes == this.plannedMinutes &&
          other.phaseStartedAt == this.phaseStartedAt &&
          other.lastResumedAt == this.lastResumedAt &&
          other.accumulatedSeconds == this.accumulatedSeconds &&
          other.updatedAt == this.updatedAt);
}

class PomodoroStatesCompanion extends UpdateCompanion<PomodoroStateRow> {
  final Value<int> id;
  final Value<String?> disciplineId;
  final Value<PomodoroPhase> phase;
  final Value<PomodoroStatus> status;
  final Value<int> plannedMinutes;
  final Value<DateTime> phaseStartedAt;
  final Value<DateTime?> lastResumedAt;
  final Value<int> accumulatedSeconds;
  final Value<DateTime> updatedAt;
  const PomodoroStatesCompanion({
    this.id = const Value.absent(),
    this.disciplineId = const Value.absent(),
    this.phase = const Value.absent(),
    this.status = const Value.absent(),
    this.plannedMinutes = const Value.absent(),
    this.phaseStartedAt = const Value.absent(),
    this.lastResumedAt = const Value.absent(),
    this.accumulatedSeconds = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  PomodoroStatesCompanion.insert({
    this.id = const Value.absent(),
    this.disciplineId = const Value.absent(),
    required PomodoroPhase phase,
    required PomodoroStatus status,
    required int plannedMinutes,
    required DateTime phaseStartedAt,
    this.lastResumedAt = const Value.absent(),
    this.accumulatedSeconds = const Value.absent(),
    required DateTime updatedAt,
  }) : phase = Value(phase),
       status = Value(status),
       plannedMinutes = Value(plannedMinutes),
       phaseStartedAt = Value(phaseStartedAt),
       updatedAt = Value(updatedAt);
  static Insertable<PomodoroStateRow> custom({
    Expression<int>? id,
    Expression<String>? disciplineId,
    Expression<String>? phase,
    Expression<String>? status,
    Expression<int>? plannedMinutes,
    Expression<DateTime>? phaseStartedAt,
    Expression<DateTime>? lastResumedAt,
    Expression<int>? accumulatedSeconds,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (disciplineId != null) 'discipline_id': disciplineId,
      if (phase != null) 'phase': phase,
      if (status != null) 'status': status,
      if (plannedMinutes != null) 'planned_minutes': plannedMinutes,
      if (phaseStartedAt != null) 'phase_started_at': phaseStartedAt,
      if (lastResumedAt != null) 'last_resumed_at': lastResumedAt,
      if (accumulatedSeconds != null) 'accumulated_seconds': accumulatedSeconds,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  PomodoroStatesCompanion copyWith({
    Value<int>? id,
    Value<String?>? disciplineId,
    Value<PomodoroPhase>? phase,
    Value<PomodoroStatus>? status,
    Value<int>? plannedMinutes,
    Value<DateTime>? phaseStartedAt,
    Value<DateTime?>? lastResumedAt,
    Value<int>? accumulatedSeconds,
    Value<DateTime>? updatedAt,
  }) {
    return PomodoroStatesCompanion(
      id: id ?? this.id,
      disciplineId: disciplineId ?? this.disciplineId,
      phase: phase ?? this.phase,
      status: status ?? this.status,
      plannedMinutes: plannedMinutes ?? this.plannedMinutes,
      phaseStartedAt: phaseStartedAt ?? this.phaseStartedAt,
      lastResumedAt: lastResumedAt ?? this.lastResumedAt,
      accumulatedSeconds: accumulatedSeconds ?? this.accumulatedSeconds,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (disciplineId.present) {
      map['discipline_id'] = Variable<String>(disciplineId.value);
    }
    if (phase.present) {
      map['phase'] = Variable<String>(
        $PomodoroStatesTable.$converterphase.toSql(phase.value),
      );
    }
    if (status.present) {
      map['status'] = Variable<String>(
        $PomodoroStatesTable.$converterstatus.toSql(status.value),
      );
    }
    if (plannedMinutes.present) {
      map['planned_minutes'] = Variable<int>(plannedMinutes.value);
    }
    if (phaseStartedAt.present) {
      map['phase_started_at'] = Variable<DateTime>(phaseStartedAt.value);
    }
    if (lastResumedAt.present) {
      map['last_resumed_at'] = Variable<DateTime>(lastResumedAt.value);
    }
    if (accumulatedSeconds.present) {
      map['accumulated_seconds'] = Variable<int>(accumulatedSeconds.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PomodoroStatesCompanion(')
          ..write('id: $id, ')
          ..write('disciplineId: $disciplineId, ')
          ..write('phase: $phase, ')
          ..write('status: $status, ')
          ..write('plannedMinutes: $plannedMinutes, ')
          ..write('phaseStartedAt: $phaseStartedAt, ')
          ..write('lastResumedAt: $lastResumedAt, ')
          ..write('accumulatedSeconds: $accumulatedSeconds, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $SettingsTable extends Settings
    with TableInfo<$SettingsTable, SettingsRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL CHECK (id = 1)',
  );
  static const VerificationMeta _weeklyGoalMinutesMeta = const VerificationMeta(
    'weeklyGoalMinutes',
  );
  @override
  late final GeneratedColumn<int> weeklyGoalMinutes = GeneratedColumn<int>(
    'weekly_goal_minutes',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _focusMinutesMeta = const VerificationMeta(
    'focusMinutes',
  );
  @override
  late final GeneratedColumn<int> focusMinutes = GeneratedColumn<int>(
    'focus_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(25),
  );
  static const VerificationMeta _breakMinutesMeta = const VerificationMeta(
    'breakMinutes',
  );
  @override
  late final GeneratedColumn<int> breakMinutes = GeneratedColumn<int>(
    'break_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(5),
  );
  static const VerificationMeta _remindDayBeforeMeta = const VerificationMeta(
    'remindDayBefore',
  );
  @override
  late final GeneratedColumn<bool> remindDayBefore = GeneratedColumn<bool>(
    'remind_day_before',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("remind_day_before" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _remindHourBeforeMeta = const VerificationMeta(
    'remindHourBefore',
  );
  @override
  late final GeneratedColumn<bool> remindHourBefore = GeneratedColumn<bool>(
    'remind_hour_before',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("remind_hour_before" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _dayBeforeOffsetMinutesMeta =
      const VerificationMeta('dayBeforeOffsetMinutes');
  @override
  late final GeneratedColumn<int> dayBeforeOffsetMinutes = GeneratedColumn<int>(
    'day_before_offset_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1440),
  );
  static const VerificationMeta _hourBeforeOffsetMinutesMeta =
      const VerificationMeta('hourBeforeOffsetMinutes');
  @override
  late final GeneratedColumn<int> hourBeforeOffsetMinutes =
      GeneratedColumn<int>(
        'hour_before_offset_minutes',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
        defaultValue: const Constant(60),
      );
  static const VerificationMeta _notificationsEnabledMeta =
      const VerificationMeta('notificationsEnabled');
  @override
  late final GeneratedColumn<bool> notificationsEnabled = GeneratedColumn<bool>(
    'notifications_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("notifications_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _lastCelebratedWeekStartMeta =
      const VerificationMeta('lastCelebratedWeekStart');
  @override
  late final GeneratedColumn<DateTime> lastCelebratedWeekStart =
      GeneratedColumn<DateTime>(
        'last_celebrated_week_start',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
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
    weeklyGoalMinutes,
    focusMinutes,
    breakMinutes,
    remindDayBefore,
    remindHourBefore,
    dayBeforeOffsetMinutes,
    hourBeforeOffsetMinutes,
    notificationsEnabled,
    lastCelebratedWeekStart,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<SettingsRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('weekly_goal_minutes')) {
      context.handle(
        _weeklyGoalMinutesMeta,
        weeklyGoalMinutes.isAcceptableOrUnknown(
          data['weekly_goal_minutes']!,
          _weeklyGoalMinutesMeta,
        ),
      );
    }
    if (data.containsKey('focus_minutes')) {
      context.handle(
        _focusMinutesMeta,
        focusMinutes.isAcceptableOrUnknown(
          data['focus_minutes']!,
          _focusMinutesMeta,
        ),
      );
    }
    if (data.containsKey('break_minutes')) {
      context.handle(
        _breakMinutesMeta,
        breakMinutes.isAcceptableOrUnknown(
          data['break_minutes']!,
          _breakMinutesMeta,
        ),
      );
    }
    if (data.containsKey('remind_day_before')) {
      context.handle(
        _remindDayBeforeMeta,
        remindDayBefore.isAcceptableOrUnknown(
          data['remind_day_before']!,
          _remindDayBeforeMeta,
        ),
      );
    }
    if (data.containsKey('remind_hour_before')) {
      context.handle(
        _remindHourBeforeMeta,
        remindHourBefore.isAcceptableOrUnknown(
          data['remind_hour_before']!,
          _remindHourBeforeMeta,
        ),
      );
    }
    if (data.containsKey('day_before_offset_minutes')) {
      context.handle(
        _dayBeforeOffsetMinutesMeta,
        dayBeforeOffsetMinutes.isAcceptableOrUnknown(
          data['day_before_offset_minutes']!,
          _dayBeforeOffsetMinutesMeta,
        ),
      );
    }
    if (data.containsKey('hour_before_offset_minutes')) {
      context.handle(
        _hourBeforeOffsetMinutesMeta,
        hourBeforeOffsetMinutes.isAcceptableOrUnknown(
          data['hour_before_offset_minutes']!,
          _hourBeforeOffsetMinutesMeta,
        ),
      );
    }
    if (data.containsKey('notifications_enabled')) {
      context.handle(
        _notificationsEnabledMeta,
        notificationsEnabled.isAcceptableOrUnknown(
          data['notifications_enabled']!,
          _notificationsEnabledMeta,
        ),
      );
    }
    if (data.containsKey('last_celebrated_week_start')) {
      context.handle(
        _lastCelebratedWeekStartMeta,
        lastCelebratedWeekStart.isAcceptableOrUnknown(
          data['last_celebrated_week_start']!,
          _lastCelebratedWeekStartMeta,
        ),
      );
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
  SettingsRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SettingsRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      weeklyGoalMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}weekly_goal_minutes'],
      ),
      focusMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}focus_minutes'],
      )!,
      breakMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}break_minutes'],
      )!,
      remindDayBefore: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}remind_day_before'],
      )!,
      remindHourBefore: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}remind_hour_before'],
      )!,
      dayBeforeOffsetMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}day_before_offset_minutes'],
      )!,
      hourBeforeOffsetMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hour_before_offset_minutes'],
      )!,
      notificationsEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}notifications_enabled'],
      )!,
      lastCelebratedWeekStart: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_celebrated_week_start'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $SettingsTable createAlias(String alias) {
    return $SettingsTable(attachedDatabase, alias);
  }
}

class SettingsRow extends DataClass implements Insertable<SettingsRow> {
  final int id;
  final int? weeklyGoalMinutes;
  final int focusMinutes;
  final int breakMinutes;
  final bool remindDayBefore;
  final bool remindHourBefore;
  final int dayBeforeOffsetMinutes;
  final int hourBeforeOffsetMinutes;
  final bool notificationsEnabled;
  final DateTime? lastCelebratedWeekStart;
  final DateTime updatedAt;
  const SettingsRow({
    required this.id,
    this.weeklyGoalMinutes,
    required this.focusMinutes,
    required this.breakMinutes,
    required this.remindDayBefore,
    required this.remindHourBefore,
    required this.dayBeforeOffsetMinutes,
    required this.hourBeforeOffsetMinutes,
    required this.notificationsEnabled,
    this.lastCelebratedWeekStart,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || weeklyGoalMinutes != null) {
      map['weekly_goal_minutes'] = Variable<int>(weeklyGoalMinutes);
    }
    map['focus_minutes'] = Variable<int>(focusMinutes);
    map['break_minutes'] = Variable<int>(breakMinutes);
    map['remind_day_before'] = Variable<bool>(remindDayBefore);
    map['remind_hour_before'] = Variable<bool>(remindHourBefore);
    map['day_before_offset_minutes'] = Variable<int>(dayBeforeOffsetMinutes);
    map['hour_before_offset_minutes'] = Variable<int>(hourBeforeOffsetMinutes);
    map['notifications_enabled'] = Variable<bool>(notificationsEnabled);
    if (!nullToAbsent || lastCelebratedWeekStart != null) {
      map['last_celebrated_week_start'] = Variable<DateTime>(
        lastCelebratedWeekStart,
      );
    }
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  SettingsCompanion toCompanion(bool nullToAbsent) {
    return SettingsCompanion(
      id: Value(id),
      weeklyGoalMinutes: weeklyGoalMinutes == null && nullToAbsent
          ? const Value.absent()
          : Value(weeklyGoalMinutes),
      focusMinutes: Value(focusMinutes),
      breakMinutes: Value(breakMinutes),
      remindDayBefore: Value(remindDayBefore),
      remindHourBefore: Value(remindHourBefore),
      dayBeforeOffsetMinutes: Value(dayBeforeOffsetMinutes),
      hourBeforeOffsetMinutes: Value(hourBeforeOffsetMinutes),
      notificationsEnabled: Value(notificationsEnabled),
      lastCelebratedWeekStart: lastCelebratedWeekStart == null && nullToAbsent
          ? const Value.absent()
          : Value(lastCelebratedWeekStart),
      updatedAt: Value(updatedAt),
    );
  }

  factory SettingsRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SettingsRow(
      id: serializer.fromJson<int>(json['id']),
      weeklyGoalMinutes: serializer.fromJson<int?>(json['weeklyGoalMinutes']),
      focusMinutes: serializer.fromJson<int>(json['focusMinutes']),
      breakMinutes: serializer.fromJson<int>(json['breakMinutes']),
      remindDayBefore: serializer.fromJson<bool>(json['remindDayBefore']),
      remindHourBefore: serializer.fromJson<bool>(json['remindHourBefore']),
      dayBeforeOffsetMinutes: serializer.fromJson<int>(
        json['dayBeforeOffsetMinutes'],
      ),
      hourBeforeOffsetMinutes: serializer.fromJson<int>(
        json['hourBeforeOffsetMinutes'],
      ),
      notificationsEnabled: serializer.fromJson<bool>(
        json['notificationsEnabled'],
      ),
      lastCelebratedWeekStart: serializer.fromJson<DateTime?>(
        json['lastCelebratedWeekStart'],
      ),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'weeklyGoalMinutes': serializer.toJson<int?>(weeklyGoalMinutes),
      'focusMinutes': serializer.toJson<int>(focusMinutes),
      'breakMinutes': serializer.toJson<int>(breakMinutes),
      'remindDayBefore': serializer.toJson<bool>(remindDayBefore),
      'remindHourBefore': serializer.toJson<bool>(remindHourBefore),
      'dayBeforeOffsetMinutes': serializer.toJson<int>(dayBeforeOffsetMinutes),
      'hourBeforeOffsetMinutes': serializer.toJson<int>(
        hourBeforeOffsetMinutes,
      ),
      'notificationsEnabled': serializer.toJson<bool>(notificationsEnabled),
      'lastCelebratedWeekStart': serializer.toJson<DateTime?>(
        lastCelebratedWeekStart,
      ),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  SettingsRow copyWith({
    int? id,
    Value<int?> weeklyGoalMinutes = const Value.absent(),
    int? focusMinutes,
    int? breakMinutes,
    bool? remindDayBefore,
    bool? remindHourBefore,
    int? dayBeforeOffsetMinutes,
    int? hourBeforeOffsetMinutes,
    bool? notificationsEnabled,
    Value<DateTime?> lastCelebratedWeekStart = const Value.absent(),
    DateTime? updatedAt,
  }) => SettingsRow(
    id: id ?? this.id,
    weeklyGoalMinutes: weeklyGoalMinutes.present
        ? weeklyGoalMinutes.value
        : this.weeklyGoalMinutes,
    focusMinutes: focusMinutes ?? this.focusMinutes,
    breakMinutes: breakMinutes ?? this.breakMinutes,
    remindDayBefore: remindDayBefore ?? this.remindDayBefore,
    remindHourBefore: remindHourBefore ?? this.remindHourBefore,
    dayBeforeOffsetMinutes:
        dayBeforeOffsetMinutes ?? this.dayBeforeOffsetMinutes,
    hourBeforeOffsetMinutes:
        hourBeforeOffsetMinutes ?? this.hourBeforeOffsetMinutes,
    notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
    lastCelebratedWeekStart: lastCelebratedWeekStart.present
        ? lastCelebratedWeekStart.value
        : this.lastCelebratedWeekStart,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  SettingsRow copyWithCompanion(SettingsCompanion data) {
    return SettingsRow(
      id: data.id.present ? data.id.value : this.id,
      weeklyGoalMinutes: data.weeklyGoalMinutes.present
          ? data.weeklyGoalMinutes.value
          : this.weeklyGoalMinutes,
      focusMinutes: data.focusMinutes.present
          ? data.focusMinutes.value
          : this.focusMinutes,
      breakMinutes: data.breakMinutes.present
          ? data.breakMinutes.value
          : this.breakMinutes,
      remindDayBefore: data.remindDayBefore.present
          ? data.remindDayBefore.value
          : this.remindDayBefore,
      remindHourBefore: data.remindHourBefore.present
          ? data.remindHourBefore.value
          : this.remindHourBefore,
      dayBeforeOffsetMinutes: data.dayBeforeOffsetMinutes.present
          ? data.dayBeforeOffsetMinutes.value
          : this.dayBeforeOffsetMinutes,
      hourBeforeOffsetMinutes: data.hourBeforeOffsetMinutes.present
          ? data.hourBeforeOffsetMinutes.value
          : this.hourBeforeOffsetMinutes,
      notificationsEnabled: data.notificationsEnabled.present
          ? data.notificationsEnabled.value
          : this.notificationsEnabled,
      lastCelebratedWeekStart: data.lastCelebratedWeekStart.present
          ? data.lastCelebratedWeekStart.value
          : this.lastCelebratedWeekStart,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SettingsRow(')
          ..write('id: $id, ')
          ..write('weeklyGoalMinutes: $weeklyGoalMinutes, ')
          ..write('focusMinutes: $focusMinutes, ')
          ..write('breakMinutes: $breakMinutes, ')
          ..write('remindDayBefore: $remindDayBefore, ')
          ..write('remindHourBefore: $remindHourBefore, ')
          ..write('dayBeforeOffsetMinutes: $dayBeforeOffsetMinutes, ')
          ..write('hourBeforeOffsetMinutes: $hourBeforeOffsetMinutes, ')
          ..write('notificationsEnabled: $notificationsEnabled, ')
          ..write('lastCelebratedWeekStart: $lastCelebratedWeekStart, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    weeklyGoalMinutes,
    focusMinutes,
    breakMinutes,
    remindDayBefore,
    remindHourBefore,
    dayBeforeOffsetMinutes,
    hourBeforeOffsetMinutes,
    notificationsEnabled,
    lastCelebratedWeekStart,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SettingsRow &&
          other.id == this.id &&
          other.weeklyGoalMinutes == this.weeklyGoalMinutes &&
          other.focusMinutes == this.focusMinutes &&
          other.breakMinutes == this.breakMinutes &&
          other.remindDayBefore == this.remindDayBefore &&
          other.remindHourBefore == this.remindHourBefore &&
          other.dayBeforeOffsetMinutes == this.dayBeforeOffsetMinutes &&
          other.hourBeforeOffsetMinutes == this.hourBeforeOffsetMinutes &&
          other.notificationsEnabled == this.notificationsEnabled &&
          other.lastCelebratedWeekStart == this.lastCelebratedWeekStart &&
          other.updatedAt == this.updatedAt);
}

class SettingsCompanion extends UpdateCompanion<SettingsRow> {
  final Value<int> id;
  final Value<int?> weeklyGoalMinutes;
  final Value<int> focusMinutes;
  final Value<int> breakMinutes;
  final Value<bool> remindDayBefore;
  final Value<bool> remindHourBefore;
  final Value<int> dayBeforeOffsetMinutes;
  final Value<int> hourBeforeOffsetMinutes;
  final Value<bool> notificationsEnabled;
  final Value<DateTime?> lastCelebratedWeekStart;
  final Value<DateTime> updatedAt;
  const SettingsCompanion({
    this.id = const Value.absent(),
    this.weeklyGoalMinutes = const Value.absent(),
    this.focusMinutes = const Value.absent(),
    this.breakMinutes = const Value.absent(),
    this.remindDayBefore = const Value.absent(),
    this.remindHourBefore = const Value.absent(),
    this.dayBeforeOffsetMinutes = const Value.absent(),
    this.hourBeforeOffsetMinutes = const Value.absent(),
    this.notificationsEnabled = const Value.absent(),
    this.lastCelebratedWeekStart = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  SettingsCompanion.insert({
    this.id = const Value.absent(),
    this.weeklyGoalMinutes = const Value.absent(),
    this.focusMinutes = const Value.absent(),
    this.breakMinutes = const Value.absent(),
    this.remindDayBefore = const Value.absent(),
    this.remindHourBefore = const Value.absent(),
    this.dayBeforeOffsetMinutes = const Value.absent(),
    this.hourBeforeOffsetMinutes = const Value.absent(),
    this.notificationsEnabled = const Value.absent(),
    this.lastCelebratedWeekStart = const Value.absent(),
    required DateTime updatedAt,
  }) : updatedAt = Value(updatedAt);
  static Insertable<SettingsRow> custom({
    Expression<int>? id,
    Expression<int>? weeklyGoalMinutes,
    Expression<int>? focusMinutes,
    Expression<int>? breakMinutes,
    Expression<bool>? remindDayBefore,
    Expression<bool>? remindHourBefore,
    Expression<int>? dayBeforeOffsetMinutes,
    Expression<int>? hourBeforeOffsetMinutes,
    Expression<bool>? notificationsEnabled,
    Expression<DateTime>? lastCelebratedWeekStart,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (weeklyGoalMinutes != null) 'weekly_goal_minutes': weeklyGoalMinutes,
      if (focusMinutes != null) 'focus_minutes': focusMinutes,
      if (breakMinutes != null) 'break_minutes': breakMinutes,
      if (remindDayBefore != null) 'remind_day_before': remindDayBefore,
      if (remindHourBefore != null) 'remind_hour_before': remindHourBefore,
      if (dayBeforeOffsetMinutes != null)
        'day_before_offset_minutes': dayBeforeOffsetMinutes,
      if (hourBeforeOffsetMinutes != null)
        'hour_before_offset_minutes': hourBeforeOffsetMinutes,
      if (notificationsEnabled != null)
        'notifications_enabled': notificationsEnabled,
      if (lastCelebratedWeekStart != null)
        'last_celebrated_week_start': lastCelebratedWeekStart,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  SettingsCompanion copyWith({
    Value<int>? id,
    Value<int?>? weeklyGoalMinutes,
    Value<int>? focusMinutes,
    Value<int>? breakMinutes,
    Value<bool>? remindDayBefore,
    Value<bool>? remindHourBefore,
    Value<int>? dayBeforeOffsetMinutes,
    Value<int>? hourBeforeOffsetMinutes,
    Value<bool>? notificationsEnabled,
    Value<DateTime?>? lastCelebratedWeekStart,
    Value<DateTime>? updatedAt,
  }) {
    return SettingsCompanion(
      id: id ?? this.id,
      weeklyGoalMinutes: weeklyGoalMinutes ?? this.weeklyGoalMinutes,
      focusMinutes: focusMinutes ?? this.focusMinutes,
      breakMinutes: breakMinutes ?? this.breakMinutes,
      remindDayBefore: remindDayBefore ?? this.remindDayBefore,
      remindHourBefore: remindHourBefore ?? this.remindHourBefore,
      dayBeforeOffsetMinutes:
          dayBeforeOffsetMinutes ?? this.dayBeforeOffsetMinutes,
      hourBeforeOffsetMinutes:
          hourBeforeOffsetMinutes ?? this.hourBeforeOffsetMinutes,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      lastCelebratedWeekStart:
          lastCelebratedWeekStart ?? this.lastCelebratedWeekStart,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (weeklyGoalMinutes.present) {
      map['weekly_goal_minutes'] = Variable<int>(weeklyGoalMinutes.value);
    }
    if (focusMinutes.present) {
      map['focus_minutes'] = Variable<int>(focusMinutes.value);
    }
    if (breakMinutes.present) {
      map['break_minutes'] = Variable<int>(breakMinutes.value);
    }
    if (remindDayBefore.present) {
      map['remind_day_before'] = Variable<bool>(remindDayBefore.value);
    }
    if (remindHourBefore.present) {
      map['remind_hour_before'] = Variable<bool>(remindHourBefore.value);
    }
    if (dayBeforeOffsetMinutes.present) {
      map['day_before_offset_minutes'] = Variable<int>(
        dayBeforeOffsetMinutes.value,
      );
    }
    if (hourBeforeOffsetMinutes.present) {
      map['hour_before_offset_minutes'] = Variable<int>(
        hourBeforeOffsetMinutes.value,
      );
    }
    if (notificationsEnabled.present) {
      map['notifications_enabled'] = Variable<bool>(notificationsEnabled.value);
    }
    if (lastCelebratedWeekStart.present) {
      map['last_celebrated_week_start'] = Variable<DateTime>(
        lastCelebratedWeekStart.value,
      );
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SettingsCompanion(')
          ..write('id: $id, ')
          ..write('weeklyGoalMinutes: $weeklyGoalMinutes, ')
          ..write('focusMinutes: $focusMinutes, ')
          ..write('breakMinutes: $breakMinutes, ')
          ..write('remindDayBefore: $remindDayBefore, ')
          ..write('remindHourBefore: $remindHourBefore, ')
          ..write('dayBeforeOffsetMinutes: $dayBeforeOffsetMinutes, ')
          ..write('hourBeforeOffsetMinutes: $hourBeforeOffsetMinutes, ')
          ..write('notificationsEnabled: $notificationsEnabled, ')
          ..write('lastCelebratedWeekStart: $lastCelebratedWeekStart, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $DisciplinesTable disciplines = $DisciplinesTable(this);
  late final $TasksTable tasks = $TasksTable(this);
  late final $StudySessionsTable studySessions = $StudySessionsTable(this);
  late final $PomodoroStatesTable pomodoroStates = $PomodoroStatesTable(this);
  late final $SettingsTable settings = $SettingsTable(this);
  late final Index disciplinesName = Index(
    'disciplines_name',
    'CREATE INDEX disciplines_name ON disciplines (name)',
  );
  late final Index tasksDueAt = Index(
    'tasks_due_at',
    'CREATE INDEX tasks_due_at ON tasks (due_at)',
  );
  late final Index studySessionsLocalDate = Index(
    'study_sessions_local_date',
    'CREATE INDEX study_sessions_local_date ON study_sessions (local_date)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    disciplines,
    tasks,
    studySessions,
    pomodoroStates,
    settings,
    disciplinesName,
    tasksDueAt,
    studySessionsLocalDate,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'disciplines',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('tasks', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'disciplines',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('study_sessions', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'disciplines',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('pomodoro_state', kind: UpdateKind.update)],
    ),
  ]);
}

typedef $$DisciplinesTableCreateCompanionBuilder =
    DisciplinesCompanion Function({
      required String id,
      required String name,
      required int color,
      Value<String?> teacher,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$DisciplinesTableUpdateCompanionBuilder =
    DisciplinesCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<int> color,
      Value<String?> teacher,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$DisciplinesTableReferences
    extends BaseReferences<_$AppDatabase, $DisciplinesTable, DisciplineRow> {
  $$DisciplinesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$TasksTable, List<TaskRow>> _tasksRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.tasks,
    aliasName: $_aliasNameGenerator(db.disciplines.id, db.tasks.disciplineId),
  );

  $$TasksTableProcessedTableManager get tasksRefs {
    final manager = $$TasksTableTableManager(
      $_db,
      $_db.tasks,
    ).filter((f) => f.disciplineId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_tasksRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$StudySessionsTable, List<StudySessionRow>>
  _studySessionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.studySessions,
    aliasName: $_aliasNameGenerator(
      db.disciplines.id,
      db.studySessions.disciplineId,
    ),
  );

  $$StudySessionsTableProcessedTableManager get studySessionsRefs {
    final manager = $$StudySessionsTableTableManager(
      $_db,
      $_db.studySessions,
    ).filter((f) => f.disciplineId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_studySessionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PomodoroStatesTable, List<PomodoroStateRow>>
  _pomodoroStatesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.pomodoroStates,
    aliasName: $_aliasNameGenerator(
      db.disciplines.id,
      db.pomodoroStates.disciplineId,
    ),
  );

  $$PomodoroStatesTableProcessedTableManager get pomodoroStatesRefs {
    final manager = $$PomodoroStatesTableTableManager(
      $_db,
      $_db.pomodoroStates,
    ).filter((f) => f.disciplineId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_pomodoroStatesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$DisciplinesTableFilterComposer
    extends Composer<_$AppDatabase, $DisciplinesTable> {
  $$DisciplinesTableFilterComposer({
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

  ColumnFilters<int> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get teacher => $composableBuilder(
    column: $table.teacher,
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

  Expression<bool> tasksRefs(
    Expression<bool> Function($$TasksTableFilterComposer f) f,
  ) {
    final $$TasksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.tasks,
      getReferencedColumn: (t) => t.disciplineId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TasksTableFilterComposer(
            $db: $db,
            $table: $db.tasks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> studySessionsRefs(
    Expression<bool> Function($$StudySessionsTableFilterComposer f) f,
  ) {
    final $$StudySessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.studySessions,
      getReferencedColumn: (t) => t.disciplineId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudySessionsTableFilterComposer(
            $db: $db,
            $table: $db.studySessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> pomodoroStatesRefs(
    Expression<bool> Function($$PomodoroStatesTableFilterComposer f) f,
  ) {
    final $$PomodoroStatesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pomodoroStates,
      getReferencedColumn: (t) => t.disciplineId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PomodoroStatesTableFilterComposer(
            $db: $db,
            $table: $db.pomodoroStates,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$DisciplinesTableOrderingComposer
    extends Composer<_$AppDatabase, $DisciplinesTable> {
  $$DisciplinesTableOrderingComposer({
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

  ColumnOrderings<int> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get teacher => $composableBuilder(
    column: $table.teacher,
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

class $$DisciplinesTableAnnotationComposer
    extends Composer<_$AppDatabase, $DisciplinesTable> {
  $$DisciplinesTableAnnotationComposer({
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

  GeneratedColumn<int> get color =>
      $composableBuilder(column: $table.color, builder: (column) => column);

  GeneratedColumn<String> get teacher =>
      $composableBuilder(column: $table.teacher, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> tasksRefs<T extends Object>(
    Expression<T> Function($$TasksTableAnnotationComposer a) f,
  ) {
    final $$TasksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.tasks,
      getReferencedColumn: (t) => t.disciplineId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TasksTableAnnotationComposer(
            $db: $db,
            $table: $db.tasks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> studySessionsRefs<T extends Object>(
    Expression<T> Function($$StudySessionsTableAnnotationComposer a) f,
  ) {
    final $$StudySessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.studySessions,
      getReferencedColumn: (t) => t.disciplineId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudySessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.studySessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> pomodoroStatesRefs<T extends Object>(
    Expression<T> Function($$PomodoroStatesTableAnnotationComposer a) f,
  ) {
    final $$PomodoroStatesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pomodoroStates,
      getReferencedColumn: (t) => t.disciplineId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PomodoroStatesTableAnnotationComposer(
            $db: $db,
            $table: $db.pomodoroStates,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$DisciplinesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DisciplinesTable,
          DisciplineRow,
          $$DisciplinesTableFilterComposer,
          $$DisciplinesTableOrderingComposer,
          $$DisciplinesTableAnnotationComposer,
          $$DisciplinesTableCreateCompanionBuilder,
          $$DisciplinesTableUpdateCompanionBuilder,
          (DisciplineRow, $$DisciplinesTableReferences),
          DisciplineRow,
          PrefetchHooks Function({
            bool tasksRefs,
            bool studySessionsRefs,
            bool pomodoroStatesRefs,
          })
        > {
  $$DisciplinesTableTableManager(_$AppDatabase db, $DisciplinesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DisciplinesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DisciplinesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DisciplinesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> color = const Value.absent(),
                Value<String?> teacher = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DisciplinesCompanion(
                id: id,
                name: name,
                color: color,
                teacher: teacher,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required int color,
                Value<String?> teacher = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => DisciplinesCompanion.insert(
                id: id,
                name: name,
                color: color,
                teacher: teacher,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$DisciplinesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                tasksRefs = false,
                studySessionsRefs = false,
                pomodoroStatesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (tasksRefs) db.tasks,
                    if (studySessionsRefs) db.studySessions,
                    if (pomodoroStatesRefs) db.pomodoroStates,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (tasksRefs)
                        await $_getPrefetchedData<
                          DisciplineRow,
                          $DisciplinesTable,
                          TaskRow
                        >(
                          currentTable: table,
                          referencedTable: $$DisciplinesTableReferences
                              ._tasksRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$DisciplinesTableReferences(
                                db,
                                table,
                                p0,
                              ).tasksRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.disciplineId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (studySessionsRefs)
                        await $_getPrefetchedData<
                          DisciplineRow,
                          $DisciplinesTable,
                          StudySessionRow
                        >(
                          currentTable: table,
                          referencedTable: $$DisciplinesTableReferences
                              ._studySessionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$DisciplinesTableReferences(
                                db,
                                table,
                                p0,
                              ).studySessionsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.disciplineId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (pomodoroStatesRefs)
                        await $_getPrefetchedData<
                          DisciplineRow,
                          $DisciplinesTable,
                          PomodoroStateRow
                        >(
                          currentTable: table,
                          referencedTable: $$DisciplinesTableReferences
                              ._pomodoroStatesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$DisciplinesTableReferences(
                                db,
                                table,
                                p0,
                              ).pomodoroStatesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.disciplineId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$DisciplinesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DisciplinesTable,
      DisciplineRow,
      $$DisciplinesTableFilterComposer,
      $$DisciplinesTableOrderingComposer,
      $$DisciplinesTableAnnotationComposer,
      $$DisciplinesTableCreateCompanionBuilder,
      $$DisciplinesTableUpdateCompanionBuilder,
      (DisciplineRow, $$DisciplinesTableReferences),
      DisciplineRow,
      PrefetchHooks Function({
        bool tasksRefs,
        bool studySessionsRefs,
        bool pomodoroStatesRefs,
      })
    >;
typedef $$TasksTableCreateCompanionBuilder =
    TasksCompanion Function({
      required String id,
      Value<String?> disciplineId,
      required String title,
      Value<DateTime?> dueAt,
      required Priority priority,
      required TaskStatus status,
      Value<DateTime?> completedAt,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$TasksTableUpdateCompanionBuilder =
    TasksCompanion Function({
      Value<String> id,
      Value<String?> disciplineId,
      Value<String> title,
      Value<DateTime?> dueAt,
      Value<Priority> priority,
      Value<TaskStatus> status,
      Value<DateTime?> completedAt,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$TasksTableReferences
    extends BaseReferences<_$AppDatabase, $TasksTable, TaskRow> {
  $$TasksTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $DisciplinesTable _disciplineIdTable(_$AppDatabase db) =>
      db.disciplines.createAlias(
        $_aliasNameGenerator(db.tasks.disciplineId, db.disciplines.id),
      );

  $$DisciplinesTableProcessedTableManager? get disciplineId {
    final $_column = $_itemColumn<String>('discipline_id');
    if ($_column == null) return null;
    final manager = $$DisciplinesTableTableManager(
      $_db,
      $_db.disciplines,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_disciplineIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$TasksTableFilterComposer extends Composer<_$AppDatabase, $TasksTable> {
  $$TasksTableFilterComposer({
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

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dueAt => $composableBuilder(
    column: $table.dueAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<Priority, Priority, String> get priority =>
      $composableBuilder(
        column: $table.priority,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<TaskStatus, TaskStatus, String> get status =>
      $composableBuilder(
        column: $table.status,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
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

  $$DisciplinesTableFilterComposer get disciplineId {
    final $$DisciplinesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.disciplineId,
      referencedTable: $db.disciplines,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DisciplinesTableFilterComposer(
            $db: $db,
            $table: $db.disciplines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TasksTableOrderingComposer
    extends Composer<_$AppDatabase, $TasksTable> {
  $$TasksTableOrderingComposer({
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

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dueAt => $composableBuilder(
    column: $table.dueAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get priority => $composableBuilder(
    column: $table.priority,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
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

  $$DisciplinesTableOrderingComposer get disciplineId {
    final $$DisciplinesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.disciplineId,
      referencedTable: $db.disciplines,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DisciplinesTableOrderingComposer(
            $db: $db,
            $table: $db.disciplines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TasksTableAnnotationComposer
    extends Composer<_$AppDatabase, $TasksTable> {
  $$TasksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<DateTime> get dueAt =>
      $composableBuilder(column: $table.dueAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Priority, String> get priority =>
      $composableBuilder(column: $table.priority, builder: (column) => column);

  GeneratedColumnWithTypeConverter<TaskStatus, String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$DisciplinesTableAnnotationComposer get disciplineId {
    final $$DisciplinesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.disciplineId,
      referencedTable: $db.disciplines,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DisciplinesTableAnnotationComposer(
            $db: $db,
            $table: $db.disciplines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TasksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TasksTable,
          TaskRow,
          $$TasksTableFilterComposer,
          $$TasksTableOrderingComposer,
          $$TasksTableAnnotationComposer,
          $$TasksTableCreateCompanionBuilder,
          $$TasksTableUpdateCompanionBuilder,
          (TaskRow, $$TasksTableReferences),
          TaskRow,
          PrefetchHooks Function({bool disciplineId})
        > {
  $$TasksTableTableManager(_$AppDatabase db, $TasksTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TasksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TasksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TasksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> disciplineId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<DateTime?> dueAt = const Value.absent(),
                Value<Priority> priority = const Value.absent(),
                Value<TaskStatus> status = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TasksCompanion(
                id: id,
                disciplineId: disciplineId,
                title: title,
                dueAt: dueAt,
                priority: priority,
                status: status,
                completedAt: completedAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> disciplineId = const Value.absent(),
                required String title,
                Value<DateTime?> dueAt = const Value.absent(),
                required Priority priority,
                required TaskStatus status,
                Value<DateTime?> completedAt = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => TasksCompanion.insert(
                id: id,
                disciplineId: disciplineId,
                title: title,
                dueAt: dueAt,
                priority: priority,
                status: status,
                completedAt: completedAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) =>
                    (e.readTable(table), $$TasksTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback: ({disciplineId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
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
                      dynamic
                    >
                  >(state) {
                    if (disciplineId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.disciplineId,
                                referencedTable: $$TasksTableReferences
                                    ._disciplineIdTable(db),
                                referencedColumn: $$TasksTableReferences
                                    ._disciplineIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$TasksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TasksTable,
      TaskRow,
      $$TasksTableFilterComposer,
      $$TasksTableOrderingComposer,
      $$TasksTableAnnotationComposer,
      $$TasksTableCreateCompanionBuilder,
      $$TasksTableUpdateCompanionBuilder,
      (TaskRow, $$TasksTableReferences),
      TaskRow,
      PrefetchHooks Function({bool disciplineId})
    >;
typedef $$StudySessionsTableCreateCompanionBuilder =
    StudySessionsCompanion Function({
      required String id,
      Value<String?> disciplineId,
      required DateTime startedAt,
      required DateTime endedAt,
      required int minutes,
      required String localDate,
      required DateTime createdAt,
      Value<int> rowid,
    });
typedef $$StudySessionsTableUpdateCompanionBuilder =
    StudySessionsCompanion Function({
      Value<String> id,
      Value<String?> disciplineId,
      Value<DateTime> startedAt,
      Value<DateTime> endedAt,
      Value<int> minutes,
      Value<String> localDate,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

final class $$StudySessionsTableReferences
    extends
        BaseReferences<_$AppDatabase, $StudySessionsTable, StudySessionRow> {
  $$StudySessionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $DisciplinesTable _disciplineIdTable(_$AppDatabase db) =>
      db.disciplines.createAlias(
        $_aliasNameGenerator(db.studySessions.disciplineId, db.disciplines.id),
      );

  $$DisciplinesTableProcessedTableManager? get disciplineId {
    final $_column = $_itemColumn<String>('discipline_id');
    if ($_column == null) return null;
    final manager = $$DisciplinesTableTableManager(
      $_db,
      $_db.disciplines,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_disciplineIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$StudySessionsTableFilterComposer
    extends Composer<_$AppDatabase, $StudySessionsTable> {
  $$StudySessionsTableFilterComposer({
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

  ColumnFilters<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get minutes => $composableBuilder(
    column: $table.minutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localDate => $composableBuilder(
    column: $table.localDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$DisciplinesTableFilterComposer get disciplineId {
    final $$DisciplinesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.disciplineId,
      referencedTable: $db.disciplines,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DisciplinesTableFilterComposer(
            $db: $db,
            $table: $db.disciplines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$StudySessionsTableOrderingComposer
    extends Composer<_$AppDatabase, $StudySessionsTable> {
  $$StudySessionsTableOrderingComposer({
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

  ColumnOrderings<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get minutes => $composableBuilder(
    column: $table.minutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localDate => $composableBuilder(
    column: $table.localDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$DisciplinesTableOrderingComposer get disciplineId {
    final $$DisciplinesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.disciplineId,
      referencedTable: $db.disciplines,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DisciplinesTableOrderingComposer(
            $db: $db,
            $table: $db.disciplines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$StudySessionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $StudySessionsTable> {
  $$StudySessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get endedAt =>
      $composableBuilder(column: $table.endedAt, builder: (column) => column);

  GeneratedColumn<int> get minutes =>
      $composableBuilder(column: $table.minutes, builder: (column) => column);

  GeneratedColumn<String> get localDate =>
      $composableBuilder(column: $table.localDate, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$DisciplinesTableAnnotationComposer get disciplineId {
    final $$DisciplinesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.disciplineId,
      referencedTable: $db.disciplines,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DisciplinesTableAnnotationComposer(
            $db: $db,
            $table: $db.disciplines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$StudySessionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $StudySessionsTable,
          StudySessionRow,
          $$StudySessionsTableFilterComposer,
          $$StudySessionsTableOrderingComposer,
          $$StudySessionsTableAnnotationComposer,
          $$StudySessionsTableCreateCompanionBuilder,
          $$StudySessionsTableUpdateCompanionBuilder,
          (StudySessionRow, $$StudySessionsTableReferences),
          StudySessionRow,
          PrefetchHooks Function({bool disciplineId})
        > {
  $$StudySessionsTableTableManager(_$AppDatabase db, $StudySessionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StudySessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StudySessionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StudySessionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> disciplineId = const Value.absent(),
                Value<DateTime> startedAt = const Value.absent(),
                Value<DateTime> endedAt = const Value.absent(),
                Value<int> minutes = const Value.absent(),
                Value<String> localDate = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => StudySessionsCompanion(
                id: id,
                disciplineId: disciplineId,
                startedAt: startedAt,
                endedAt: endedAt,
                minutes: minutes,
                localDate: localDate,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> disciplineId = const Value.absent(),
                required DateTime startedAt,
                required DateTime endedAt,
                required int minutes,
                required String localDate,
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => StudySessionsCompanion.insert(
                id: id,
                disciplineId: disciplineId,
                startedAt: startedAt,
                endedAt: endedAt,
                minutes: minutes,
                localDate: localDate,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$StudySessionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({disciplineId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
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
                      dynamic
                    >
                  >(state) {
                    if (disciplineId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.disciplineId,
                                referencedTable: $$StudySessionsTableReferences
                                    ._disciplineIdTable(db),
                                referencedColumn: $$StudySessionsTableReferences
                                    ._disciplineIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$StudySessionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $StudySessionsTable,
      StudySessionRow,
      $$StudySessionsTableFilterComposer,
      $$StudySessionsTableOrderingComposer,
      $$StudySessionsTableAnnotationComposer,
      $$StudySessionsTableCreateCompanionBuilder,
      $$StudySessionsTableUpdateCompanionBuilder,
      (StudySessionRow, $$StudySessionsTableReferences),
      StudySessionRow,
      PrefetchHooks Function({bool disciplineId})
    >;
typedef $$PomodoroStatesTableCreateCompanionBuilder =
    PomodoroStatesCompanion Function({
      Value<int> id,
      Value<String?> disciplineId,
      required PomodoroPhase phase,
      required PomodoroStatus status,
      required int plannedMinutes,
      required DateTime phaseStartedAt,
      Value<DateTime?> lastResumedAt,
      Value<int> accumulatedSeconds,
      required DateTime updatedAt,
    });
typedef $$PomodoroStatesTableUpdateCompanionBuilder =
    PomodoroStatesCompanion Function({
      Value<int> id,
      Value<String?> disciplineId,
      Value<PomodoroPhase> phase,
      Value<PomodoroStatus> status,
      Value<int> plannedMinutes,
      Value<DateTime> phaseStartedAt,
      Value<DateTime?> lastResumedAt,
      Value<int> accumulatedSeconds,
      Value<DateTime> updatedAt,
    });

final class $$PomodoroStatesTableReferences
    extends
        BaseReferences<_$AppDatabase, $PomodoroStatesTable, PomodoroStateRow> {
  $$PomodoroStatesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $DisciplinesTable _disciplineIdTable(_$AppDatabase db) =>
      db.disciplines.createAlias(
        $_aliasNameGenerator(db.pomodoroStates.disciplineId, db.disciplines.id),
      );

  $$DisciplinesTableProcessedTableManager? get disciplineId {
    final $_column = $_itemColumn<String>('discipline_id');
    if ($_column == null) return null;
    final manager = $$DisciplinesTableTableManager(
      $_db,
      $_db.disciplines,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_disciplineIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PomodoroStatesTableFilterComposer
    extends Composer<_$AppDatabase, $PomodoroStatesTable> {
  $$PomodoroStatesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<PomodoroPhase, PomodoroPhase, String>
  get phase => $composableBuilder(
    column: $table.phase,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<PomodoroStatus, PomodoroStatus, String>
  get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get plannedMinutes => $composableBuilder(
    column: $table.plannedMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get phaseStartedAt => $composableBuilder(
    column: $table.phaseStartedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastResumedAt => $composableBuilder(
    column: $table.lastResumedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get accumulatedSeconds => $composableBuilder(
    column: $table.accumulatedSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$DisciplinesTableFilterComposer get disciplineId {
    final $$DisciplinesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.disciplineId,
      referencedTable: $db.disciplines,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DisciplinesTableFilterComposer(
            $db: $db,
            $table: $db.disciplines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PomodoroStatesTableOrderingComposer
    extends Composer<_$AppDatabase, $PomodoroStatesTable> {
  $$PomodoroStatesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phase => $composableBuilder(
    column: $table.phase,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get plannedMinutes => $composableBuilder(
    column: $table.plannedMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get phaseStartedAt => $composableBuilder(
    column: $table.phaseStartedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastResumedAt => $composableBuilder(
    column: $table.lastResumedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get accumulatedSeconds => $composableBuilder(
    column: $table.accumulatedSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$DisciplinesTableOrderingComposer get disciplineId {
    final $$DisciplinesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.disciplineId,
      referencedTable: $db.disciplines,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DisciplinesTableOrderingComposer(
            $db: $db,
            $table: $db.disciplines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PomodoroStatesTableAnnotationComposer
    extends Composer<_$AppDatabase, $PomodoroStatesTable> {
  $$PomodoroStatesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<PomodoroPhase, String> get phase =>
      $composableBuilder(column: $table.phase, builder: (column) => column);

  GeneratedColumnWithTypeConverter<PomodoroStatus, String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get plannedMinutes => $composableBuilder(
    column: $table.plannedMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get phaseStartedAt => $composableBuilder(
    column: $table.phaseStartedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastResumedAt => $composableBuilder(
    column: $table.lastResumedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get accumulatedSeconds => $composableBuilder(
    column: $table.accumulatedSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$DisciplinesTableAnnotationComposer get disciplineId {
    final $$DisciplinesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.disciplineId,
      referencedTable: $db.disciplines,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DisciplinesTableAnnotationComposer(
            $db: $db,
            $table: $db.disciplines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PomodoroStatesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PomodoroStatesTable,
          PomodoroStateRow,
          $$PomodoroStatesTableFilterComposer,
          $$PomodoroStatesTableOrderingComposer,
          $$PomodoroStatesTableAnnotationComposer,
          $$PomodoroStatesTableCreateCompanionBuilder,
          $$PomodoroStatesTableUpdateCompanionBuilder,
          (PomodoroStateRow, $$PomodoroStatesTableReferences),
          PomodoroStateRow,
          PrefetchHooks Function({bool disciplineId})
        > {
  $$PomodoroStatesTableTableManager(
    _$AppDatabase db,
    $PomodoroStatesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PomodoroStatesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PomodoroStatesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PomodoroStatesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> disciplineId = const Value.absent(),
                Value<PomodoroPhase> phase = const Value.absent(),
                Value<PomodoroStatus> status = const Value.absent(),
                Value<int> plannedMinutes = const Value.absent(),
                Value<DateTime> phaseStartedAt = const Value.absent(),
                Value<DateTime?> lastResumedAt = const Value.absent(),
                Value<int> accumulatedSeconds = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => PomodoroStatesCompanion(
                id: id,
                disciplineId: disciplineId,
                phase: phase,
                status: status,
                plannedMinutes: plannedMinutes,
                phaseStartedAt: phaseStartedAt,
                lastResumedAt: lastResumedAt,
                accumulatedSeconds: accumulatedSeconds,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> disciplineId = const Value.absent(),
                required PomodoroPhase phase,
                required PomodoroStatus status,
                required int plannedMinutes,
                required DateTime phaseStartedAt,
                Value<DateTime?> lastResumedAt = const Value.absent(),
                Value<int> accumulatedSeconds = const Value.absent(),
                required DateTime updatedAt,
              }) => PomodoroStatesCompanion.insert(
                id: id,
                disciplineId: disciplineId,
                phase: phase,
                status: status,
                plannedMinutes: plannedMinutes,
                phaseStartedAt: phaseStartedAt,
                lastResumedAt: lastResumedAt,
                accumulatedSeconds: accumulatedSeconds,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$PomodoroStatesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({disciplineId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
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
                      dynamic
                    >
                  >(state) {
                    if (disciplineId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.disciplineId,
                                referencedTable: $$PomodoroStatesTableReferences
                                    ._disciplineIdTable(db),
                                referencedColumn:
                                    $$PomodoroStatesTableReferences
                                        ._disciplineIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$PomodoroStatesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PomodoroStatesTable,
      PomodoroStateRow,
      $$PomodoroStatesTableFilterComposer,
      $$PomodoroStatesTableOrderingComposer,
      $$PomodoroStatesTableAnnotationComposer,
      $$PomodoroStatesTableCreateCompanionBuilder,
      $$PomodoroStatesTableUpdateCompanionBuilder,
      (PomodoroStateRow, $$PomodoroStatesTableReferences),
      PomodoroStateRow,
      PrefetchHooks Function({bool disciplineId})
    >;
typedef $$SettingsTableCreateCompanionBuilder =
    SettingsCompanion Function({
      Value<int> id,
      Value<int?> weeklyGoalMinutes,
      Value<int> focusMinutes,
      Value<int> breakMinutes,
      Value<bool> remindDayBefore,
      Value<bool> remindHourBefore,
      Value<int> dayBeforeOffsetMinutes,
      Value<int> hourBeforeOffsetMinutes,
      Value<bool> notificationsEnabled,
      Value<DateTime?> lastCelebratedWeekStart,
      required DateTime updatedAt,
    });
typedef $$SettingsTableUpdateCompanionBuilder =
    SettingsCompanion Function({
      Value<int> id,
      Value<int?> weeklyGoalMinutes,
      Value<int> focusMinutes,
      Value<int> breakMinutes,
      Value<bool> remindDayBefore,
      Value<bool> remindHourBefore,
      Value<int> dayBeforeOffsetMinutes,
      Value<int> hourBeforeOffsetMinutes,
      Value<bool> notificationsEnabled,
      Value<DateTime?> lastCelebratedWeekStart,
      Value<DateTime> updatedAt,
    });

class $$SettingsTableFilterComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get weeklyGoalMinutes => $composableBuilder(
    column: $table.weeklyGoalMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get focusMinutes => $composableBuilder(
    column: $table.focusMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get breakMinutes => $composableBuilder(
    column: $table.breakMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get remindDayBefore => $composableBuilder(
    column: $table.remindDayBefore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get remindHourBefore => $composableBuilder(
    column: $table.remindHourBefore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dayBeforeOffsetMinutes => $composableBuilder(
    column: $table.dayBeforeOffsetMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hourBeforeOffsetMinutes => $composableBuilder(
    column: $table.hourBeforeOffsetMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get notificationsEnabled => $composableBuilder(
    column: $table.notificationsEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastCelebratedWeekStart => $composableBuilder(
    column: $table.lastCelebratedWeekStart,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get weeklyGoalMinutes => $composableBuilder(
    column: $table.weeklyGoalMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get focusMinutes => $composableBuilder(
    column: $table.focusMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get breakMinutes => $composableBuilder(
    column: $table.breakMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get remindDayBefore => $composableBuilder(
    column: $table.remindDayBefore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get remindHourBefore => $composableBuilder(
    column: $table.remindHourBefore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dayBeforeOffsetMinutes => $composableBuilder(
    column: $table.dayBeforeOffsetMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hourBeforeOffsetMinutes => $composableBuilder(
    column: $table.hourBeforeOffsetMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get notificationsEnabled => $composableBuilder(
    column: $table.notificationsEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastCelebratedWeekStart => $composableBuilder(
    column: $table.lastCelebratedWeekStart,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get weeklyGoalMinutes => $composableBuilder(
    column: $table.weeklyGoalMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get focusMinutes => $composableBuilder(
    column: $table.focusMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get breakMinutes => $composableBuilder(
    column: $table.breakMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get remindDayBefore => $composableBuilder(
    column: $table.remindDayBefore,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get remindHourBefore => $composableBuilder(
    column: $table.remindHourBefore,
    builder: (column) => column,
  );

  GeneratedColumn<int> get dayBeforeOffsetMinutes => $composableBuilder(
    column: $table.dayBeforeOffsetMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get hourBeforeOffsetMinutes => $composableBuilder(
    column: $table.hourBeforeOffsetMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get notificationsEnabled => $composableBuilder(
    column: $table.notificationsEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastCelebratedWeekStart => $composableBuilder(
    column: $table.lastCelebratedWeekStart,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$SettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SettingsTable,
          SettingsRow,
          $$SettingsTableFilterComposer,
          $$SettingsTableOrderingComposer,
          $$SettingsTableAnnotationComposer,
          $$SettingsTableCreateCompanionBuilder,
          $$SettingsTableUpdateCompanionBuilder,
          (
            SettingsRow,
            BaseReferences<_$AppDatabase, $SettingsTable, SettingsRow>,
          ),
          SettingsRow,
          PrefetchHooks Function()
        > {
  $$SettingsTableTableManager(_$AppDatabase db, $SettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> weeklyGoalMinutes = const Value.absent(),
                Value<int> focusMinutes = const Value.absent(),
                Value<int> breakMinutes = const Value.absent(),
                Value<bool> remindDayBefore = const Value.absent(),
                Value<bool> remindHourBefore = const Value.absent(),
                Value<int> dayBeforeOffsetMinutes = const Value.absent(),
                Value<int> hourBeforeOffsetMinutes = const Value.absent(),
                Value<bool> notificationsEnabled = const Value.absent(),
                Value<DateTime?> lastCelebratedWeekStart = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => SettingsCompanion(
                id: id,
                weeklyGoalMinutes: weeklyGoalMinutes,
                focusMinutes: focusMinutes,
                breakMinutes: breakMinutes,
                remindDayBefore: remindDayBefore,
                remindHourBefore: remindHourBefore,
                dayBeforeOffsetMinutes: dayBeforeOffsetMinutes,
                hourBeforeOffsetMinutes: hourBeforeOffsetMinutes,
                notificationsEnabled: notificationsEnabled,
                lastCelebratedWeekStart: lastCelebratedWeekStart,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> weeklyGoalMinutes = const Value.absent(),
                Value<int> focusMinutes = const Value.absent(),
                Value<int> breakMinutes = const Value.absent(),
                Value<bool> remindDayBefore = const Value.absent(),
                Value<bool> remindHourBefore = const Value.absent(),
                Value<int> dayBeforeOffsetMinutes = const Value.absent(),
                Value<int> hourBeforeOffsetMinutes = const Value.absent(),
                Value<bool> notificationsEnabled = const Value.absent(),
                Value<DateTime?> lastCelebratedWeekStart = const Value.absent(),
                required DateTime updatedAt,
              }) => SettingsCompanion.insert(
                id: id,
                weeklyGoalMinutes: weeklyGoalMinutes,
                focusMinutes: focusMinutes,
                breakMinutes: breakMinutes,
                remindDayBefore: remindDayBefore,
                remindHourBefore: remindHourBefore,
                dayBeforeOffsetMinutes: dayBeforeOffsetMinutes,
                hourBeforeOffsetMinutes: hourBeforeOffsetMinutes,
                notificationsEnabled: notificationsEnabled,
                lastCelebratedWeekStart: lastCelebratedWeekStart,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SettingsTable,
      SettingsRow,
      $$SettingsTableFilterComposer,
      $$SettingsTableOrderingComposer,
      $$SettingsTableAnnotationComposer,
      $$SettingsTableCreateCompanionBuilder,
      $$SettingsTableUpdateCompanionBuilder,
      (SettingsRow, BaseReferences<_$AppDatabase, $SettingsTable, SettingsRow>),
      SettingsRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$DisciplinesTableTableManager get disciplines =>
      $$DisciplinesTableTableManager(_db, _db.disciplines);
  $$TasksTableTableManager get tasks =>
      $$TasksTableTableManager(_db, _db.tasks);
  $$StudySessionsTableTableManager get studySessions =>
      $$StudySessionsTableTableManager(_db, _db.studySessions);
  $$PomodoroStatesTableTableManager get pomodoroStates =>
      $$PomodoroStatesTableTableManager(_db, _db.pomodoroStates);
  $$SettingsTableTableManager get settings =>
      $$SettingsTableTableManager(_db, _db.settings);
}
