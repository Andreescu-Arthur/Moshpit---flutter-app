// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_local_db.dart';

// ignore_for_file: type=lint
class $PostsLocalTable extends PostsLocal
    with TableInfo<$PostsLocalTable, PostsLocalData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PostsLocalTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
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
  static const VerificationMeta _profilePictureMeta = const VerificationMeta(
    'profilePicture',
  );
  @override
  late final GeneratedColumn<String> profilePicture = GeneratedColumn<String>(
    'profile_picture',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _postPictureMeta = const VerificationMeta(
    'postPicture',
  );
  @override
  late final GeneratedColumn<String> postPicture = GeneratedColumn<String>(
    'post_picture',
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
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<int> syncStatus = GeneratedColumn<int>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    profilePicture,
    postPicture,
    description,
    syncStatus,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'posts_local';
  @override
  VerificationContext validateIntegrity(
    Insertable<PostsLocalData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('profile_picture')) {
      context.handle(
        _profilePictureMeta,
        profilePicture.isAcceptableOrUnknown(
          data['profile_picture']!,
          _profilePictureMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_profilePictureMeta);
    }
    if (data.containsKey('post_picture')) {
      context.handle(
        _postPictureMeta,
        postPicture.isAcceptableOrUnknown(
          data['post_picture']!,
          _postPictureMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_postPictureMeta);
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
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PostsLocalData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PostsLocalData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      profilePicture: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profile_picture'],
      )!,
      postPicture: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}post_picture'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sync_status'],
      )!,
    );
  }

  @override
  $PostsLocalTable createAlias(String alias) {
    return $PostsLocalTable(attachedDatabase, alias);
  }
}

class PostsLocalData extends DataClass implements Insertable<PostsLocalData> {
  final int id;
  final String name;
  final String profilePicture;
  final String postPicture;
  final String description;
  final int syncStatus;
  const PostsLocalData({
    required this.id,
    required this.name,
    required this.profilePicture,
    required this.postPicture,
    required this.description,
    required this.syncStatus,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['profile_picture'] = Variable<String>(profilePicture);
    map['post_picture'] = Variable<String>(postPicture);
    map['description'] = Variable<String>(description);
    map['sync_status'] = Variable<int>(syncStatus);
    return map;
  }

  PostsLocalCompanion toCompanion(bool nullToAbsent) {
    return PostsLocalCompanion(
      id: Value(id),
      name: Value(name),
      profilePicture: Value(profilePicture),
      postPicture: Value(postPicture),
      description: Value(description),
      syncStatus: Value(syncStatus),
    );
  }

  factory PostsLocalData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PostsLocalData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      profilePicture: serializer.fromJson<String>(json['profilePicture']),
      postPicture: serializer.fromJson<String>(json['postPicture']),
      description: serializer.fromJson<String>(json['description']),
      syncStatus: serializer.fromJson<int>(json['syncStatus']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'profilePicture': serializer.toJson<String>(profilePicture),
      'postPicture': serializer.toJson<String>(postPicture),
      'description': serializer.toJson<String>(description),
      'syncStatus': serializer.toJson<int>(syncStatus),
    };
  }

  PostsLocalData copyWith({
    int? id,
    String? name,
    String? profilePicture,
    String? postPicture,
    String? description,
    int? syncStatus,
  }) => PostsLocalData(
    id: id ?? this.id,
    name: name ?? this.name,
    profilePicture: profilePicture ?? this.profilePicture,
    postPicture: postPicture ?? this.postPicture,
    description: description ?? this.description,
    syncStatus: syncStatus ?? this.syncStatus,
  );
  PostsLocalData copyWithCompanion(PostsLocalCompanion data) {
    return PostsLocalData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      profilePicture: data.profilePicture.present
          ? data.profilePicture.value
          : this.profilePicture,
      postPicture: data.postPicture.present
          ? data.postPicture.value
          : this.postPicture,
      description: data.description.present
          ? data.description.value
          : this.description,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PostsLocalData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('profilePicture: $profilePicture, ')
          ..write('postPicture: $postPicture, ')
          ..write('description: $description, ')
          ..write('syncStatus: $syncStatus')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    profilePicture,
    postPicture,
    description,
    syncStatus,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PostsLocalData &&
          other.id == this.id &&
          other.name == this.name &&
          other.profilePicture == this.profilePicture &&
          other.postPicture == this.postPicture &&
          other.description == this.description &&
          other.syncStatus == this.syncStatus);
}

