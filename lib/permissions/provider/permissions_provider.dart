import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:permission_handler/permission_handler.dart';


//state notifier provider
final permissionsProvider = StateNotifierProvider<PermissionsNotifier, PermissionsState>((ref) {
  return PermissionsNotifier();
});


class PermissionsNotifier extends StateNotifier<PermissionsState> {
  
  PermissionsNotifier(): super( PermissionsState() );


  Future<void> checkPermissions() async {
    
    final permissionsArray = await Future.wait([
        Permission.camera.status,
        Permission.nearbyWifiDevices.status,
    ]);

    state = state.copyWith(
      camera           : permissionsArray[0],
      bluetooth     : permissionsArray[1],
    );

  }
  

  openSettinsScreen() {
    openAppSettings();
  }

  void _checkPerssionState( PermissionStatus status ) {
    if ( status == PermissionStatus.permanentlyDenied || status == PermissionStatus.denied ) {
      openSettinsScreen();
    }
  }

  requestCameraAccess() async {
    final status = await Permission.camera.request();
    state = state.copyWith( camera: status );

    _checkPerssionState(status);
  }

  requestBluetoothScanAccess() async {
    final status = await Permission.nearbyWifiDevices.request();
    state = state.copyWith( bluetooth: status );

    _checkPerssionState(status);
  }



}




class PermissionsState {

  final PermissionStatus camera;
  final PermissionStatus bluetooth;

  PermissionsState({
    this.camera         = PermissionStatus.denied, 
    this.bluetooth      = PermissionStatus.denied, 
  });

  get cameraGranted {
    return camera == PermissionStatus.granted;
  }

  get bluetoothGranted {
    return bluetooth == PermissionStatus.granted;
  }

  PermissionsState copyWith({
    PermissionStatus? camera,
    PermissionStatus? bluetooth,
    
  }) => PermissionsState(
    camera           : camera ?? this.camera,
    bluetooth        : bluetooth ?? this.bluetooth,
  );


}