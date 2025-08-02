// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'clone_task.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetCloneTaskCollection on Isar {
  IsarCollection<CloneTask> get cloneTasks => this.collection();
}

const CloneTaskSchema = CollectionSchema(
  name: r'CloneTask',
  id: 966646509485288906,
  properties: {
    r'completedAt': PropertySchema(
      id: 0,
      name: r'completedAt',
      type: IsarType.dateTime,
    ),
    r'createdAt': PropertySchema(
      id: 1,
      name: r'createdAt',
      type: IsarType.dateTime,
    ),
    r'deepClone': PropertySchema(
      id: 2,
      name: r'deepClone',
      type: IsarType.bool,
    ),
    r'downloadMedia': PropertySchema(
      id: 3,
      name: r'downloadMedia',
      type: IsarType.bool,
    ),
    r'downloadPath': PropertySchema(
      id: 4,
      name: r'downloadPath',
      type: IsarType.string,
    ),
    r'downloadedSize': PropertySchema(
      id: 5,
      name: r'downloadedSize',
      type: IsarType.long,
    ),
    r'errorMessage': PropertySchema(
      id: 6,
      name: r'errorMessage',
      type: IsarType.string,
    ),
    r'progress': PropertySchema(
      id: 7,
      name: r'progress',
      type: IsarType.double,
    ),
    r'recursionDepth': PropertySchema(
      id: 8,
      name: r'recursionDepth',
      type: IsarType.long,
    ),
    r'status': PropertySchema(
      id: 9,
      name: r'status',
      type: IsarType.byte,
      enumMap: _CloneTaskstatusEnumValueMap,
    ),
    r'totalSize': PropertySchema(
      id: 10,
      name: r'totalSize',
      type: IsarType.long,
    ),
    r'url': PropertySchema(
      id: 11,
      name: r'url',
      type: IsarType.string,
    ),
    r'zipAfterDownload': PropertySchema(
      id: 12,
      name: r'zipAfterDownload',
      type: IsarType.bool,
    )
  },
  estimateSize: _cloneTaskEstimateSize,
  serialize: _cloneTaskSerialize,
  deserialize: _cloneTaskDeserialize,
  deserializeProp: _cloneTaskDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},
  getId: _cloneTaskGetId,
  getLinks: _cloneTaskGetLinks,
  attach: _cloneTaskAttach,
  version: '3.1.0+1',
);

int _cloneTaskEstimateSize(
  CloneTask object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.downloadPath.length * 3;
  {
    final value = object.errorMessage;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.url.length * 3;
  return bytesCount;
}

void _cloneTaskSerialize(
  CloneTask object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeDateTime(offsets[0], object.completedAt);
  writer.writeDateTime(offsets[1], object.createdAt);
  writer.writeBool(offsets[2], object.deepClone);
  writer.writeBool(offsets[3], object.downloadMedia);
  writer.writeString(offsets[4], object.downloadPath);
  writer.writeLong(offsets[5], object.downloadedSize);
  writer.writeString(offsets[6], object.errorMessage);
  writer.writeDouble(offsets[7], object.progress);
  writer.writeLong(offsets[8], object.recursionDepth);
  writer.writeByte(offsets[9], object.status.index);
  writer.writeLong(offsets[10], object.totalSize);
  writer.writeString(offsets[11], object.url);
  writer.writeBool(offsets[12], object.zipAfterDownload);
}

CloneTask _cloneTaskDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = CloneTask(
    downloadPath: reader.readString(offsets[4]),
    url: reader.readString(offsets[11]),
  );
  object.completedAt = reader.readDateTimeOrNull(offsets[0]);
  object.createdAt = reader.readDateTime(offsets[1]);
  object.deepClone = reader.readBool(offsets[2]);
  object.downloadMedia = reader.readBool(offsets[3]);
  object.downloadedSize = reader.readLongOrNull(offsets[5]);
  object.errorMessage = reader.readStringOrNull(offsets[6]);
  object.id = id;
  object.progress = reader.readDouble(offsets[7]);
  object.recursionDepth = reader.readLong(offsets[8]);
  object.status =
      _CloneTaskstatusValueEnumMap[reader.readByteOrNull(offsets[9])] ??
          CloneStatus.pending;
  object.totalSize = reader.readLongOrNull(offsets[10]);
  object.zipAfterDownload = reader.readBool(offsets[12]);
  return object;
}

