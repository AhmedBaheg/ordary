# Flutter Project Reference

> **Version:** 1.3  
> **Last updated:** 2026-12-08

> **الغرض:** هذا الملف هو المرجع الإلزامي لأي AI Agent أو Developer يعمل على إنشاء مشروع Flutter جديد أو تنفيذ Feature داخله. ضعه في جذر المشروع باسم `PROJECT_REFERENCE.md`، ويجب قراءته والالتزام به قبل كتابة أو تعديل أي كود.
>
> **نطاق الاستخدام:** المشاريع الجديدة فقط. لا يتضمن هذا المرجع خطة لترحيل أو إعادة هيكلة مشاريع قديمة.
> **تحديث 1.3:** تم توضيح الفرق بين Root Screen Widget وPrivate Builder Methods، وإضافة قاعدة تمنع إعادة أي عنصر حذفه المستخدم أو رفضه، وتشديد سياسة Mock Data بحيث يؤدي رفضها إلى UI-only Feature تحتوي على `views` و`widgets` فقط داخل `presentation/`.

---

## 1. القواعد الأساسية غير القابلة للتجاوز

1. التزم بالـ Architecture والـ folder structure المحددين في هذا الملف، مع تطبيق استثناء UI-only الصريح عند رفض Mock Data كما هو موضح في القسم 11.
2. **ممنوع اختراع أي Design من عندك** إذا كان للمشروع Figma، Design System، Assets، Theme أو ملفات Reference موجودة. افحصها واستخدمها أولاً.
3. ممنوع كتابة UI text أو colors أو text styles أو asset paths بشكل مباشر داخل ملفات الشاشات والـ Widgets. استخدم الملفات المركزية المخصصة لها.
4. لا تنشئ لوناً أو Style أو Widget أو Asset مكرراً إذا كان له مرجع موجود بالفعل.
5. لا تغيّر Dependency أو State Management أو طريقة Localization المعتمدة في المشروع من تلقاء نفسك.
6. لا تكتب كل شيء في ملف واحد، ولا تنشئ ملفات أو طبقات شكلية لا تؤدي مسؤولية واضحة.
7. نفّذ المطلوب فقط، ولا تغيّر Features أو Business Logic أو UI غير مرتبط بالمهمة.
8. **لا تُعِد أي شيء حذفه المستخدم أو رفضه في تعديل لاحق.** يشمل ذلك الملفات والـ Widgets والـ UI والعناصر والـ Logic والـ Styles والـ Assets والتعديلات السابقة. راجع أحدث حالة للمشروع وملاحظات المستخدم قبل كل تعديل. حذف المستخدم لعنصر أو رفضه اقتراحاً يعني عدم إعادته تلقائياً، حتى لو كان موجوداً في Reference أو Template أو تنفيذ سابق. لا يُعاد العنصر إلا إذا طلب المستخدم ذلك صراحةً من جديد. عند الشك، لا تسترجعه من تلقاء نفسك؛ اسأل قبل إعادة إضافته.
9. إذا كان هناك قرار أساسي غير محدد ولا يمكن تنفيذه بأمان من دون اختياره، اسأل عنه قبل التنفيذ. لا تستبدل السؤال بافتراض غير موثق.
10. بعد التنفيذ، شغّل أدوات الفحص والاختبارات المناسبة للمشروع، وأصلح الأخطاء الناتجة عن التعديلات قبل تسليم العمل.

---

## 2. Architecture & Main Structure

استخدم **Clean Architecture**، ويكون مجلد `lib` مقسماً إلى `core` و`features`. عند اختيار Mock Data أو طلب تكامل Data فعلي، تكون طبقات الـ Feature هي `data` و`domain` و`presentation`. أما إذا رفض المستخدم Mock Data وكانت المهمة UI فقط، فيُطبّق الاستثناء الحازم في القسم 11: `presentation/views` و`presentation/widgets` فقط، ولا تُنشأ `data` أو `domain` أو `manager`:

```text
lib/
├── core/
│   ├── assets/
│   │   └── app_assets.dart
│   ├── theme/
│   │   ├── app_colors.dart
│   │   ├── app_text_styles.dart
│   │   └── app_theme.dart
│   ├── localization/
│   │   ├── l10n/
│   │   │   ├── app_ar.arb
│   │   │   └── app_en.arb
│   │   └── ... generated/config files
│   ├── responsive/
│   │   └── screen_util_config.dart
│   ├── constants/
│   ├── routing/
│   ├── network/
│   ├── errors/
│   ├── utils/
│   └── widgets/
│
└── features/
    ├── feature_name/
    │   ├── data/
    │   │   ├── data_sources/
    │   │   │   ├── local/
    │   │   │   └── remote/
    │   │   ├── models/
    │   │   └── repo/
    │   ├── domain/
    │   │   ├── entities/
    │   │   ├── repo/
    │   │   └── use_cases/
    │   └── presentation/
    │       ├── manager/
    │       ├── views/
    │       └── widgets/
    │
    └── another_feature/
```

### مسؤوليات الطبقات

#### `core/`
يحتوي على الأدوات والمكونات العامة التي يمكن استخدامها عبر أكثر من Feature، مثل Theme، الألوان، النصوص، Localization، Assets، Responsive setup، Routing، Network configuration، Errors، Utils وShared Widgets.

#### `features/`
كل Feature مستقلة قدر الإمكان، وبداخلها الطبقات الثلاث التالية:

**A. `data/`**
- `data_sources/`: يجب تقسيم مصادر البيانات داخل كل Feature إلى مجلدين واضحين: `local/` و`remote/`.
  - `local/`: البيانات والتخزين المحلي، ويشمل Mock Data عند اعتماد استخدامها.
  - `remote/`: مصادر البيانات الخارجية مثل REST APIs أو Firebase.
  - لا تضع استدعاءات API أو قراءة البيانات مباشرة داخل الـ Views أو Widgets.
