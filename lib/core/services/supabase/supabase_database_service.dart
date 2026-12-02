import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../config/error_handler/guard_supabase.dart';

typedef Json = Map<String, dynamic>;

@LazySingleton()
class SupabaseDatabaseService {
  final SupabaseClient _client;
  new(this._client);

  Future<List<Json>> select(
    String table, {
    String columns = '*',
    Map<String, Object>? match,
    String? orderBy,
    bool ascending = true,
  }) => guardSupabase(() async {
    var query = _client.from(table).select(columns);
    if (match != null) query = query.match(match);
    if (orderBy != null) return query.order(orderBy, ascending: ascending);
    return await query;
  });

  Future<Json> insert(String table, Json data) =>
      guardSupabase(() => _client.from(table).insert(data).select().single());

  Future<dynamic> update(
    String table,
    Json data, {
    required Map<String, Object> match,
  }) => guardSupabase(() => _client.from(table).update(data).match(match).select());

  Future<void> delete(String table, {required Map<String, Object> match}) =>
      guardSupabase(() => _client.from(table).delete().match(match));

  Future<dynamic> rpc(String function, {Json? params}) => guardSupabase(() => _client.rpc(function, params: params));

  Stream<List<Json>> streamTable(
    String table, {
    required List<String> primaryKey,
    String? filterColumn,
    Object? filterValue,
    String? orderBy,
    bool ascending = true,
    int? limit,
  }) {
    SupabaseStreamFilterBuilder builder = _client.from(table).stream(primaryKey: primaryKey);

    SupabaseStreamBuilder query = (filterColumn != null && filterValue != null)
        ? builder.eq(filterColumn, filterValue)
        : builder;

    if (orderBy != null) query = query.order(orderBy, ascending: ascending);
    if (limit != null) query = query.limit(limit);

    return query;
  }
}
