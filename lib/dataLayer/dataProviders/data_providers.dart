import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:mero_bolee_final/dataLayer/dataProviders/api_base.dart';
import 'package:mero_bolee_final/dataLayer/dataProviders/api_path.dart';
import 'package:mero_bolee_final/dataLayer/model/signup_model.dart';
import 'package:mero_bolee_final/dataLayer/response/auth_response.dart';
import 'package:mero_bolee_final/dataLayer/response/country_response.dart';
import 'package:mero_bolee_final/dataLayer/response/document_response.dart';
import 'package:mero_bolee_final/dataLayer/response/email_response.dart';
import 'package:mero_bolee_final/dataLayer/response/history_response.dart';
import 'package:mero_bolee_final/dataLayer/response/marketplace_response.dart';
import 'package:mero_bolee_final/dataLayer/response/profile_response.dart';
import 'package:mero_bolee_final/dataLayer/response/province_response.dart';
import 'package:mero_bolee_final/dataLayer/response/register_response.dart';
import 'package:mero_bolee_final/dataLayer/response/tender_detail_response.dart';
import 'package:mero_bolee_final/utils/constants.dart';

import 'data_log.dart';
import 'dio_exception.dart';

class DataProvider {
  late Dio dio;

  DataProvider() {
    BaseOptions options = BaseOptions(
      receiveTimeout: 30000,
      connectTimeout: 30000,
      validateStatus: (status) => true,
      followRedirects: false,
    );

    dio = Dio(options);

    dio.options.headers.addAll({
      'content-type': 'application/json',
      // 'authorization': AppSession.accessToken == null
      //     ? ""
      //     : 'Bearer ' + AppSession.accessToken.toString()
    });

    dio.interceptors.add(DataLog());
  }
  Future<CountryResponse> getCountry() async {
    try {
      Response response = await dio.get(
        APIBase.baseUrl + APIPathHelper.getValue(APIPath.country),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return CountryResponse.fromJson(response.data);
      } else {
        throw DioException.handleError(
            response.statusCode ?? 404, response.statusMessage.toString());
      }
    } on DioError catch (e) {
      throw DioException.fromDioError(e).toString();
    }
  }

  Future<ProvinceResponse> getProvince() async {
    try {
      Response response = await dio.get(
        APIBase.baseUrl + APIPathHelper.getValue(APIPath.province),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return ProvinceResponse.fromJson(response.data);
      } else {
        throw DioException.handleError(
            response.statusCode ?? 404, response.statusMessage.toString());
      }
    } on DioError catch (e) {
      throw DioException.fromDioError(e).toString();
    }
  }

  Future<AuthResponse> performLogin(String email, String password) async {
    try {
      Response response = await dio.post(
          APIBase.baseUrl + APIPathHelper.getValue(APIPath.login),
          data: jsonEncode({"email": email, "password": password}));

      if (response.statusCode == 200 || response.statusCode == 201) {
        return AuthResponse.fromJson(response.data);
      } else {
        throw DioException.handleError(
            response.statusCode ?? 404, response.statusMessage.toString());
      }
    } on DioError catch (e) {
      throw DioException.fromDioError(e).toString();
    }
  }

  Future<AuthResponse> performBidderLogin(String email, String password) async {
    try {
      Response response = await dio.post(
          APIBase.baseUrl + APIPathHelper.getValue(APIPath.bidInviter),
          data: jsonEncode({"email": email, "password": password}));

      if (response.statusCode == 200 || response.statusCode == 201) {
        return AuthResponse.fromJson(response.data);
      } else {
        throw DioException.handleError(
            response.statusCode ?? 404, response.statusMessage.toString());
      }
    } on DioError catch (e) {
      throw DioException.fromDioError(e).toString();
    }
  }

