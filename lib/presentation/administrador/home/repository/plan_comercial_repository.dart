
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/plan_comercial_datasource.dart';
import '../models/plan_comercial_api_model.dart';


class PlanComercialRepository {
  PlanComercialRepository({required this.dataSource});

  final PlanComercialApiDataSource dataSource;

  // Future<bool> fetchAndSavePlanesComerciales() {
  //   return dataSource.fetchAndSavePlanesComerciales();
  // }

  Future<List<PlanComercialModel>> getPlanesComerciales() {
    return dataSource.getPlanesComercialesFromFirestore();
  }


}

final planComercialApiRepositoryProvider = Provider(
  (ref) => PlanComercialRepository(
    dataSource: ref.read(planesComercialesApiDataSourceProvider),
  ),
);