- `models/`: DTOs وModels الخاصة بتحويل البيانات من وإلى مصدرها، مع مسؤولية واضحة للـ serialization/deserialization.
- `repositories/`: تنفيذ الـ Repository interfaces الموجودة في Domain، وربط مصادر البيانات بالـ Domain.

**B. `domain/`**
- `entities/`: كيانات المشروع الأساسية، مستقلة عن تفاصيل Flutter أو API.
- `repositories/`: تعريفات أو Contracts الـ Repositories التي تحتاجها Use Cases.
- `use_cases/`: كل Use Case تمثل عملية أو مسؤولية واضحة في الـ Business Logic.
- يجب أن تظل Domain مستقلة عن تفاصيل Data وPresentation وعن مكتبات Flutter قدر الإمكان.

**C. `presentation/`**
- `manager/`: ملفات إدارة الحالة والمنطق المرتبط بحالة الواجهة، وفق State Management المختار للمشروع.
- `views/`: الصفحات والشاشات الرئيسية.
- `widgets/`: مكونات خاصة بهذه الـ Feature وغير مناسبة لإعادة الاستخدام على مستوى التطبيق كله.
- الـ Views تعرض الحالة وتستقبل تفاعلات المستخدم، ولا تحتوي على API calls أو Business Logic ثقيل.

### قواعد الاعتماد بين الطبقات

- Presentation تتعامل مع Domain من خلال Use Cases.
- Data تنفذ Repository Contracts المعرفة في Domain.
- لا تجعل Domain تعتمد على Flutter UI أو Dio أو Firebase أو أي تفاصيل تنفيذية في Data.
- لا تتجاوز الطبقات لمجرد اختصار الكود.
- لا تضع مكوناً خاصاً بـ Feature داخل `core` لمجرد أنه قابل لإعادة الاستخدام داخل نفس الـ Feature.

---

## 3. State Management — يختلف من مشروع لآخر

نوع State Management **ليس ثابتاً في هذا المرجع**. يمكن أن يختلف بين المشاريع، لكن يجب اختيار نظام واحد واضح للمشروع والالتزام به بشكل متسق.

قبل التنفيذ:
1. افحص `pubspec.yaml` وأي ملفات إعداد أو كود موجودة لتحديد النظام المعتمد.
2. في المشروع الجديد الخالي من أي اختيار سابق، لا تفترض Cubit أو Bloc أو Provider أو Riverpod أو غيره. اسأل المستخدم عن الاختيار، أو اعرض الخيارات المناسبة وانتظر اعتماده.
3. بعد اعتماد الاختيار، سجّل اسم النظام في إعدادات المشروع أو في قسم Project Decisions بهذا الملف.
4. ضع ملفات إدارة الحالة داخل `presentation/manager/`، ونظّمها داخلياً وفق النظام المختار.
5. لا تخلط أكثر من State Management system داخل المشروع إلا بطلب صريح وسبب معماري واضح.
6. لا تنقل Business Logic إلى الـ Widgets لمجرد أن نظام الحالة المختار يسمح بذلك.

---

## 4. Screen & Widget Composition Rules

المقصود هو **Widget Class واحدة فقط كـ Root Screen داخل ملف الـ View**، وليس منع استخدام أكثر من Widget في تركيب الشاشة، وليس إلزاماً باستخراج كل جزء صغير من الواجهة إلى ملف منفصل.

- كل ملف داخل `presentation/views/` يحتوي على **Root Screen Widget Class واحدة فقط** تمثل الشاشة، مثل `OnboardView` أو `LoginView`.
- داخل Class الشاشة نفسها، مسموح تماماً كتابة Private Builder Methods مثل `_buildBottomSection()` أو `_buildHeader()` أو `_buildForm()` لإرجاع `Widget` وترتيب الـ UI. هذه Methods وليست Widget Classes إضافية، ولا تحتاج إلى ملفات مستقلة لمجرد أنها تُرجع Widget.
- مسموح أن تستخدم الشاشة عدداً من Widgets الجاهزة أو المستوردة من ملفات أخرى في `children` أو `body` أو غيرها. المقصود بالمنع هو عدم تعريف أكثر من Widget Class مخصصة داخل ملف الـ View نفسه.
- إذا أصبح جزء من الواجهة Section واضحاً ومستقلاً ويستحق أن يكون Widget Class منفصلة، أنشئ له ملف Dart مستقل داخل `features/<feature_name>/presentation/widgets/`، ثم استورده واستخدمه في الشاشة.
- لا يشترط أن تكون الـ Widget المستخرجة مستخدمة في أكثر من شاشة؛ يكفي أن يكون فصلها مفيداً في وضوح الكود أو تنظيمه أو إعادة استخدامه المحتملة.
- لا تقسّم الواجهة بشكل مبالغ فيه: لا تنشئ Widget مستقلة لكل `Row` أو `Container` أو `Padding` أو عنصر صغير لا يضيف فصله وضوحاً أو استقلالية حقيقية.
- استخدم Private Builder Methods عندما يكون الجزء مجرد ترتيب محلي داخل الشاشة، ولا يحتاج إلى Widget Class مستقلة أو ملف منفصل.
- استخرج الجزء إلى Widget Class مستقلة عندما يكون Section واضحاً، أو له مسؤولية/سلوك/حالة مستقلة، أو يحتوي على UI متكرر، أو يجعل فصلُه الشاشة أسهل في القراءة والصيانة.
- كل Widget Class مخصصة يتم استخراجها يجب وضعها في ملف Dart مستقل داخل `presentation/widgets/`. يفضّل أن يحتوي ملف الـ Widget على Class أساسية واحدة ذات اسم واضح.
- يجب أن يكون كل ملف Widget في حدود 100 سطر قدر الإمكان. لا تتجاوز الحد إلا لضرورة حقيقية، ولا تجعل الحد سبباً لتفتيت UI إلى عشرات الملفات الصغيرة.
- انقل الـ Widgets إلى `core/widgets/` فقط عندما تكون عامة ومناسبة لإعادة الاستخدام عبر أكثر من Feature. أما المكونات الخاصة بميزة واحدة فتبقى داخل Feature نفسها.
- دور ملف الشاشة هو تركيب الأقسام، واستدعاء Builder Methods المحلية عند الحاجة، وربط الواجهة بالـ State Management عند وجوده. لا تضع فيه Data Sources أو API calls أو Business Logic ثقيل.