P _cloneTaskDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 1:
      return (reader.readDateTime(offset)) as P;
    case 2:
      return (reader.readBool(offset)) as P;
    case 3:
      return (reader.readBool(offset)) as P;
    case 4:
      return (reader.readString(offset)) as P;
    case 5:
      return (reader.readLongOrNull(offset)) as P;
    case 6:
      return (reader.readStringOrNull(offset)) as P;
    case 7:
      return (reader.readDouble(offset)) as P;
    case 8:
      return (reader.readLong(offset)) as P;
    case 9:
      return (_CloneTaskstatusValueEnumMap[reader.readByteOrNull(offset)] ??
          CloneStatus.pending) as P;
    case 10:
      return (reader.readLongOrNull(offset)) as P;
    case 11:
      return (reader.readString(offset)) as P;
    case 12:
      return (reader.readBool(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

const _CloneTaskstatusEnumValueMap = {
  'pending': 0,
  'downloading': 1,
  'completed': 2,
  'failed': 3,
  'cancelled': 4,
};
const _CloneTaskstatusValueEnumMap = {
  0: CloneStatus.pending,
  1: CloneStatus.downloading,
  2: CloneStatus.completed,
  3: CloneStatus.failed,
  4: CloneStatus.cancelled,
};

Id _cloneTaskGetId(CloneTask object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _cloneTaskGetLinks(CloneTask object) {
  return [];
}

void _cloneTaskAttach(IsarCollection<dynamic> col, Id id, CloneTask object) {
  object.id = id;
}

extension CloneTaskQueryWhereSort
    on QueryBuilder<CloneTask, CloneTask, QWhere> {
  QueryBuilder<CloneTask, CloneTask, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension CloneTaskQueryWhere
    on QueryBuilder<CloneTask, CloneTask, QWhereClause> {
  QueryBuilder<CloneTask, CloneTask, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterWhereClause> idNotEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterWhereClause> idGreaterThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterWhereClause> idLessThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterWhereClause> idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerId,
        includeLower: includeLower,
        upper: upperId,
        includeUpper: includeUpper,
      ));
    });
  }
}