class PostsLocalCompanion extends UpdateCompanion<PostsLocalData> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> profilePicture;
  final Value<String> postPicture;
  final Value<String> description;
  final Value<int> syncStatus;
  const PostsLocalCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.profilePicture = const Value.absent(),
    this.postPicture = const Value.absent(),
    this.description = const Value.absent(),
    this.syncStatus = const Value.absent(),
  });
  PostsLocalCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String profilePicture,
    required String postPicture,
    required String description,
    this.syncStatus = const Value.absent(),
  }) : name = Value(name),
       profilePicture = Value(profilePicture),
       postPicture = Value(postPicture),
       description = Value(description);
  static Insertable<PostsLocalData> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? profilePicture,
    Expression<String>? postPicture,
    Expression<String>? description,
    Expression<int>? syncStatus,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (profilePicture != null) 'profile_picture': profilePicture,
      if (postPicture != null) 'post_picture': postPicture,
      if (description != null) 'description': description,
      if (syncStatus != null) 'sync_status': syncStatus,
    });
  }

  PostsLocalCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? profilePicture,
    Value<String>? postPicture,
    Value<String>? description,
    Value<int>? syncStatus,
  }) {
    return PostsLocalCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      profilePicture: profilePicture ?? this.profilePicture,
      postPicture: postPicture ?? this.postPicture,
      description: description ?? this.description,
      syncStatus: syncStatus ?? this.syncStatus,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (profilePicture.present) {
      map['profile_picture'] = Variable<String>(profilePicture.value);
    }
    if (postPicture.present) {
      map['post_picture'] = Variable<String>(postPicture.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<int>(syncStatus.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PostsLocalCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('profilePicture: $profilePicture, ')
          ..write('postPicture: $postPicture, ')
          ..write('description: $description, ')
          ..write('syncStatus: $syncStatus')
          ..write(')'))
        .toString();
  }
}

abstract class _$PostDatabase extends GeneratedDatabase {
  _$PostDatabase(QueryExecutor e) : super(e);
  $PostDatabaseManager get managers => $PostDatabaseManager(this);
  late final $PostsLocalTable postsLocal = $PostsLocalTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [postsLocal];
}

typedef $$PostsLocalTableCreateCompanionBuilder =
    PostsLocalCompanion Function({
      Value<int> id,
      required String name,
      required String profilePicture,
      required String postPicture,
      required String description,
      Value<int> syncStatus,
    });
typedef $$PostsLocalTableUpdateCompanionBuilder =
    PostsLocalCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> profilePicture,
      Value<String> postPicture,
      Value<String> description,
      Value<int> syncStatus,
    });

class $$PostsLocalTableFilterComposer
    extends Composer<_$PostDatabase, $PostsLocalTable> {
  $$PostsLocalTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get profilePicture => $composableBuilder(
    column: $table.profilePicture,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get postPicture => $composableBuilder(
    column: $table.postPicture,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PostsLocalTableOrderingComposer
    extends Composer<_$PostDatabase, $PostsLocalTable> {
  $$PostsLocalTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get profilePicture => $composableBuilder(
    column: $table.profilePicture,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get postPicture => $composableBuilder(
    column: $table.postPicture,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PostsLocalTableAnnotationComposer
    extends Composer<_$PostDatabase, $PostsLocalTable> {
  $$PostsLocalTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get profilePicture => $composableBuilder(
    column: $table.profilePicture,
    builder: (column) => column,
  );

  GeneratedColumn<String> get postPicture => $composableBuilder(
    column: $table.postPicture,
    builder: (column) => column,
  );

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<int> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );
}

class $$PostsLocalTableTableManager
    extends
        RootTableManager<
          _$PostDatabase,
          $PostsLocalTable,
          PostsLocalData,
          $$PostsLocalTableFilterComposer,
          $$PostsLocalTableOrderingComposer,
          $$PostsLocalTableAnnotationComposer,
          $$PostsLocalTableCreateCompanionBuilder,
          $$PostsLocalTableUpdateCompanionBuilder,
          (
            PostsLocalData,
            BaseReferences<_$PostDatabase, $PostsLocalTable, PostsLocalData>,
          ),
          PostsLocalData,
          PrefetchHooks Function()
        > {
  $$PostsLocalTableTableManager(_$PostDatabase db, $PostsLocalTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PostsLocalTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PostsLocalTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PostsLocalTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> profilePicture = const Value.absent(),
                Value<String> postPicture = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<int> syncStatus = const Value.absent(),
              }) => PostsLocalCompanion(
                id: id,
                name: name,
                profilePicture: profilePicture,
                postPicture: postPicture,
                description: description,
                syncStatus: syncStatus,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required String profilePicture,
                required String postPicture,
                required String description,
                Value<int> syncStatus = const Value.absent(),
              }) => PostsLocalCompanion.insert(
                id: id,
                name: name,
                profilePicture: profilePicture,
                postPicture: postPicture,
                description: description,
                syncStatus: syncStatus,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PostsLocalTableProcessedTableManager =
    ProcessedTableManager<
      _$PostDatabase,
      $PostsLocalTable,
      PostsLocalData,
      $$PostsLocalTableFilterComposer,
      $$PostsLocalTableOrderingComposer,
      $$PostsLocalTableAnnotationComposer,
      $$PostsLocalTableCreateCompanionBuilder,
      $$PostsLocalTableUpdateCompanionBuilder,
      (
        PostsLocalData,
        BaseReferences<_$PostDatabase, $PostsLocalTable, PostsLocalData>,
      ),
      PostsLocalData,
      PrefetchHooks Function()
    >;

class $PostDatabaseManager {
  final _$PostDatabase _db;
  $PostDatabaseManager(this._db);
  $$PostsLocalTableTableManager get postsLocal =>
      $$PostsLocalTableTableManager(_db, _db.postsLocal);
}
