import 'dart:io';

import 'package:http/http.dart' as http;

abstract class Failure {
  final String errorMessage;

  Failure(this.errorMessage);
}

class ServerFailure extends Failure {
  ServerFailure(super.errorMessage);

  /// Handle exceptions like SocketException, HttpException, etc.
  factory ServerFailure.fromException(dynamic e) {
    if (e is SocketException) {
      return ServerFailure("لا يوجد اتصال بالإنترنت. يُرجى التحقق من شبكتك.");
    } else if (e is HttpException) {
      return ServerFailure("تعذّر الوصول إلى الخادم. يُرجى المحاولة مرة أخرى.");
    } else if (e is FormatException) {
      return ServerFailure("تم استلام تنسيق بيانات غير صالح من الخادم.");
    } else {
      return ServerFailure("حدث خطأ غير متوقع. يُرجى المحاولة مرة أخرى.");
    }
  }

  /// Handle error responses from the server
  factory ServerFailure.fromResponse(http.Response response) {
    final statusCode = response.statusCode;

    if (statusCode == 400 || statusCode == 401 || statusCode == 403) {
      return ServerFailure("طلب غير مصرح به  . [$statusCode]");
    } else if (statusCode == 404) {
      return ServerFailure("لم يتم العثور على طلبك، يرجى المحاولة لاحقًا.");
    } else if (statusCode == 500) {
      return ServerFailure("هناك مشكلة بالخادم، يرجى المحاولة لاحقًا.");
    } else {
      return ServerFailure(
          "خطأ غير متوقع [$statusCode].الرجاء المحاولة مرة أخرى.");
    }
  }
}
