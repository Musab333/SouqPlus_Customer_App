import 'package:souqplus_customer_app/features/home/data/models/product_model.dart';
import 'package:souqplus_customer_app/features/stores/data/models/store_model.dart';

const List<StoreModel> mockStores = [
  StoreModel(
    id: '1',
    name: 'متجر الأناقة',
    ownerName: 'أحمد محمد',
    logoUrl: 'https://placehold.co/200x200/9C27B0/FFFFFF/png?text=الأناقة',
    categoryId: '1',
    categoryName: 'ملابس',
    rating: 4.8,
    location: 'الرياض - حي العليا',
    description: 'متجر متخصص في أحدث صيحات الموضة والملابس الرجالية والنسائية عالية الجودة.',
  ),
  StoreModel(
    id: '2',
    name: 'بيت العطور',
    ownerName: 'سارة خالد',
    logoUrl: 'https://placehold.co/200x200/E91E63/FFFFFF/png?text=بيت+العطور',
    categoryId: '2',
    categoryName: 'عطور',
    rating: 4.9,
    location: 'جدة - شارع التحلية',
    description: 'نقدم أجود العطور العربية والغربية المركزة والمميزة مع ضمان الأصالة.',
  ),
  StoreModel(
    id: '3',
    name: 'عالم الساعات',
    ownerName: 'عمر الفاروق',
    logoUrl: 'https://placehold.co/200x200/FF9800/FFFFFF/png?text=الساعات',
    categoryId: '3',
    categoryName: 'ساعات',
    rating: 4.7,
    location: 'الدمام - الشاطئ',
    description: 'تشكيلة واسعة من الساعات العالمية الأصلية للرجال والنساء.',
  ),
  StoreModel(
    id: '4',
    name: 'مجوهرات النخبة',
    ownerName: 'عبدالله السيد',
    logoUrl: 'https://placehold.co/200x200/FFD700/000000/png?text=النخبة',
    categoryId: '4',
    categoryName: 'ذهب وفضة',
    rating: 5.0,
    location: 'الرياض - سوق الذهب',
    description: 'تصاميم فاخرة من الذهب والفضة والمجوهرات الثمينة لجميع المناسبات.',
  ),
];
