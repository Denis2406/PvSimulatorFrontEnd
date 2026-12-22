import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pv_simulator_sys/models/appliance.dart';
import 'package:pv_simulator_sys/repositories/appliance_repository.dart';

final applianceRepositoryProvider =
    Provider<IApplianceRepository>((ref) => ApplianceRepository());
final applianceList =
    FutureProvider.autoDispose<ApplianceResponse>((ref) async {
  final repository = ref.watch(applianceRepositoryProvider);
  return repository.fetchApplianceList();
});

class ApplianceFormNotifier extends ChangeNotifier {
  ApplianceFormNotifier(this.ref) : super();

  final Ref ref;

  Future<ApplianceCreateResponse> onSubmitAppliance(Appliance appliance) async {
    final repository = ref.read(applianceRepositoryProvider);
    late ApplianceCreateResponse res;

    if (appliance.applianceId == 0) {
      //if id is equal to zero create new user!
      res = await repository.createNewAppliance(appliance);
    } else {
      //update user details
      // res = await repository.updateUserDetails(user.id, user);
    }
    return res;
  }
}

final applianceFormProvider =
    ChangeNotifierProvider<ApplianceFormNotifier>((ref) {
  return ApplianceFormNotifier(ref);
});

class UpdateApplianceNotifier extends ChangeNotifier {
  UpdateApplianceNotifier(this.ref) : super();

  final Ref ref;

  Future<ApplianceCreateResponse> onUpdateAppliance(
      int applianceId, Appliance appliance) async {
    final repository = ref.read(applianceRepositoryProvider);
    late ApplianceCreateResponse res;

    if (applianceId != 0) {
      //if id is equal to zero create new user!
      res = await repository.updateApplianceDetails(applianceId, appliance);
    } else {
      //update user details
      // res = await repository.updateUserDetails(user.id, user);
    }
    return res;
  }
}

final updateApplianceProvider =
    ChangeNotifierProvider<UpdateApplianceNotifier>((ref) {
  return UpdateApplianceNotifier(ref);
});

final singleApplianceProvider = FutureProvider.autoDispose
    .family<ApplianceCreateResponse, int>((ref, applianceId) async {
  final repository = ref.read(applianceRepositoryProvider);
  return repository.getApplianceById(applianceId);
});

class DeleteApplianceNotifier extends ChangeNotifier {
  DeleteApplianceNotifier(this.ref) : super();

  final Ref ref;

  Future<ApplianceCreateResponse> onDeleteAppliance(int applianceId) async {
    final repository = ref.read(applianceRepositoryProvider);
    late ApplianceCreateResponse response;

    if (applianceId != 0) {
      //if id is equal to zero create new user!
      response = await repository.deleteApplianceById(applianceId);
    } else {
      //update user details
      // res = await repository.updateUserDetails(user.id, user);
    }
    return response;
  }
}

final deleteApplianceProvider =
    ChangeNotifierProvider<DeleteApplianceNotifier>((ref) {
  return DeleteApplianceNotifier(ref);
});