### مثال مطابق للمطلوب

```dart
class OnboardView extends StatelessWidget {
  const OnboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const OnboardBrandHeader(), // Widget مستوردة من ملف مستقل
          _buildBottomSection(),      // Private Builder Method داخل نفس الشاشة
        ],
      ),
    );
  }

  Widget _buildBottomSection() {
    return Column(
      children: const [
        OnboardHeroCopy(),      // Widget مستوردة من ملف مستقل
        OnboardActionsSection(), // Widget مستوردة من ملف مستقل
      ],
    );
  }
}
```

في المثال، `OnboardView` هي الـ Widget Class الوحيدة المعرّفة في ملف الشاشة. أما `_buildBottomSection()` فهي Method مسموح بها، والـ Widgets المستقلة مثل `OnboardBrandHeader` و`OnboardHeroCopy` و`OnboardActionsSection` تكون معرفة في ملفات منفصلة.

**مثال Structure:**

```text
features/onboarding/presentation/
├── views/
│   └── onboard_view.dart
└── widgets/
    ├── onboard_brand_header.dart
    ├── onboard_hero_copy.dart
    └── onboard_actions_section.dart
```

هذا مثال توضيحي فقط؛ لا تنشئ كل هذه الملفات تلقائياً. افصل فقط الأجزاء التي تستحق الفصل فعلاً.
---

## 5. Centralized Styles & Typography

أنشئ ملفاً مركزياً داخل مجلد Theme:

```text
lib/core/theme/app_text_styles.dart
```

القواعد:
- كل TextStyles المستخدمة في التطبيق تُعرّف في `core/theme/app_text_styles.dart`، وتُستخدم عن طريقه.
- لا تكتب `TextStyle(...)` أو `GoogleFonts...` أو قيم font size/weight/color بشكل متكرر داخل Views وWidgets.
- استخدم الخطوط الموجودة في Design System أو Figma أو ملفات المشروع. لا تخترع Font Family من عندك.
- إذا لم توجد خطوط محددة، اسأل المستخدم أو اقترح خيارات واضحة قبل اعتمادها.
- راعِ اللغة العربية والإنجليزية، واتجاه النص، وقابلية القراءة، واختلاف طول النصوص.
- استخدم ScreenUtil في أحجام الخطوط بالطريقة المعتمدة في المشروع، ولا تكرر قيماً عشوائية.
- يمكن أن يحتوي ملف Styles على مجموعات منظمة حسب الاستخدام، مثل Display، Headline، Title، Body، Label، Button، مع أسماء مفهومة وثابتة.
- إذا احتاج المشروع Style جديداً، أضفه إلى الملف المركزي ثم استخدمه؛ لا تنشئ نسخة محلية منه داخل Widget.
- يجب أن تعتمد ألوان النصوص على AppColors أو Theme Tokens، وليس على ألوان مباشرة.

**مثال مرجعي:** ملف `app_text_styles.dart` المرفق يوضح فكرة تجميع TextStyles مركزياً، لكنه ليس قالباً يجب نسخ أسماء Styles أو قيمه حرفياً. أنشئ الـ Styles التي يحتاجها المشروع الفعلي فقط.

---

## 6. Centralized Colors & Theme

اجمع ملفات الألوان والـ TextStyles والـ Theme داخل مجلد واحد:

```text
lib/core/theme/
├── app_colors.dart
├── app_text_styles.dart
└── app_theme.dart
```

القواعد:
- كل ألوان التطبيق تُعرّف مركزياً في `core/theme/app_colors.dart` أو Theme ColorScheme/Theme Extensions المعتمدة.
- ممنوع استخدام `Color(0x...)` أو `Colors.*` مباشرة داخل Views وWidgets؛ أضف اللون أولاً إلى المرجع المركزي إذا كان مطلوباً.
- استخدم أسماء Semantic توضح وظيفة اللون، مثل `textPrimary` و`surface` و`border` و`primary` و`success`، بدلاً من أسماء تربط اللون بمكان واحد إذا كان استخدامه عاماً.
- عند وجود Light/Dark Mode، عرّف القيم المناسبة لكل وضع واربطها بـ ThemeData/ColorScheme.
- لا تفترض أن كل مشروع يحتاج Dark Mode؛ اتبع متطلبات المشروع وتصميمه.
- اجعل حالات Success وWarning وError وInfo واضحة ومركزية عند الحاجة.
- لا تنشئ درجات أو ألواناً جديدة لمجرد تحسين الشكل دون مرجع تصميمي أو موافقة.
- راجع صحة قيم الألوان وHex، ولا تنسخ أخطاء من ملفات أمثلة.

**مثال مرجعي:** ملف `app_colors.dart` المرفق يوضح فكرة فصل ألوان Light وDark والألوان الدلالية، وليس Palette ثابتة لكل المشاريع.

---

## 7. Localization — Arabic & English

استخدم نظام Flutter Localization الرسمي المعتمد على ARB و`gen-l10n`، ما لم يحدد المستخدم نظاماً آخر صراحةً.

التنظيم المقترح:

```text
lib/core/localization/
├── l10n/
│   ├── app_ar.arb
│   └── app_en.arb
└── ... localization configuration / generated output
```

