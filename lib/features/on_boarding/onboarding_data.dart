class OnBoardingData {
  final String image;
  final String titleDecription;
  final String subTitleDecription;

  const OnBoardingData({
    required this.image,
    required this.titleDecription,
    required this.subTitleDecription,
  });
}

const List<OnBoardingData> onBoardingDataList = [
  OnBoardingData(
    image: 'assets/images/on_boarding_1.png',
    titleDecription: 'تحكم كامل في حساباتك',
    subTitleDecription:
        'تابع حركة أموالك اليومية من شاشة واحدة واضحة وسهلة الاستخدام، مع تجربة مصممة لتوفير الوقت وتقليل الأخطاء.',
  ),
  OnBoardingData(
    image: 'assets/images/on_boarding_2.png',
    titleDecription: 'إدارة مبيعات أسرع',
    subTitleDecription:
        'أضف عمليات البيع، راجع تفاصيلها، واحتفظ بسجل مرتب يساعدك على فهم أداء نشاطك بدون تعقيد.',
  ),
  OnBoardingData(
    image: 'assets/images/on_boarding_3.png',
    titleDecription: 'قرارات أوضح كل يوم',
    subTitleDecription:
        'اعرف أين تذهب الإيرادات والمصروفات، واستفد من عرض منظم يمنحك صورة دقيقة عن حساباتك.',
  ),
];
