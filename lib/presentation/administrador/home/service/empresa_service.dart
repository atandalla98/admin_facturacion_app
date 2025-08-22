
// import 'dart:convert';
// import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
// import 'package:http/http.dart' as http;
// import '../models/empresa_info_api.dart';
// import 'get_id_device.dart';
// import 'get_token.dart';


// final FirebaseFirestore firestore = FirebaseFirestore.instance;

// /// **Función para validar y asignar el punto de emisión en Firestore**
// Future<EmpresaInfoApi?> validarPuntoEmision(String uid) async {
//   final String deviceId = await getDeviceId();
//   final DocumentReference docRef = firestore.collection('dispositivosAsignados').doc(uid);

//   // **Verificar si el UID ya está asignado en Firestore**
//   final docSnapshot = await docRef.get();
//   if (docSnapshot.exists) {
//     final data = docSnapshot.data() as Map<String, dynamic>;
//     if (data['dispositivo'] != deviceId) {
//       throw Exception("Este punto de emisión ya está asignado a otro dispositivo.");
//     }
//   }

//   // **Obtener datos desde la API**
//   final empresaInfo = await obtenerDatosEmpresa(uid, "001");
//   if (empresaInfo == null) return null;

//   // **Guardar datos en Firestore**
//   await docRef.set({
//     'dispositivo': deviceId,
//     'timestamp': FieldValue.serverTimestamp(),
//     ...empresaInfo.toJson(),
//   });

//   return empresaInfo;
// }


// /// **Obtener los datos de la empresa desde la API**
// /// 
// Future<EmpresaInfoApi?> obtenerDatosEmpresa(String rucEmpresa, String establecimiento) async {
//   try {
//     final token = await obtenerTokenGuardado();

//     final url = Uri.parse(
//       'http://192.168.100.5/cs-zero-sincroniza-back/public/api/validar/empresa/agencia'
//       '?rucEmpresa=$rucEmpresa&establecimientoAgencia=$establecimiento&origenSincroniza=APVM',
//     );

//     final response = await http.get(
//       url,
//       headers: {
//         'Authorization': 'Bearer $token',
//       },
//     );

//     if (response.statusCode == 200) {
//       final data = json.decode(response.body);
//       return EmpresaInfoApi.fromJson(data['data']);
//     } else {
//       final data = json.decode(response.body);
//       throw data['error'].toString();
//     }
//   } catch (e) {
//     rethrow;
//   }
// }