القواعد:
- اجعل العربية والإنجليزية مدعومتين من البداية ما لم يحدد نطاق المشروع لغات مختلفة.
- كل النصوص الثابتة الظاهرة للمستخدم يجب أن تكون في ملفات ARB، وليس داخل Widgets أو Views.
- استخدم مفاتيح واضحة وثابتة، وتجنب تكرار نفس المعنى بمفاتيح مختلفة دون داعٍ.
- استخدم Placeholders وPluralization بالطريقة الرسمية عند وجود قيم متغيرة أو صيغ جمع.
- لا تضع بيانات API أو المحتوى الديناميكي القادم من المستخدم داخل ARB؛ الترجمة مخصصة لنصوص واجهة التطبيق الثابتة.
- اضبط `supportedLocales` و`localizationsDelegates` و`l10n.yaml` والإعدادات اللازمة بشكل صحيح.
- استخدم `AppLocalizations` أو الـ API المولّد في المشروع للوصول للنصوص.
- راعِ RTL للعربية وLTR للإنجليزية، ولا تفترض اتجاهًا ثابتاً لكل العناصر.
- استخدم Directionality وخصائص Flutter المتكيفة مع الاتجاه، وتجنب تثبيت اليمين واليسار دون داعٍ.
- لا تعدّل ملفات Localization المولدة يدوياً؛ عدّل ملفات ARB ثم أعد التوليد.
- لا تنسخ نصوص أو مفاتيح أمثلة ShopLite إلى مشروع مختلف. أنشئ المفاتيح التي تناسب محتوى المشروع الجديد.

**أمثلة مرجعية:** ملفات `app_ar.arb` و`app_en.arb` المرفقة توضح شكل ملفات اللغات واستخدام المفاتيح والـ Placeholders.

---

## 8. Responsive UI & ScreenUtil

استخدم `flutter_screenutil` لتهيئة القياسات المتجاوبة، مع التأكد أن الواجهة مناسبة لمقاسات شاشات الموبايل المختلفة.

القواعد:
- نفّذ تهيئة ScreenUtil مرة واحدة في نقطة الدخول المناسبة للتطبيق، وفق إصدار المكتبة وإعدادات المشروع.
- استخرج `designSize` من مقاس الـ Frame الأساسي في Figma أو من Design Reference المعتمد.
- إذا لم يوجد Design Reference يحدد المقاس الأساسي، لا تدّعِ أن مقاساً معيناً هو المعتمد؛ وضّح الافتراض المقترح واحصل على موافقة المستخدم.
- استخدم وحدات ScreenUtil المناسبة مثل `.w` و`.h` و`.r` و`.sp` عند الحاجة، وباتساق مع إعداد المشروع.
- ScreenUtil وحده لا يضمن Responsive UI. استخدم أيضاً `LayoutBuilder` و`MediaQuery` و`Expanded` و`Flexible` والقيود المناسبة حسب الحالة.
- تجنب الاعتماد على Heights ثابتة كبيرة قد تسبب Overflow على الشاشات القصيرة.
- استخدم Scroll Views للقوائم والمحتوى الذي قد يزيد عن مساحة الشاشة.
- استخدم `SafeArea` وراعِ Status Bar وBottom Insets وKeyboard Insets.
- راعِ اختلاف نسب الشاشات، الشاشات الصغيرة والكبيرة، اتجاه الجهاز عند دعمه، وطول النصوص المترجمة.
- لا تفترض أن كل الأجهزة لها نفس العرض أو الارتفاع أو كثافة البكسلات.
- اختبر الشاشات الأساسية على مقاسات صغيرة ومتوسطة وكبيرة، وتأكد من عدم وجود Overflow أو قص للنصوص أو تداخل للعناصر.
- لا تستخدم قيماً متفرقة للـ Padding وSpacing وRadius بلا نظام؛ عرّف Design Tokens مركزية لها عند تكرارها.

---

## 9. Centralized Assets Registry

أنشئ ملفاً مركزياً مثل:

```text
lib/core/assets/app_assets.dart
```

القواعد:
- كل مسارات الصور والأيقونات والرسوم المتحركة والخطوط والملفات المحلية تُعرّف في Asset Registry مركزي.
- ممنوع كتابة مسارات مثل `assets/images/...` أو `assets/icons/...` مباشرة داخل Views وWidgets.
- استخدم أسماء Constants واضحة تعبّر عن وظيفة الـ Asset، وليس عن مكان ظهوره فقط إن كان سيُستخدم في أكثر من مكان.
- سجّل الـ Assets في `pubspec.yaml` حسب بنية المشروع.
- افحص وجود الملف فعلياً قبل استخدام مساره.
- إذا كان Asset غير موجود، لا تخترع Path ولا تستخدم صورة بديلة بشكل صامت؛ وضّح الناقص واطلب توفيره أو موافقة المستخدم على بديل.
- لا تكرر تعريف نفس المسار بأكثر من اسم دون سبب واضح.
- إذا كان للمشروع SVG أو PNG أو Lottie أو Fonts، حافظ على طريقة استخدام متوافقة مع نوع الملف والمكتبات الموجودة.

**مثال مرجعي:** ملف `assets.dart` المرفق يوضح فكرة تجميع المسارات في Class واحدة. يمكن استخدام اسم `AppAssets` لتوضيح المسؤولية، مع الالتزام بتسمية المشروع إن كان لديه Naming Convention محدد.

---

## 10. Shared Widgets داخل Core

- أي Widget عامة ومتكررة ومناسبة لأكثر من Feature توضع في `lib/core/widgets/`.
- أمثلة محتملة: Primary Button، Custom TextField، Loading Indicator، Empty State، Error State، Confirm Dialog، App Loader، وغيرها حسب احتياج المشروع.
- قبل إنشاء Widget جديدة، ابحث أولاً عن Widget موجودة تؤدي نفس الوظيفة.
- اجعل Shared Widget قابلة لإعادة الاستخدام عن طريق Parameters واضحة، من غير ربطها ببيانات أو Business Logic خاصة بـ Feature بعينها.
- الـ Widget المستخدمة داخل Feature واحدة فقط تظل في `features/<feature_name>/presentation/widgets/`.
- لا تنقل Widget إلى Core إلا إذا كانت عامة فعلاً أو يوجد استخدام مشترك واضح لها.
- عند تكرار نفس UI pattern في أكثر من Feature، قيّم إمكانية تحويله إلى Shared Widget مع الحفاظ على مرونة التصميم.