extension CloneTaskQueryFilter
    on QueryBuilder<CloneTask, CloneTask, QFilterCondition> {
  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition>
      completedAtIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'completedAt',
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition>
      completedAtIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'completedAt',
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition> completedAtEqualTo(
      DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'completedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition>
      completedAtGreaterThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'completedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition> completedAtLessThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'completedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition> completedAtBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'completedAt',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition> createdAtEqualTo(
      DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'createdAt',
        value: value,
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition>
      createdAtGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'createdAt',
        value: value,
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition> createdAtLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'createdAt',
        value: value,
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition> createdAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'createdAt',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition> deepCloneEqualTo(
      bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'deepClone',
        value: value,
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition>
      downloadMediaEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'downloadMedia',
        value: value,
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition> downloadPathEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'downloadPath',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition>
      downloadPathGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'downloadPath',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition>
      downloadPathLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'downloadPath',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition> downloadPathBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'downloadPath',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition>
      downloadPathStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'downloadPath',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition>
      downloadPathEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'downloadPath',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition>
      downloadPathContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'downloadPath',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition> downloadPathMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'downloadPath',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition>
      downloadPathIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'downloadPath',
        value: '',
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition>
      downloadPathIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'downloadPath',
        value: '',
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition>
      downloadedSizeIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'downloadedSize',
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition>
      downloadedSizeIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'downloadedSize',
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition>
      downloadedSizeEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'downloadedSize',
        value: value,
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition>
      downloadedSizeGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'downloadedSize',
        value: value,
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition>
      downloadedSizeLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'downloadedSize',
        value: value,
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition>
      downloadedSizeBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'downloadedSize',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition>
      errorMessageIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'errorMessage',
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition>
      errorMessageIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'errorMessage',
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition> errorMessageEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'errorMessage',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition>
      errorMessageGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'errorMessage',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition>
      errorMessageLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'errorMessage',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition> errorMessageBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'errorMessage',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition>
      errorMessageStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'errorMessage',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition>
      errorMessageEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'errorMessage',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition>
      errorMessageContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'errorMessage',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition> errorMessageMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'errorMessage',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition>
      errorMessageIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'errorMessage',
        value: '',
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition>
      errorMessageIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'errorMessage',
        value: '',
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition> idEqualTo(
      Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition> idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition> idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition> idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition> progressEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'progress',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition> progressGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'progress',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition> progressLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'progress',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition> progressBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'progress',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition>
      recursionDepthEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'recursionDepth',
        value: value,
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition>
      recursionDepthGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'recursionDepth',
        value: value,
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition>
      recursionDepthLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'recursionDepth',
        value: value,
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition>
      recursionDepthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'recursionDepth',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition> statusEqualTo(
      CloneStatus value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'status',
        value: value,
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition> statusGreaterThan(
    CloneStatus value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'status',
        value: value,
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition> statusLessThan(
    CloneStatus value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'status',
        value: value,
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition> statusBetween(
    CloneStatus lower,
    CloneStatus upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'status',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition> totalSizeIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'totalSize',
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition>
      totalSizeIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'totalSize',
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition> totalSizeEqualTo(
      int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'totalSize',
        value: value,
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition>
      totalSizeGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'totalSize',
        value: value,
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition> totalSizeLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'totalSize',
        value: value,
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition> totalSizeBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'totalSize',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition> urlEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'url',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition> urlGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'url',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition> urlLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'url',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition> urlBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'url',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition> urlStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'url',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition> urlEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'url',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition> urlContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'url',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition> urlMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'url',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition> urlIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'url',
        value: '',
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition> urlIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'url',
        value: '',
      ));
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterFilterCondition>
      zipAfterDownloadEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'zipAfterDownload',
        value: value,
      ));
    });
  }
}

extension CloneTaskQueryObject
    on QueryBuilder<CloneTask, CloneTask, QFilterCondition> {}

extension CloneTaskQueryLinks
    on QueryBuilder<CloneTask, CloneTask, QFilterCondition> {}

extension CloneTaskQuerySortBy on QueryBuilder<CloneTask, CloneTask, QSortBy> {
  QueryBuilder<CloneTask, CloneTask, QAfterSortBy> sortByCompletedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'completedAt', Sort.asc);
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterSortBy> sortByCompletedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'completedAt', Sort.desc);
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterSortBy> sortByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterSortBy> sortByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterSortBy> sortByDeepClone() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'deepClone', Sort.asc);
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterSortBy> sortByDeepCloneDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'deepClone', Sort.desc);
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterSortBy> sortByDownloadMedia() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'downloadMedia', Sort.asc);
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterSortBy> sortByDownloadMediaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'downloadMedia', Sort.desc);
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterSortBy> sortByDownloadPath() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'downloadPath', Sort.asc);
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterSortBy> sortByDownloadPathDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'downloadPath', Sort.desc);
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterSortBy> sortByDownloadedSize() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'downloadedSize', Sort.asc);
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterSortBy> sortByDownloadedSizeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'downloadedSize', Sort.desc);
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterSortBy> sortByErrorMessage() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'errorMessage', Sort.asc);
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterSortBy> sortByErrorMessageDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'errorMessage', Sort.desc);
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterSortBy> sortByProgress() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'progress', Sort.asc);
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterSortBy> sortByProgressDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'progress', Sort.desc);
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterSortBy> sortByRecursionDepth() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'recursionDepth', Sort.asc);
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterSortBy> sortByRecursionDepthDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'recursionDepth', Sort.desc);
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterSortBy> sortByStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.asc);
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterSortBy> sortByStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.desc);
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterSortBy> sortByTotalSize() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalSize', Sort.asc);
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterSortBy> sortByTotalSizeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalSize', Sort.desc);
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterSortBy> sortByUrl() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'url', Sort.asc);
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterSortBy> sortByUrlDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'url', Sort.desc);
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterSortBy> sortByZipAfterDownload() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'zipAfterDownload', Sort.asc);
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterSortBy>
      sortByZipAfterDownloadDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'zipAfterDownload', Sort.desc);
    });
  }
}

