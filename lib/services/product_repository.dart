import '../data/sample_data.dart';
import '../models/banner_model.dart';
import '../models/category_model.dart';
import '../models/product_model.dart';

/// Data access layer — swap implementation for API calls later.
abstract class ProductRepository {
  List<ProductModel> getFashionProducts();
  List<ProductModel> getGroceryProducts();
  List<CategoryModel> getFashionCategories();
  List<CategoryModel> getGroceryCategories();
  List<BannerModel> getFashionBanners();
  List<BannerModel> getGroceryBanners();
  List<ProductModel> getFrequentlyBought();
}

class LocalProductRepository implements ProductRepository {
  const LocalProductRepository();

  @override
  List<ProductModel> getFashionProducts() => SampleData.fashionProducts;

  @override
  List<ProductModel> getGroceryProducts() => SampleData.groceryProducts;

  @override
  List<CategoryModel> getFashionCategories() => SampleData.fashionCategories;

  @override
  List<CategoryModel> getGroceryCategories() => SampleData.groceryCategories;

  @override
  List<BannerModel> getFashionBanners() => SampleData.fashionBanners;

  @override
  List<BannerModel> getGroceryBanners() => SampleData.groceryBanners;

  @override
  List<ProductModel> getFrequentlyBought() => SampleData.frequentlyBought;
}