---

## 11. Mock Data Policy — Mandatory Yes/No Gate

قبل تنفيذ كل شاشة تحتاج إلى بيانات، اسأل المستخدم بشكل صريح ومباشر: **هل تريد Mock Data لهذه الشاشة؟ (Yes / No)**. لا تبدأ إنشاء مصدر بيانات أو بيانات تجريبية قبل الحصول على الإجابة. سجّل قرار المستخدم لكل شاشة على حدة، ولا تعمم موافقته على شاشة أخرى.

### A. إذا كانت إجابة المستخدم No — UI-only Mode (قاعدة حازمة)

عند رفض Mock Data، اعتبر نطاق التنفيذ UI فقط. داخل الـ Feature المعنية:

- أنشئ `presentation/` فقط، وبداخلها مجلدا `views/` و`widgets/` فقط.
- **ممنوع إنشاء أي Layer أخرى**: لا `data/` ولا `domain/`.
- داخل `presentation/` في هذا الوضع، أنشئ `views/` و`widgets/` فقط؛ لا تنشئ `manager/` أو أي مجلد فرعي آخر من تلقاء نفسك.
- لا تنشئ Models أو Entities أو Repository أو Use Cases أو Data Sources أو Mock/Fake/Dummy Services.
- لا تنشئ Mock Lists أو Fake Responses أو بيانات تجريبية مخفية داخل `build()` أو Builder Methods أو Widgets.
- لا تضع بيانات افتراضية مختلقة لمجرد ملء الشاشة. استخدم Empty/Loading/Placeholder UI فقط عندما يكون ذلك جزءاً من التصميم أو طلب المستخدم، واجعل النصوص من Localization.
- لا تحاول الالتفاف على القرار بوضع Mock Data داخل `presentation/` بدلاً من `data/`؛ رفض Mock يعني عدم إنشاء بيانات تجريبية في أي مكان.
- نفّذ شكل الشاشة ومكوناتها باستخدام التصميم والـ Assets والـ Styles والـ Localization المتاحة. استخدم البيانات التي يزوّدك بها المستخدم أو العقد/المصدر الحقيقي المقدم فقط، من دون اختلاق بيانات.
- إذا كانت المهمة تتطلب API حقيقياً أو Data/Domain Layers رغم اختيار No، **توقف واسأل المستخدم عن نطاق التنفيذ** قبل إنشاء هذه الطبقات؛ لا تفترض أن رفض Mock يسمح لك ببناء Backend Integration، ولا تنشئه من تلقاء نفسك.

الهيكل المسموح عند اختيار No:

```text
features/feature_name/
└── presentation/
    ├── views/
    │   └── feature_view.dart
    └── widgets/
        └── feature_section_widget.dart
```

أنشئ ملفات الـ Widgets عند الحاجة الفعلية فقط؛ لا تنشئ ملفاً شكلياً أو مجلداً فارغاً لمجرد مطابقة المثال.

### B. إذا كانت إجابة المستخدم Yes — Mock Data Mode

عند الموافقة على Mock Data، طبّق Architecture المشروع حسب متطلبات Feature، مع إبقاء التنفيذ بسيطاً ومباشراً:

- ضع Mock Data في `data/data_sources/local/`، ولا تضعها داخل `views/` أو `widgets/`.
- يجب أن تحتوي أسماء ملفات وكلاسات Mock صراحةً على كلمة `mock`، مثل `mock_products_local_data_source.dart` و`MockProductsLocalDataSource`.
- استخدم طبقات `data` و`domain` و`presentation` حسب Clean Architecture المعتمدة، ومرّر البيانات من Local Data Source إلى Repository ثم Use Case ثم Presentation عندما تكون هذه الطبقات مطلوبة في التنفيذ.
- حافظ على بساطة الكود وحجم الملفات وطريقة التنظيم المشابهة للـ Feature المرجعية المحددة في القسم 13. لا تنشئ Generators أو Helpers أو Abstractions أو Fake API Server أو Packages إضافية بلا حاجة فعلية.
- لا تضف Artificial Delay أو Random Data أو عمليات CRUD وهمية إلا إذا طلب المستخدم ذلك صراحةً أو وافق على محاكاة سلوك محدد.
- لا تخلط Mock Data مع Remote Data Source الحقيقي، ولا تبدّل بينهما بصمت. وضّح دائماً أي مصدر بيانات مستخدم.
- لا تنشئ مجلد `remote/` أو ملفات Remote وهمية إذا لم تكن هناك API حقيقية أو حاجة فعلية لها. عند وجود مصدر Remote حقيقي، نظّمه داخل `data/data_sources/remote/` منفصلاً عن Local.
- بيانات Mock مثل أسماء المنتجات وأوصافها يمكن أن تكون داخل ملفات Mock المسمّاة بوضوح؛ أما نصوص الواجهة الثابتة فتظل في Localization.

### C. Local & Remote Data Sources

عندما تحتاج Feature إلى مصادر بيانات ضمن طبقة `data/`، يكون تنظيم المصادر تحت `data/data_sources/` كما يلي:

```text
 data/data_sources/
 ├── local/
 │   └── mock_feature_local_data_source.dart  # عند اعتماد Mock Data فقط
 └── remote/
     └── feature_remote_data_source.dart      # عند وجود API أو مصدر خارجي حقيقي
```

- `local/` مخصص للبيانات والتخزين المحلي، ويمكن أن يحتوي Mock Data عند موافقة المستخدم.
- `remote/` مخصص للـ API أو Firebase أو أي مصدر خارجي حقيقي.
- لا تنشئ ملفات أو مجلدات فارغة أو غير مستخدمة. وجود التقسيم في الـ Standard لا يعني إنشاء Source غير مطلوب في كل Feature.
- لا تستخدم Local Mock Data كبديل صامت عن Remote Data Source، ولا العكس.

