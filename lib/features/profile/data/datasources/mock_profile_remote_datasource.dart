import 'dart:convert';

import '../../../../core/errors/exceptions.dart';
import '../../../../core/storage/secure_storage.dart';
import '../../../../core/utils/mock_latency.dart';
import '../../../auth/data/models/user_model.dart';
import '../../domain/entities/business.dart';
import '../models/business_model.dart';
import '../models/profile_snapshot_model.dart';
import 'profile_remote_datasource.dart';

class MockProfileRemoteDataSource implements ProfileRemoteDataSource {
  MockProfileRemoteDataSource(this._storage);

  static const String _cachedUserKey = 'auth.user_json';

  final SecureStorage _storage;

  @override
  Future<ProfileSnapshotModel> getProfile(String userId) async {
    await MockLatency.simulate();
    MockLatency.maybeFail();

    final userJson = await _storage.read(_cachedUserKey);
    if (userJson == null) {
      throw const ServerException('No cached user available for profile.');
    }

    final user = UserModel.fromJson(
      jsonDecode(userJson) as Map<String, dynamic>,
    );

    final businesses = _buildBusinesses();
    return ProfileSnapshotModel(user: user, businesses: businesses);
  }

  List<BusinessModel> _buildBusinesses() {
    final now = DateTime.now();
    return [
      BusinessModel(
        id: 'biz-1',
        name: 'Khorezm Textile Co.',
        industry: 'Manufacturing',
        employeeCount: 124,
        monthlyRevenueUsd: 184_500,
        status: BusinessStatus.active,
        foundedDate: DateTime(now.year - 8, 3, 14),
        location: 'Urgench, Uzbekistan',
        description:
            'Cotton and silk textiles for European labels, with two factories along the Amu Darya.',
        logoUrl: 'https://api.dicebear.com/7.x/shapes/png?seed=khorezm',
      ),
      BusinessModel(
        id: 'biz-2',
        name: 'Tashkent Coffee Roasters',
        industry: 'Hospitality',
        employeeCount: 18,
        monthlyRevenueUsd: 27_300,
        status: BusinessStatus.active,
        foundedDate: DateTime(now.year - 3, 9),
        location: 'Tashkent, Uzbekistan',
        description:
            'Specialty coffee bar and small-batch roastery in the Mirobod district.',
        logoUrl: 'https://api.dicebear.com/7.x/shapes/png?seed=coffee',
      ),
      BusinessModel(
        id: 'biz-3',
        name: 'Silk Road Logistics LLC',
        industry: 'Freight & Logistics',
        employeeCount: 64,
        monthlyRevenueUsd: 412_000,
        status: BusinessStatus.pending,
        foundedDate: DateTime(now.year - 5, 6, 20),
        location: 'Samarkand, Uzbekistan',
        description:
            'Cross-border trucking between Central Asia and the EU, awaiting renewed TIR licensing.',
        logoUrl: 'https://api.dicebear.com/7.x/shapes/png?seed=silkroad',
      ),
      BusinessModel(
        id: 'biz-4',
        name: 'Bukhara Solar',
        industry: 'Energy',
        employeeCount: 9,
        monthlyRevenueUsd: 11_800,
        status: BusinessStatus.suspended,
        foundedDate: DateTime(now.year - 2, 1, 4),
        location: 'Bukhara, Uzbekistan',
        description:
            'Residential solar installations — operations paused pending grid certification.',
        logoUrl: 'https://api.dicebear.com/7.x/shapes/png?seed=solar',
      ),
    ];
  }
}
