// import 'dart:convert';
//
// import 'package:http/http.dart' as http;
//
//
//
// class RemoteServices {
//   static var client = http.Client();
//   // static const String baseUrl = "http://192.168.1.60:5001/api/"; //Local
//   static const String baseUrl = "http://4.213.4.88:5001/api/"; //Production
//   // static const String baseUrlIMG = "http://192.168.1.60:5001/uploads/complaints/";   //Local
//   static const String baseUrlIMG = "http://4.213.4.88:5001/uploads/complaints/";   //Production
//   //
//   // static const String baseUrlIMGTHUM = "http://192.168.1.60:5001/uploads/complaint-thumbnails/";   //Local
//   static const String baseUrlIMGTHUM = "http://4.213.4.88:5001/uploads/complaint-thumbnails/";    //Production
//
//   static var header = {
//     'Content-Type': 'application/json',
//     'Accept': 'application/json'
//   };
//   // Get Method for call Apis
//   static Future<http.Response> fetchGetData(String url) async {
//     print('$baseUrl$url');
//     print('token  : ${{ApiClient.box.read('authToken')}}');
//     var clients = http.Client();
//     try {
//       var response = await clients.get(Uri.parse('$baseUrl$url'), headers: {
//         'Content-Type': 'application/json',
//         'Accept': 'application/json',
//         'Authorization': 'Bearer ${ApiClient.box.read('authToken')}'
//       });
//       return response;
//     } finally {
//       clients.close();
//     }
//   }
//
//   // Post Method for call Apis
//   static Future<http.Response> postMethod(String url, Map map) async {
//     print('$baseUrl$url');
//     print("map :: ${jsonEncode(map)}");
//     var h = {
//       'Content-Type': 'application/json; charset=utf-8',
//       'Accept': '*/*'
//     };
//     try {
//       var response = await http.Client().post(Uri.parse('$baseUrl$url'),
//           headers: h, body: JsonEncoder().convert(map));
//       print(response.statusCode);
//       print('response.body ${response.body}');
//       return response;
//     } finally {}
//   }
//
//   static Future<http.Response> postMethodWithToken(String url, Map map) async {
//     print('$baseUrl$url');
//     print('authToken ::  ${ApiClient.box.read('authToken')}');
//     print("map :: ${jsonEncode(map)}");
//     var h = {
//       'Content-Type': 'application/json; charset=utf-8',
//       'Accept': '*/*',
//       'Authorization': 'Bearer ${ApiClient.box.read('authToken')}'
//     };
//     try {
//       var response = await http.Client().post(Uri.parse('$baseUrl$url'),
//           headers: h, body: JsonEncoder().convert(map));
//       print(response.statusCode);
//       print('response.body ${response.body}');
//       return response;
//     } finally {}
//   }
//
//   // Put Method for call Apis
//   static Future<http.Response> fetchPutData(Map map, String url) async {
//     print('$baseUrl$url');
//     var client = http.Client();
//     try {
//       var response = await client.put(Uri.parse('$baseUrl$url'),
//           headers: {
//             'Content-Type': 'application/json',
//             'Authorization': 'Bearer ${ApiClient.box.read('authToken')}'
//           },
//           body: const JsonEncoder().convert(map));
//       return response;
//     } finally {
//       client.close();
//     }
//   }
//
//   static Future<http.Response> fetchPutDataWithoutBody(String url) async {
//     print('$baseUrl$url');
//     var client = http.Client();
//     try {
//       var response = await client.put(Uri.parse('$baseUrl$url'), headers: {
//         'Content-Type': 'application/json',
//         'Authorization': 'Bearer ${ApiClient.box.read('authToken')}'
//       });
//       return response;
//     } finally {
//       client.close();
//     }
//   }
//
//   // Delete Method for call Apis
//   static Future<http.Response> deleteData(Map map, String url) async {
//     print('$baseUrl$url');
//     var clients = http.Client();
//     try {
//       var response = await clients.delete(Uri.parse('$baseUrl$url'),
//           headers: {
//             'Content-Type': 'application/json',
//             'Accept': 'application/json',
//             'Authorization': 'Bearer ${ApiClient.box.read('authToken')}'
//           },
//           body: JsonEncoder().convert(map));
//       return response;
//     } finally {
//       clients.close();
//     }
//   }
// }