**القرار لكل شاشة مستقل وإلزامي:** إذا قال المستخدم No، لا تنشئ أي Mock Data أو Data/Domain/Manager Layers لهذه الشاشة؛ التزم بهيكل `presentation/views` و`presentation/widgets` فقط. لا يجوز تغيير القرار أو إعادة Mock Data لاحقاً إلا بطلب صريح جديد من المستخدم.
---

## 12. Routing — GoRouter Only

استخدم `go_router` كحل الملاحة المعتمد في المشروع. لا تستخدم `MaterialPageRoute` أو `Navigator.pushNamed` أو Route Generator قائم على `switch (settings.name)` لإنشاء نظام ملاحة بديل.

### التنظيم المقترح

```text
lib/core/routing/
├── app_router.dart
└── routes.dart
```

### القواعد
- أنشئ إعداد `GoRouter` مركزياً في `core/routing/app_router.dart`.
- اجمع أسماء ومسارات الصفحات في `core/routing/routes.dart`، ولا تكرر Route Paths كنصوص مباشرة داخل Views أو Widgets.
- عرّف الصفحات باستخدام `GoRoute`، واستخدم `ShellRoute` فقط عند وجود Shell مشتركة فعلية مثل Bottom Navigation أو Layout ثابت.
- اربط التطبيق باستخدام `MaterialApp.router` و`routerConfig`، وليس `MaterialApp` مع `onGenerateRoute`.
- استخدم `context.go()` و`context.push()` و`context.pop()` حسب سلوك التنقل المطلوب. لا تخلط GoRouter مع Navigator التقليدي إلا لسبب Flutter محدد ومبرر.
- استخدم `pathParameters` و`queryParameters` و`state.extra` لتمرير البيانات حسب طبيعتها. تحقّق من النوع والقيمة عند استقبال `extra`، ولا تعتمد على `Map<String, dynamic>` غير موثقة عندما يمكن تمرير Model typed.
- لا تضع بيانات افتراضية خاصة بمنتج أو مستخدم داخل إعدادات الـ Router كحل لإخفاء غياب البيانات. عالج الحالات الناقصة بوضوح في الشاشة أو الـ Route وفق متطلبات المنتج.
- اجعل Redirects وAuth Guards مركزية عند الحاجة، ولا تكرر شروط تسجيل الدخول في كل شاشة.
- لا تنشئ أكثر من GoRouter instance للتطبيق دون ضرورة معمارية واضحة.
- أضف `go_router` إلى `pubspec.yaml` كاعتماد أساسي للملاحة إذا لم يكن موجوداً، وافحص الإصدار المتوافق مع Flutter/Dart قبل إضافته أو تحديثه؛ لا تخمّن رقم Version.

### تنبيه بخصوص ملفات Routing المرفقة

ملفا `app_router.dart` و`routes.dart` المرفوعان كمثال يستخدمان `MaterialPageRoute` و`RouteSettings` مع `switch`؛ لذلك فهما **ليسَا مثالاً على GoRouter**. اتبع اختيار GoRouter المحدد في هذا المرجع، واستفد من فكرة مركزية ملف Router وملف Route Constants فقط، ولا تنسخ آلية `MaterialPageRoute` منهما.

---

## 13. GitHub Feature Style Reference

مرجع أسلوب الكود والتنظيم هو Feature واحدة محددة من مشروع Malaeb، وليس مطلوباً فحص المستودع بالكامل.