  Future<RegisterResponse> performBidderSignUp(SignUpModel model) async {
    try {
      Response response = await dio.post(
          APIBase.baseUrl + APIPathHelper.getValue(APIPath.bidInviter),
          data: jsonEncode(model.toJson()));

      if (response.statusCode == 200 || response.statusCode == 201) {
        return RegisterResponse.fromJson(response.data);
      } else {
        throw DioException.handleError(
            response.statusCode ?? 404, response.statusMessage.toString());
      }
    } on DioError catch (e) {
      throw DioException.fromDioError(e).toString();
    }
  }

  Future<DocumentResponse> getDocuments(String companyId) async {
    try {
      Response response = await dio.get(
          APIBase.baseUrl +
              APIPathHelper.getValue(APIPath.getDocuments) +
              "?companyId=43",
          options: Options(headers: {
            'authorization': "Bearer " + UserPreferences.getToken().toString()
          }));

      if (response.statusCode == 200 || response.statusCode == 201) {
        return DocumentResponse.fromJson(response.data);
      } else {
        throw DioException.handleError(
            response.statusCode ?? 404, response.statusMessage.toString());
      }
    } on DioError catch (e) {
      throw DioException.fromDioError(e).toString();
    }
  }

  Future<DocumentResponse> getBidderDocuments(String companyId) async {
    try {
      Response response = await dio.get(
          APIBase.baseUrl +
              APIPathHelper.getValue(APIPath.getDocuments) +
              "?companyId=43",
          options: Options(headers: {
            'authorization': "Bearer " + UserPreferences.getToken().toString()
          }));

      if (response.statusCode == 200 || response.statusCode == 201) {
        return DocumentResponse.fromJson(response.data);
      } else {
        throw DioException.handleError(
            response.statusCode ?? 404, response.statusMessage.toString());
      }
    } on DioError catch (e) {
      throw DioException.fromDioError(e).toString();
    }
  }

  Future<MarketPlaceResponse> getMarketPlace(int pageNumber) async {
    try {
      Response response = await dio.get(
          APIBase.baseUrl +
              APIPathHelper.getValue(APIPath.marketplace) +
              "?size=10&pageNo=$pageNumber",
          options: Options(headers: {
            'authorization': "Bearer " + UserPreferences.getToken().toString()
          }));

      if (response.statusCode == 200 || response.statusCode == 201) {
        return MarketPlaceResponse.fromJson(response.data);
      } else {
        throw DioException.handleError(
            response.statusCode ?? 404, response.statusMessage.toString());
      }
    } on DioError catch (e) {
      throw DioException.fromDioError(e).toString();
    }
  }

  Future<MarketPlaceResponse> getUpcomingBids(int pageNumber) async {
    try {
      Response response = await dio.get(
          APIBase.baseUrl +
              APIPathHelper.getValue(APIPath.upcoming) +
              "?companyId=43&isAlert=false&size=10&pageNo=$pageNumber",
          options: Options(headers: {
            'authorization': "Bearer " + UserPreferences.getToken().toString()
          }));

      if (response.statusCode == 200 || response.statusCode == 201) {
        return MarketPlaceResponse.fromJson(response.data);
      } else {
        throw DioException.handleError(
            response.statusCode ?? 404, response.statusMessage.toString());
      }
    } on DioError catch (e) {
      throw DioException.fromDioError(e).toString();
    }
  }

  Future<MarketPlaceResponse> getWatchList(int pageNumber) async {
    try {
      Response response = await dio.get(
          APIBase.baseUrl +
              APIPathHelper.getValue(APIPath.watchList) +
              "?userId=39&companyId=43&pageNo=$pageNumber",
          options: Options(headers: {
            'authorization': "Bearer " + UserPreferences.getToken().toString()
          }));

      if (response.statusCode == 200 || response.statusCode == 201) {
        return MarketPlaceResponse.fromJson(response.data);
      } else {
        throw DioException.handleError(
            response.statusCode ?? 404, response.statusMessage.toString());
      }
    } on DioError catch (e) {
      throw DioException.fromDioError(e).toString();
    }
  }

