import 'package:souqplus_customer_app/features/home/data/models/banner_model.dart';
import 'package:souqplus_customer_app/features/home/data/models/category_model.dart';
import 'package:souqplus_customer_app/features/home/data/models/product_model.dart';

/// Mock data for Home feature — replace with real API calls later.

const List<BannerModel> mockBanners = [
  BannerModel(
    id: '1',
    imageUrl: 'https://placehold.co/800x400/9C27B0/FFFFFF/png?text=خصومات+تصل+50%25',
  ),
  BannerModel(
    id: '2',
    imageUrl: 'https://placehold.co/800x400/E91E63/FFFFFF/png?text=عروض+الصيف',
  ),
  BannerModel(
    id: '3',
    imageUrl: 'https://placehold.co/800x400/FF9800/FFFFFF/png?text=وصل+حديثاً',
  ),
];

const List<CategoryModel> mockCategories = [
  CategoryModel(id: '1', name: 'ملابس', iconUrl: 'clothing'),
  CategoryModel(id: '2', name: 'عطور', iconUrl: 'perfume'),
  CategoryModel(id: '3', name: 'ساعات', iconUrl: 'watch'),
  CategoryModel(id: '4', name: 'ذهب وفضة', iconUrl: 'jewelry'),
  CategoryModel(id: '5', name: 'إلكترونيات', iconUrl: 'electronics'),
  CategoryModel(id: '6', name: 'أحذية', iconUrl: 'shoes'),
  CategoryModel(id: '7', name: 'حقائب', iconUrl: 'bags'),
  CategoryModel(id: '8', name: 'اكسسوارات', iconUrl: 'accessories'),
];

const List<ProductModel> mockProducts = [
  ProductModel(
    id: '1',
    name: 'قميص رجالي كلاسيك',
    imageUrl: 'https://placehold.co/400x400/F5F5F5/333333/png?text=قميص',
    price: 250.0,
    discountPrice: 199.0,
    storeId: '1',
    storeName: 'متجر الأناقة',
    description: 'قميص رجالي كلاسيكي مصنوع من أجود أنواع القطن. مناسب للمناسبات الرسمية وغير الرسمية.',
    availableQuantity: 15,
  ),
  ProductModel(
    id: '2',
    name: 'عطر فاخر - عود',
    imageUrl: 'https://placehold.co/400x400/F5F5F5/333333/png?text=عطر',
    price: 450.0,
    storeId: '2',
    storeName: 'بيت العطور',
    description: 'عطر عود فاخر بتركيبة مميزة تدوم طويلاً.',
    availableQuantity: 30,
  ),
  ProductModel(
    id: '3',
    name: 'ساعة يد أنيقة',
    imageUrl: 'https://placehold.co/400x400/F5F5F5/333333/png?text=ساعة',
    price: 1200.0,
    discountPrice: 950.0,
    storeId: '3',
    storeName: 'عالم الساعات',
    description: 'ساعة يد أنيقة بتصميم عصري وحركة كوارتز دقيقة.',
    availableQuantity: 8,
  ),
  ProductModel(
    id: '4',
    name: 'سلسال ذهب عيار 21',
    imageUrl: 'https://placehold.co/400x400/F5F5F5/333333/png?text=سلسال',
    price: 3500.0,
    storeId: '4',
    storeName: 'مجوهرات النخبة',
    description: 'سلسال ذهب عيار 21 بتصميم راقي ومميز.',
    availableQuantity: 5,
  ),
  ProductModel(
    id: '5',
    name: 'حذاء رياضي',
    imageUrl: 'https://placehold.co/400x400/F5F5F5/333333/png?text=حذاء',
    price: 320.0,
    discountPrice: 260.0,
    storeId: '5',
    storeName: 'سبورت شوب',
    description: 'حذاء رياضي مريح ومتين لجميع الأنشطة الرياضية.',
    availableQuantity: 20,
  ),
  ProductModel(
    id: '6',
    name: 'سماعات بلوتوث',
    imageUrl: 'https://placehold.co/400x400/F5F5F5/333333/png?text=سماعات',
    price: 180.0,
    storeId: '6',
    storeName: 'تك ستور',
    description: 'سماعات بلوتوث لاسلكية بجودة صوت عالية وبطارية تدوم 24 ساعة.',
    availableQuantity: 50,
  ),
];