**Repository locator:** [Malaeb](https://github.com/AhmedBaheg/malaeb)
**Local feature path:** `C:\Users\Ahmed Baheg\StudioProjects\MALAEB\lib`

### طريقة استخدام المرجع
- افحص الـ Feature المحددة فقط، ولا تتصفح أو تحلل بقية المشروع لمجرد البحث عن أسلوب الكود.
- إذا أرسل المستخدم رابط GitHub لFeature بعينها، استخدم الرابط المحدد باعتباره المرجع الأساسي، وتحقق من الملفات الموجودة داخله قبل كتابة الكود.
- إذا كان الـ AI Agent يعمل محلياً على جهاز المستخدم وكان المسار المحلي أعلاه متاحاً، افحص ملفات `auth` الموجودة فيه مباشرة. لا تفترض أن هذا المسار المحلي متاح في بيئة عمل سحابية أو بيئة أخرى.
- استخدم الـ Feature المرجعية لفهم أسلوب كتابة الكود، Naming Conventions، حجم الملفات، تقسيم Widgets، وطريقة تنظيم Data Sources وModels وRepositories وMock Data.
- عند إنشاء Mock Data، التزم ببساطة وتنظيم الـ Mock Data الفعلي في الـ Feature المرجعية: نفس الفكرة العامة وحجم الكود المتناسب، مع تجنب التعقيد والـ Helpers والـ Abstractions غير اللازمة.
- لا تنسخ Feature المرجعية بالكامل. اقتبس نمط التنظيم وطريقة الكتابة فقط، وطبّقها على متطلبات الـ Feature الجديدة.
- استخدم المرجع للأسلوب والتنظيم فقط؛ لا تنسخ ألوانه أو نصوصه أو Assets أو بياناته أو Business Logic الخاصة به إلى مشروع آخر إلا بطلب صريح. هوية وتصميم المشروع الجديد تظل مستمدة من مراجع المشروع الجديد نفسه.
- عند تعارض مثال من الـ Feature المرجعية مع قاعدة إلزامية في هذا الملف، تكون قواعد هذا الملف هي المرجع، مع توضيح التعارض قبل اتخاذ قرار مؤثر.
- إذا لم يصل رابط الـ Feature ولم يكن المسار المحلي متاحاً للـ Agent، اطلب الرابط أو الملفات المطلوبة. لا تدّعِ أنك فحصت المرجع ولا تخمّن شكل Mock Data أو التنظيم الخاص به.

**مهم:** لا يلزم فحص المشروع بالكامل؛ المطلوب هو Feature واحدة معروفة ومحددة. إذا لم يحدد المستخدم Feature أخرى، يكون `lib/features/auth/` هو مسار المرجع المحلي المقصود.

---

## 14. UI, Text, Style & Hardcoding Policy

هذه من أهم قواعد الملف ويجب الالتزام بها في كل شاشة وكل Widget:

| العنصر | المصدر الإلزامي |
|---|---|
| النصوص الثابتة الظاهرة للمستخدم | ARB / Localization |
| الألوان | `AppColors` أو Theme Tokens |
| TextStyles والخطوط | `AppTextStyles` / Theme Typography |
| Asset Paths | `AppAssets` |
| Spacing / Radius / UI dimensions المتكررة | Design Tokens مركزية |
| Routes وأسماؤها إن كانت معرفة مركزياً | App Router / Route Constants |
| إعدادات Responsive | ScreenUtil configuration وLayout constraints |
| Shared UI components | `core/widgets/` |

**ممنوعات مباشرة:**
- `Text('Welcome')` أو أي نص ثابت للمستخدم مكتوب مباشرة داخل UI.
- `TextStyle(fontSize: ..., color: ...)` داخل Widget إذا كان يمكن استخدام Style مركزي.
- `Colors.blue` أو `Color(0xFF...)` داخل View أو Widget.
- `Image.asset('assets/...')` بمسار مكتوب مباشرة داخل UI.
- تكرار Padding أو Radius أو ألوان أو Styles موجودة بالفعل في Design Tokens.

**استثناءات محدودة:**
- النصوص الديناميكية القادمة من API أو المستخدم لا تُترجم تلقائياً؛ اعرضها وفق متطلبات المنتج.
- القيم الرياضية أو المؤقتة الناتجة عن حسابات Runtime ليست Hardcoded UI values.
- القيم الخاصة جداً بحالة واحدة يمكن أن تكون محلية فقط إذا لم تكن Design Token أو Style قابلة لإعادة الاستخدام، وكان ذلك ضرورياً ومبرراً.
- أي استثناء من قواعد المركزية يجب أن يكون محدوداً ومبرراً، ولا يتحول إلى نمط متكرر.

---

## 15. Naming & Code Quality

- استخدم `snake_case` لأسماء ملفات Dart، و`PascalCase` لأسماء Classes، و`camelCase` للمتغيرات والـ Methods.
- اجعل أسماء الملفات والـ Classes معبرة عن مسؤوليتها.
- تجنب أسماء عامة وغير واضحة مثل `data.dart` أو `widget1.dart` أو `temp.dart`.
- افصل الملفات حسب المسؤولية، وليس حسب عدد الأسطر فقط.
- استخدم `const` عندما يكون مناسباً.
- تجنب التكرار، والـ Deep Nesting، والـ Build Methods الضخمة.
- عالج Loading وSuccess وEmpty وError states حسب احتياج كل Feature.
- لا تضف Package جديدة إذا كانت المكتبات الموجودة تؤدي الغرض. عند الحاجة إلى Package جديدة، وضّح السبب وتأكد من توافقها مع المشروع قبل إضافتها.
- لا تضع Secrets أو API Keys أو بيانات حساسة داخل الكود أو ملفات يتم رفعها إلى Git.

---

## 16. Required Workflow Before Any Implementation

قبل تنفيذ أي Task داخل المشروع الجديد، اتبع الخطوات بالترتيب:

1. اقرأ هذا الملف بالكامل.
2. افحص بنية المشروع و`pubspec.yaml` والـ Dependencies الموجودة.
3. افحص Feature المرجعية المحددة فقط في القسم 13 (الرابط أو مسار `lib/features/auth/` المحلي)، خصوصاً طريقة تنظيم Mock Data؛ لا تفحص المستودع بالكامل. إذا تعذر الوصول إلى الـ Feature، أخبر المستخدم ولا تدّعِ مطابقة أسلوب لم تتم مراجعته.
4. افحص Figma أو الصور أو ملفات التصميم والـ Assets أو أي Reference أرفقه المستخدم.
5. حدد نظام State Management المطلوب والمعتمد؛ اسأل إذا لم يكن محدداً.
6. قبل تنفيذ كل شاشة تحتاج بيانات، اسأل المستخدم هل يريد Mock Data لهذه الشاشة أم لا، وسجّل الإجابة. عند No، التزم حصراً بـ `presentation/views` و`presentation/widgets`، ولا تنشئ `data` أو `domain` أو `manager` أو Mock Data. عند Yes، اتبع القسم 11.
7. حدد إعدادات Localization واللغات المطلوبة.
8. حدد Design Tokens: Colors، Typography، Spacing، Radius، Icons، Assets وDesign Size داخل المراجع المركزية المناسبة.
9. استخدم GoRouter للملاحة، وتأكد من وجود ملفات Router وRoute Constants المركزية.
10. تأكد من وجود الملفات المركزية قبل إنشاء أي Style أو Color أو Asset أو Shared Widget جديد.
11. اكتب خطة قصيرة للملفات التي ستنشئها أو تعدلها، ثم نفّذ نطاق المهمة فقط.
12. راجع الالتزام بالـ Architecture، وتأكد أن كل ملف View يحتوي على Root Screen Widget Class واحدة فقط. اسمح بـ Private Builder Methods داخل الشاشة مثل `_buildBottomSection()`، وافصل Widget Classes المستقلة في ملفات منفصلة عند الحاجة، مع تجنب التفتيت الزائد وHardcoding والتكرار. تحقق أيضاً من الالتزام الصارم بقرار Mock Data لكل شاشة.
13. شغّل `dart format .` و`flutter analyze` والاختبارات المناسبة، وأصلح المشاكل المرتبطة بالتعديلات.
14. عند التسليم، اذكر الملفات التي أُنشئت أو عُدلت، وما تم اختباره، وهل استُخدمت Mock Data أم لا، وأي افتراض أو عنصر ناقص بوضوح.

---

## 17. Final Review Checklist

قبل اعتبار أي Task مكتملة، تأكد من الآتي:

- [ ] تم الالتزام بتقسيم `core` و`features` وClean Architecture، مع تطبيق استثناء UI-only عند اختيار No في سؤال Mock Data.
- [ ] عند اختيار Yes أو طلب Data Integration، تحتوي الـ Feature على طبقات `data` و`domain` و`presentation` بالمسؤوليات المحددة. وعند اختيار No لمهمة UI فقط، تحتوي على `presentation/views` و`presentation/widgets` فقط.
- [ ] كل ملف View يحتوي على Root Screen Widget Class واحدة فقط؛ ويُسمح بوجود Private Builder Methods داخله مثل `_buildBottomSection()`.
- [ ] أي Widget Class مستقلة تم استخراجها عند الحاجة موجودة في ملف Dart مستقل داخل `presentation/widgets/`، ولا توجد Widget Classes إضافية معرفة داخل ملف الـ View.
- [ ] لم يتم تفتيت الواجهة إلى Widgets صغيرة بلا داعٍ، وملفات الـ Widgets في حدود 100 سطر قدر الإمكان إلا لضرورة موضحة.
- [ ] لا يوجد State Management جديد أو مختلط أُضيف دون اعتماد.
- [ ] كل النصوص الثابتة في Localization.
- [ ] لا توجد ألوان مباشرة أو Hex values داخل Views وWidgets.
- [ ] كل TextStyles تأتي من المرجع المركزي أو Theme.
- [ ] كل Asset Paths تأتي من Asset Registry.
- [ ] Shared Widgets العامة موجودة في `core/widgets/` ولا يوجد تكرار غير ضروري.
- [ ] تم سؤال المستخدم عن Mock Data لكل شاشة تحتاج بيانات، وتم الالتزام بإجابته بشكل مستقل لكل شاشة.
- [ ] إذا كانت الإجابة No، فالـ Feature تحتوي فقط على `presentation/views/` و`presentation/widgets/`، ولا توجد `data/` أو `domain/` أو `manager/` أو أي Mock/Fake/Dummy Data.
- [ ] إذا كانت الإجابة Yes، فأسماء ملفات/Classes الـ Mock تتضمن `mock`، والبيانات موجودة في `data/data_sources/local/` مع تنظيم بسيط.
- [ ] Data Sources مقسمة إلى `local/` و`remote/` داخل `data/data_sources/`.
- [ ] الألوان والـ TextStyles والـ Theme موجودة تحت `core/theme/`.
- [ ] التنقل يستخدم GoRouter مركزياً، ولا توجد آلية MaterialPageRoute موازية.
- [ ] الواجهة Responsive ولا يوجد Overflow على مقاسات الموبايل المستهدفة.
- [ ] RTL وLTR يعملان حسب اللغة.
- [ ] لا توجد API calls أو Business Logic ثقيلة داخل Views وWidgets.
- [ ] تم تشغيل Format وAnalyze والاختبارات المناسبة.
- [ ] لم يتم تغيير أي جزء خارج نطاق المهمة دون طلب.

---

## 18. Project Decisions

املأ هذا القسم عند بدء كل مشروع جديد، ولا تخمّن القيم غير المحددة:

| Decision | Project Value |
|---|---|
| State Management | يحدده المستخدم لكل مشروع |
| Localization | Flutter gen-l10n + ARB (ما لم يُطلب غير ذلك) |
| Supported Languages | Arabic + English (ما لم يُحدد غير ذلك) |
| Responsive Library | flutter_screenutil |
| Screen Design Size | يُستخرج من Figma أو يُعتمد من المستخدم |
| Design / Figma Reference | رابط أو مسار المرجع |
| Font Families | تُستخرج من Design System أو يعتمدها المستخدم |
| Theme Modes | حسب متطلبات المشروع والتصميم |
| Routing Solution | GoRouter (إلزامي في هذا المرجع) |
| Mock Data per Screen | يسأل المستخدم لكل شاشة؛ No = presentation/views + presentation/widgets فقط، Yes = Mock Data باسم يتضمن mock وطبقات حسب الحاجة |
| GitHub Feature Code Style Reference | Feature واحدة فقط؛ الرابط المحدد من المستخدم أو `lib/features/auth/` |
| Local Feature Reference Path | `D:\AhmedBaheg\StudioProjects\shop_lite_premium\lib\features\auth` |
| Data Sources | Local + Remote داخل كل Feature حسب الحاجة |
| Theme Files Location | `lib/core/theme/` للألوان والـ TextStyles والـ Theme |

**تعليمات نهائية للـ AI Agent:** هذا الملف هو المرجع الأساسي لقواعد بناء المشروع. لا تستبدل قراراته باجتهادات شخصية، ولا تنشئ نصوصاً أو ألواناً أو Styles أو Assets أو Widgets مكررة من عندك. قبل تنفيذ كل شاشة تحتاج بيانات، اسأل عن Mock Data والتزم بالإجابة حرفياً: `No` تعني UI-only Feature تحتوي على `presentation/views` و`presentation/widgets` فقط، من دون `data` أو `domain` أو `manager` أو أي Mock/Fake/Dummy Data؛ و`Yes` تسمح بإنشاء Mock Data وفق القسم 11 مع وجود كلمة `mock` في التسمية. في ملفات Views استخدم Root Screen Widget Class واحدة، ويُسمح بداخلها Private Builder Methods مثل `_buildBottomSection()`؛ أما Widget Classes المستقلة فتكون في ملفات منفصلة عند الحاجة فقط. لا تُعِد أبداً عنصراً حذفه المستخدم أو رفضه إلا إذا طلب إعادته صراحةً. التزم بـ GoRouter، وافحص Feature المرجعية المحددة فقط قبل تقليد أسلوب الكود أو Mock Data؛ لا تفحص المستودع بالكامل. إذا تعذر الوصول إلى مرجع مطلوب، صرّح بذلك بدلاً من التخمين. نفّذ المطلوب بما يحافظ على بساطة المشروع وقابليته للصيانة.