extension CloneTaskQuerySortThenBy
    on QueryBuilder<CloneTask, CloneTask, QSortThenBy> {
  QueryBuilder<CloneTask, CloneTask, QAfterSortBy> thenByCompletedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'completedAt', Sort.asc);
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterSortBy> thenByCompletedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'completedAt', Sort.desc);
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterSortBy> thenByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterSortBy> thenByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterSortBy> thenByDeepClone() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'deepClone', Sort.asc);
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterSortBy> thenByDeepCloneDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'deepClone', Sort.desc);
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterSortBy> thenByDownloadMedia() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'downloadMedia', Sort.asc);
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterSortBy> thenByDownloadMediaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'downloadMedia', Sort.desc);
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterSortBy> thenByDownloadPath() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'downloadPath', Sort.asc);
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterSortBy> thenByDownloadPathDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'downloadPath', Sort.desc);
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterSortBy> thenByDownloadedSize() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'downloadedSize', Sort.asc);
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterSortBy> thenByDownloadedSizeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'downloadedSize', Sort.desc);
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterSortBy> thenByErrorMessage() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'errorMessage', Sort.asc);
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterSortBy> thenByErrorMessageDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'errorMessage', Sort.desc);
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterSortBy> thenByProgress() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'progress', Sort.asc);
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterSortBy> thenByProgressDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'progress', Sort.desc);
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterSortBy> thenByRecursionDepth() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'recursionDepth', Sort.asc);
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterSortBy> thenByRecursionDepthDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'recursionDepth', Sort.desc);
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterSortBy> thenByStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.asc);
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterSortBy> thenByStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.desc);
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterSortBy> thenByTotalSize() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalSize', Sort.asc);
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterSortBy> thenByTotalSizeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalSize', Sort.desc);
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterSortBy> thenByUrl() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'url', Sort.asc);
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterSortBy> thenByUrlDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'url', Sort.desc);
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterSortBy> thenByZipAfterDownload() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'zipAfterDownload', Sort.asc);
    });
  }

  QueryBuilder<CloneTask, CloneTask, QAfterSortBy>
      thenByZipAfterDownloadDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'zipAfterDownload', Sort.desc);
    });
  }
}

extension CloneTaskQueryWhereDistinct
    on QueryBuilder<CloneTask, CloneTask, QDistinct> {
  QueryBuilder<CloneTask, CloneTask, QDistinct> distinctByCompletedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'completedAt');
    });
  }

  QueryBuilder<CloneTask, CloneTask, QDistinct> distinctByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'createdAt');
    });
  }

  QueryBuilder<CloneTask, CloneTask, QDistinct> distinctByDeepClone() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'deepClone');
    });
  }

  QueryBuilder<CloneTask, CloneTask, QDistinct> distinctByDownloadMedia() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'downloadMedia');
    });
  }

  QueryBuilder<CloneTask, CloneTask, QDistinct> distinctByDownloadPath(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'downloadPath', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CloneTask, CloneTask, QDistinct> distinctByDownloadedSize() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'downloadedSize');
    });
  }

  QueryBuilder<CloneTask, CloneTask, QDistinct> distinctByErrorMessage(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'errorMessage', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CloneTask, CloneTask, QDistinct> distinctByProgress() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'progress');
    });
  }

  QueryBuilder<CloneTask, CloneTask, QDistinct> distinctByRecursionDepth() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'recursionDepth');
    });
  }

  QueryBuilder<CloneTask, CloneTask, QDistinct> distinctByStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'status');
    });
  }

  QueryBuilder<CloneTask, CloneTask, QDistinct> distinctByTotalSize() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'totalSize');
    });
  }

  QueryBuilder<CloneTask, CloneTask, QDistinct> distinctByUrl(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'url', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CloneTask, CloneTask, QDistinct> distinctByZipAfterDownload() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'zipAfterDownload');
    });
  }
}

extension CloneTaskQueryProperty
    on QueryBuilder<CloneTask, CloneTask, QQueryProperty> {
  QueryBuilder<CloneTask, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<CloneTask, DateTime?, QQueryOperations> completedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'completedAt');
    });
  }

  QueryBuilder<CloneTask, DateTime, QQueryOperations> createdAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'createdAt');
    });
  }

  QueryBuilder<CloneTask, bool, QQueryOperations> deepCloneProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'deepClone');
    });
  }

  QueryBuilder<CloneTask, bool, QQueryOperations> downloadMediaProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'downloadMedia');
    });
  }

  QueryBuilder<CloneTask, String, QQueryOperations> downloadPathProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'downloadPath');
    });
  }

  QueryBuilder<CloneTask, int?, QQueryOperations> downloadedSizeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'downloadedSize');
    });
  }

  QueryBuilder<CloneTask, String?, QQueryOperations> errorMessageProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'errorMessage');
    });
  }

  QueryBuilder<CloneTask, double, QQueryOperations> progressProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'progress');
    });
  }

  QueryBuilder<CloneTask, int, QQueryOperations> recursionDepthProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'recursionDepth');
    });
  }

  QueryBuilder<CloneTask, CloneStatus, QQueryOperations> statusProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'status');
    });
  }

  QueryBuilder<CloneTask, int?, QQueryOperations> totalSizeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'totalSize');
    });
  }

  QueryBuilder<CloneTask, String, QQueryOperations> urlProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'url');
    });
  }

  QueryBuilder<CloneTask, bool, QQueryOperations> zipAfterDownloadProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'zipAfterDownload');
    });
  }
}
