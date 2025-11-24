import 'package:apps/core/data/error/exceptions.dart';
import 'package:apps/core/data/network/api_constants.dart';
import 'package:apps/core/data/network/error_message_model.dart';
import 'package:apps/home/data/models/DetailProductModel.dart';
import 'package:apps/home/data/models/ProductModel.dart';
import 'package:dio/dio.dart';

abstract class HomeRemoteDataSource {
  Future<List<ProductListModel>> getAllProducts();
  Future<ProductDetailModel> getDetailProduct(int id);
}

class HomeRemoteDataSourceImpl extends HomeRemoteDataSource {
  @override
  Future<List<ProductListModel>> getAllProducts() async {
    final response = await Dio().get(ApiConstants.listProductsPath);

    if (response.statusCode == 200) {
      return List<ProductListModel>.from(
        (response.data as List).map((e) => ProductListModel.fromJson(e)),
      );
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(response.data),
      );
    }
  }

  @override
  Future<ProductDetailModel> getDetailProduct(int id) async {
    final response = await Dio().get("${ApiConstants.listProductsPath}/$id");
    print("RESPONSE DATA: ${response.data}");
    if (response.statusCode == 200) {
      return ProductDetailModel.fromJson(response.data);
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(response.data),
      );
    }
  }
}
