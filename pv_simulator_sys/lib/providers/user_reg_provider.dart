import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pv_simulator_sys/models/user_registration.dart';
import 'package:pv_simulator_sys/repositories/auth_service_repository.dart';
import 'package:pv_simulator_sys/repositories/user_reg_repository.dart';

final userRepositoryProvider =
    Provider<IUserRepository>((ref) => UserRepository());
final authServiceProvider = Provider<AuthService>((ref) {
  return AuthService();
});

final userList = FutureProvider.autoDispose<UserListResponse>((ref) async {
  final repository = ref.watch(userRepositoryProvider);
  return repository.fetchUserList();
});

final singleUserProvider = FutureProvider.autoDispose
    .family<UserRegisterResponse, String>((ref, email) async {
  final repository = ref.read(userRepositoryProvider);
  return repository.getUserByEmail(email);
});

class UserFormNotifier extends ChangeNotifier {
  UserFormNotifier(this.ref) : super();

  final Ref ref;

  Future<UserRegisterResponse> onRegisterUser(RegisterUser user) async {
    final repository = ref.read(userRepositoryProvider);
    late UserRegisterResponse res;

    if (user.id == '') {
      //if id is equal to zero create new user!
      res = await repository.registerNewUser(user);
    } else {
      //update user details
      // res = await repository.updateUserDetails(user.id, user);
    }
    return res;
  }
}

final userFormProvider = ChangeNotifierProvider<UserFormNotifier>((ref) {
  return UserFormNotifier(ref);
});

class UpdateUserNotifier extends ChangeNotifier {
  UpdateUserNotifier(this.ref) : super();

  final Ref ref;

  Future<UserRegisterResponse> onUpdateUser(
      String email, RegisterUser user) async {
    final repository = ref.read(userRepositoryProvider);
    late UserRegisterResponse res;

    if (email != '') {
      //updating user details
      res = await repository.updateUserDetails(email, user);
    } else {
      //update user details
      res = await repository.updateUserDetails(user.email, user);
    }
    return res;
  }
}

final updateUserProvider = ChangeNotifierProvider<UpdateUserNotifier>((ref) {
  return UpdateUserNotifier(ref);
});

class DeleteUserNotifier extends ChangeNotifier {
  DeleteUserNotifier(this.ref) : super();

  final Ref ref;

  Future<UserRegisterResponse> onDeleteUser(String email) async {
    final repository = ref.read(userRepositoryProvider);
    UserRegisterResponse res = UserRegisterResponse(
      isSucced: false,
      message: 'User Failed To Delete!',
      data: null,
    );

    try {
      if (email.isNotEmpty) {
        // If id is not empty, delete the user
        res = await repository.deleteUserByEmail(email);
      } else {
        // Handle the case when id is empty
        throw ArgumentError('User ID is null and empty here!');
      }
    } catch (e) {
      print('Error: $e');
      // You can handle the error further if needed
    }
    return res;
  }
}

final deleteUserProvider = ChangeNotifierProvider<DeleteUserNotifier>((ref) {
  return DeleteUserNotifier(ref);
});

class UserRoleNotifier extends StateNotifier<UserRoleState> {
  UserRoleNotifier(this.ref) : super(UserRoleInitial());

  final Ref ref;

  Future<void> makeAdmin(UpdatePermissions permUpdates) async {
    try {
      state = UserRoleLoading();
      final authService = ref.read(authServiceProvider);
      final res = await authService.makeAdmin(permUpdates);
      state = UserRoleSuccess(res);
    } catch (e) {
      state = UserRoleError(e.toString());
    }
  }
}

final userRoleProvider =
    StateNotifierProvider<UserRoleNotifier, UserRoleState>((ref) {
  return UserRoleNotifier(ref);
});

abstract class UserRoleState {
  //void makeAdmin(UpdatePermissions permUpdates) {}
}

class UserRoleInitial extends UserRoleState {}

class UserRoleLoading extends UserRoleState {}

class UserRoleSuccess extends UserRoleState {
  final AuthServicesResponse response;

  UserRoleSuccess(this.response);
}

class UserRoleError extends UserRoleState {
  final String message;

  UserRoleError(this.message);
}

class SeedRolesNotifier extends StateNotifier<AuthServicesResponse?> {
  SeedRolesNotifier(this.ref) : super(null);

  final Ref ref;

  Future<void> seedRoles() async {
    state = await ref.read(seedRolesProvider);
  }
}

final seedRolesProvider =
    StateNotifierProvider<SeedRolesNotifier, AuthServicesResponse?>((ref) {
  return SeedRolesNotifier(ref);
});