  Future<EmailResponse> getOutbox(int pageNumber) async {
    try {
      Response response = await dio.get(
          APIBase.baseUrl +
              APIPathHelper.getValue(APIPath.outbox) +
              "?userId=39&companyId=43&size=1000&pageNo=$pageNumber",
          options: Options(headers: {
            'authorization': "Bearer " + UserPreferences.getToken().toString()
          }));

      if (response.statusCode == 200 || response.statusCode == 201) {
        return EmailResponse.fromJson(response.data);
      } else {
        throw DioException.handleError(
            response.statusCode ?? 404, response.statusMessage.toString());
      }
    } on DioError catch (e) {
      throw DioException.fromDioError(e).toString();
    }
  }

  Future<EmailResponse> getDraft(int pageNumber) async {
    try {
      Response response = await dio.get(
          APIBase.baseUrl +
              APIPathHelper.getValue(APIPath.draft) +
              "?userId=39&companyId=43&size=1000&pageNo=$pageNumber",
          options: Options(headers: {
            'authorization': "Bearer " + UserPreferences.getToken().toString()
          }));

      if (response.statusCode == 200 || response.statusCode == 201) {
        return EmailResponse.fromJson(response.data);
      } else {
        throw DioException.handleError(
            response.statusCode ?? 404, response.statusMessage.toString());
      }
    } on DioError catch (e) {
      throw DioException.fromDioError(e).toString();
    }
  }

  Future<HistoryResponse> getHistory(int pageNumber) async {
    try {
      Response response = await dio.get(
          APIBase.baseUrl +
              APIPathHelper.getValue(APIPath.getHistory) +
              "?supplierCompanyId=43&size=10&pageNo=$pageNumber",
          options: Options(headers: {
            'authorization': "Bearer " + UserPreferences.getToken().toString()
          }));

      if (response.statusCode == 200 || response.statusCode == 201) {
        return HistoryResponse.fromJson(response.data);
      } else {
        throw DioException.handleError(
            response.statusCode ?? 404, response.statusMessage.toString());
      }
    } on DioError catch (e) {
      throw DioException.fromDioError(e).toString();
    }
  }

  Future<MarketPlaceResponse> getBidderHistory(int pageNumber) async {
    try {
      Response response = await dio.get(
          APIBase.baseUrl +
              APIPathHelper.getValue(APIPath.getHistory) +
              "?companyId=34&size=10&pageNo=$pageNumber",
          options: Options(headers: {
            'authorization': "Bearer " + UserPreferences.getToken().toString()
          }));

      if (response.statusCode == 200 || response.statusCode == 201) {
        return MarketPlaceResponse.fromJson(response.data);
      } else {
        throw DioException.handleError(
            response.statusCode ?? 404, response.statusMessage.toString());
      }
    } on DioError catch (e) {
      throw DioException.fromDioError(e).toString();
    }
  }

  Future<ProfileResponse> getProfile() async {
    try {
      Response response = await dio.get(
          APIBase.baseUrl +
              APIPathHelper.getValue(APIPath.profile) +
              "?userId=39&companyId=43",
          options: Options(headers: {
            'authorization': "Bearer " + UserPreferences.getToken().toString()
          }));

      if (response.statusCode == 200 || response.statusCode == 201) {
        return ProfileResponse.fromJson(response.data);
      } else {
        throw DioException.handleError(
            response.statusCode ?? 404, response.statusMessage.toString());
      }
    } on DioError catch (e) {
      throw DioException.fromDioError(e).toString();
    }
  }

  Future<TenderDetailResponse> getTenderDetails(int tenderId) async {
    try {
      Response response = await dio.get(
          APIBase.baseUrl +
              APIPathHelper.getValue(APIPath.tenderDetail) +
              "?tenderId=${tenderId.toString()}",
          options: Options(headers: {
            'authorization': "Bearer " + UserPreferences.getToken().toString()
          }));

      if (response.statusCode == 200 || response.statusCode == 201) {
        return TenderDetailResponse.fromJson(response.data);
      } else {
        throw DioException.handleError(
            response.statusCode ?? 404, response.statusMessage.toString());
      }
    } on DioError catch (e) {
      throw DioException.fromDioError(e).toString();
    }
  }
}
