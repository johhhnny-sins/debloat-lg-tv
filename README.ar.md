# أداة Debloat LG TV: تحرير ذاكرة تلفاز webOS البطيء مع إمكانية التراجع

![يد تمسك جهاز تحكم بجانب عنوان Debloat LG TV](images/banner.png)

[English](README.md) · [中文](README.zh-CN.md) · [हिन्दी](README.hi.md) · [Español](README.es.md) · **العربية** · [Français](README.fr.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Română](README.ro.md)

تحرّر أداة Debloat LG TV ذاكرة تلفاز LG webOS **المكسور الحماية (root)** من حاسوب يعمل بنظام Windows. فهي تغلق التطبيقات المتروكة في الخلفية، وتمنع LG من تشغيل تطبيقات لم تفتحها، ويمكنها إزالة ما لا تستخدمه منها. تبقى قيم LG الأصلية محفوظة على التلفاز، لذلك يستطيع **Undo.bat** استعادتها.

**الجهاز المستخدم:** LG 50QNED80 (webOS 25، الإصدار 10.3.2)، بذاكرة 1.2 غيغابايت

<p align="center">
<a href="../../archive/refs/heads/main.zip"><img src="https://img.shields.io/badge/Download_for_Windows_%28ZIP%29-1F5FBF?style=for-the-badge&logo=windows&logoColor=white" alt="Download for Windows (ZIP)" height="46"></a>
&nbsp;
<a href="https://buy.stripe.com/5kQ8wQ01hbys7MVbGQ5wI01"><img src="https://img.shields.io/badge/Leave_a_tip-635BFF?style=for-the-badge&logo=stripe&logoColor=white" alt="اترك إكرامية" height="46"></a>
</p>

**لماذا هذه الأداة**

- **تعمل وحدها**: تغلق يوميًا أي تطبيق يبقى في الخلفية
- **المحاكاة أولًا**: يعرض **Simulate.bat** ما سيتغير دون أن يغيّر شيئًا
- **لا شيء يُثبَّت على Windows**: تستخدم PowerShell وSSH الموجودين مسبقًا

> [!NOTE]
> **إصدار مبكر (0.1) جُرّب على تلفاز واحد فقط.** شغّل المحاكاة أولًا وراجع قوائم التطبيقات.

![عرض توضيحي: Debloat LG TV](images/demo.gif)

## ما الذي جرى اختباره

| البيئة | النتيجة |
|---|---|
| تلفاز LG 50QNED80، webOS 10.3.2، البرنامج الثابت 33.31.75، مع CleanYourTV | المحاكاة، وإغلاق التطبيقات، و`-Keep`، وإيقاف التحميل المسبق، وإزالة تطبيق تجريبي، والعمل بعد إعادة التشغيل، والتراجع. بعد إغلاق YouTube ارتفعت الذاكرة المتاحة من 229 إلى 249 ميغابايت في ذلك الاختبار الوحيد. |
| تسجيل الدخول بكلمة مرور بدلًا من مفتاح SSH | لم يُختبر |
| تلفاز افتراضي | اختبارات آلية للإغلاق والاستثناء والتحميل المسبق والتراجع |
| طرازات LG وإصدارات webOS الأخرى | لم تُختبر. تتوقف الأداة إذا لم يستجب التلفاز كما هو متوقع. |
| أجهزة LG من دون root | لا تعمل |

## ماذا تفعل الأداة

| الخطوة | التغيير |
|---|---|
| إغلاق تطبيقات الخلفية | يُغلق التطبيق المتروك في الخلفية بعد 5 إلى 10 دقائق. يبقى مفتوحًا التطبيق الظاهر على الشاشة وتطبيقات LG وHomebrew Channel وCleanYourTV. لا يُغلق أي شيء أثناء عمل شاشة التوقف. |
| إيقاف التحميل المسبق | تشغّل LG بعض التطبيقات تلقائيًا كي تُفتح أسرع، مثل Netflix أو Prime Video. أنت تختار ما تريد إيقافه. قد يستغرق فتحه بعد ذلك بضع ثوانٍ إضافية. |
| إزالة التطبيقات | ما تختاره أنت فقط، وبشرط أن يسمح التلفاز بإزالته. |

لا تحجب الأداة الإعلانات ولا التتبع. لهذا الغرض استخدم [CleanYourTV](https://github.com/lasharor/cleanyourtv-WebOS)، فالأداتان تعملان معًا.

## المتطلبات والاعتماديات

| العنصر | هل هو ضروري؟ | كيف تحصل عليه |
|---|---|---|
| تلفاز LG webOS **بصلاحيات root** | نعم | ابحث عن طرازك في [CanI.RootMy.TV](https://cani.rootmy.tv/)، ثم اتبع [دليل webosbrew](https://www.webosbrew.org/rooting/). للحصول على root مخاطره الخاصة. |
| تطبيق [Homebrew Channel](https://github.com/webosbrew/webos-homebrew-channel) | نعم | يُثبَّت عادةً عند الحصول على root. وهو الذي يشغّل السكربت كلما بدأ التلفاز. |
| تفعيل SSH Server | نعم | على التلفاز: Homebrew Channel → Settings → **SSH Server**، ثم أعد تشغيل التلفاز |
| نظام Windows 10 أو 11 | نعم | |
| برنامجا Windows PowerShell 5.1 وOpenSSH Client | نعم | مضمّنان في Windows. إذا لم تجد `ssh`: الإعدادات → النظام → الميزات الاختيارية. |
| التلفاز والحاسوب على الشبكة نفسها | نعم | |
| اتصال بالإنترنت | للتنزيل فقط | |

لا تحتاج إلى Python أو Node.js أو أدوات مطوري LG أو ذاكرة USB.

## البدء السريع

![أربع خطوات: تفعيل SSH، المحاكاة، البدء، التراجع](images/steps.png)

1. شغّل التلفاز وابحث عن عنوان IP في إعدادات الشبكة.
2. استخرج ملف ZIP كاملًا، ولا تشغّل شيئًا من داخل الملف المضغوط.
3. افتح **Simulate.bat** واكتب عنوان IP. يعرض ما يمكن تغييره من دون أن يغيّر شيئًا.
4. افتح **Start.bat** وأجب بـ `y` (نعم) أو `n` (لا).
5. إذا كنت تستمع إلى الموسيقى في الخلفية، فاكتب معرّف ذلك التطبيق (ID) حين تسألك الأداة عن التطبيقات التي يجب أن تبقى مفتوحة. تظهر المعرّفات بين قوسين في المحاكاة.

إذا طلب SSH كلمة مرور ولم تغيّرها من قبل، فهي `alpine`. بعد ذلك أعدّ [مفتاح SSH](#faq)، لأن أي شخص على شبكتك يستطيع التحكم في التلفاز ما دامت كلمة المرور الافتراضية مستخدمة.

مثال مختصر لما يعرضه `Simulate.bat`:

![يعرض Simulate.bat التطبيقات المفتوحة والمحمّلة مسبقًا والقابلة للإزالة](images/simulation.png)

## التراجع

افتح **Undo.bat** واكتب عنوان IP. يُحذف السكربت من التلفاز ويعود التحميل المسبق إلى قيم LG. يمكنك فعل ذلك من أي حاسوب، لأن القيم الأصلية محفوظة على التلفاز.

**التطبيقات التي أُزيلت لا تعود.** أعد تثبيتها من LG Content Store وسجّل الدخول من جديد.

إذا لم يكن الحاسوب متاحًا، فشغّل هذا الأمر على التلفاز بصلاحيات root:

```sh
sh /var/lib/webosbrew/init.d/60-debloat-lg-tv undo
```

## سطر الأوامر

```powershell
powershell -ExecutionPolicy Bypass -File .\debloat-tv.ps1 -Tv 192.168.1.50 -Simulate
powershell -ExecutionPolicy Bypass -File .\debloat-tv.ps1 -Tv 192.168.1.50 -CloseBackground -Preload netflix,amazon
powershell -ExecutionPolicy Bypass -File .\debloat-tv.ps1 -Tv 192.168.1.50 -Status
powershell -ExecutionPolicy Bypass -File .\debloat-tv.ps1 -Tv 192.168.1.50 -Undo
```

- الخيار `-CloseBackground`: يغلق التطبيقات المتروكة في الخلفية
- الخيار `-Keep`: معرّفات التطبيقات التي يجب أن تبقى مفتوحة، مفصولة بفواصل
- الخيار `-Preload`: معرّفات التطبيقات التي لا يجوز أن تشغّلها LG تلقائيًا
- الخيار `-Remove`: معرّفات التطبيقات المراد إزالتها
- الخيار `-Status`: يبيّن هل يعمل السكربت وما الذي أغلقه منذ تشغيل التلفاز
- الخيار `-Key`: مسار مفتاح SSH إذا لم يكن في موضعه الافتراضي

عند استخدام أي من الخيارات الأربعة الأولى لا يطرح السكربت أسئلة، ويغيّر ما كتبته فقط. وعند تشغيله مرة أخرى تُضاف الاختيارات الجديدة إلى السابقة.

## الاستخدام مع Claude Code أو Codex أو أي أداة ذكاء اصطناعي في الطرفية

يشرح ملف [`AGENTS.md`](AGENTS.md) للوكيل كيف يعمل على التلفاز بأمان. يقرؤه Codex تلقائيًا، ويحمّله Claude Code عبر `CLAUDE.md`. في أي أداة أخرى، اطلب منها قراءة `AGENTS.md` أولًا.

```
git clone https://github.com/johhhnny-sins/debloat-lg-tv
cd debloat-lg-tv
```

شغّل أداتك في ذلك المجلد ثم الصق:

> اقرأ AGENTS.md. تلفازي من LG عليه root وعنوانه 192.168.1.50. شغّل المحاكاة، واشرح لي وظيفة كل تطبيق، واسألني قبل أن تغيّر أي شيء.

## مقارنة بأدوات أخرى

| الأداة | الحجم | المهمة الأساسية |
|---|---|---|
| **Debloat LG TV** | **0.6 MB** | إغلاق تطبيقات الخلفية لتحرير الذاكرة |
| [own-your-glass 0.8.14](https://github.com/JulioFerrero/own-your-glass) | 1.1 MB | إعدادات الخصوصية |
| [lg-debloat 0.3](https://github.com/ChrisTitusTech/lg-debloat) | 6.8 MB | إخفاء الإعلانات والعروض |
| [CleanYourTV 1.6.41](https://github.com/lasharor/cleanyourtv-WebOS) | 7.4 MB | شاشة رئيسية جديدة بلا إعلانات |

جرى التحقق في 30 ديسمبر 2026. في أحد الاختبارات ارتفعت الذاكرة المتاحة من 229 إلى 249 MB. تقدم الأدوات الأخرى أكثر في مجال الإعلانات والخصوصية.

## بدائل

| الأداة | الأفضل إذا أردت |
|---|---|
| أداة [CleanYourTV](https://github.com/lasharor/cleanyourtv-WebOS) | شاشة رئيسية جديدة، وإيقاف الإعلانات والقياس عن بُعد، وذاكرة مضغوطة. ويمكنها أيضًا إيقاف التحميل المسبق. |
| أداة [lg-debloat](https://github.com/ChrisTitusTech/lg-debloat) | إخفاء مربعات الإعلانات، وإيقاف العروض الترويجية والتعرّف على المحتوى، ودعم Linux |
| أداة [own-your-glass](https://github.com/JulioFerrero/own-your-glass) | الخصوصية أولًا: الميكروفونات والتتبع والموافقات |

صُممت هذه الأداة لأجهزة التلفاز قليلة الذاكرة: فهي تغلق باستمرار التطبيقات التي تتركها مفتوحة.

## FAQ

**هل تعمل من دون root؟** لا. لا تسمح LG للتطبيقات العادية بإغلاق تطبيقات أخرى أو بتغيير التحميل المسبق.

**هل أفقد الموضع الذي وصلت إليه في Netflix أو YouTube؟** إذا عدت إلى التطبيق بعد إغلاقه، فسيبدأ من شاشته الأولى. ويبقى حسابك مسجّل الدخول.

**هل يمكن أن تُتلف التلفاز؟** لا تغيّر الأداة البرنامج الثابت ولا أقسام النظام. تضيف سكربتًا واحدًا يُحذف عند التراجع. إذا تصرّف التلفاز على نحو غريب، فشغّل **Undo.bat** ثم أعد تشغيله.

**هل تظهر رسالة "Cannot connect"؟** تأكد من أن التلفاز يعمل، وأن عنوان IP صحيح، وأن SSH Server مفعّل في Homebrew Channel. لا يبدأ SSH إلا بعد إعادة تشغيل التلفاز.

**كيف أستخدم مفتاح SSH بدلًا من كلمة المرور؟** شغّل `ssh-keygen` في PowerShell، ثم أضف محتوى ملف `.pub` سطرًا جديدًا في `/home/root/.ssh/authorized_keys` على التلفاز. عند وجود هذا الملف يعطّل Homebrew Channel كلمة المرور الافتراضية.

**ما زال أحد التطبيقات يبدأ تلقائيًا.** تعيد LG ضبط التحميل المسبق عند تشغيل التلفاز. يوقفه السكربت من جديد خلال نحو 3 دقائق، ثم يتحقق كل 5 دقائق. إذا كان CleanYourTV يدير هذا التطبيق، فغيّر إعداده هناك.

**هل تبقى بعد تحديث البرنامج الثابت؟** قد يزيل التحديث صلاحيات root ومعها السكربت. يوفّر Homebrew Channel خيارًا يمنع التحديثات. على تلفاز الاختبار لدينا بنظام webOS 25 لم يشمل هذا الخيار `nsu.lge.com` و`snu-dev.lge.com`، وفي ديسمبر 2026 ظل التلفاز يعرض webOS 26 دون تثبيته. أبقِ التحديثات التلقائية متوقفة ولا تقبل العرض. حظرنا أيضًا العنوانين في `/etc/hosts`. يعيد Homebrew Channel إنشاء هذا الملف عند كل تشغيل، لذا يجب إضافة الأسطر من جديد في كل مرة. لم نتأكد من أن هذا وحده يمنع التنزيل.

## المزيد من الأدوات المجانية

- [SD Archive](https://github.com/johhhnny-sins/sd-archive/blob/main/README.ar.md): نسخ بطاقات SD إلى قرصين والتحقق من كل ملف
- [Wedding Auto Exposure](https://github.com/johhhnny-sins/lightroom-wedding-auto-exposure/blob/main/README.ar.md): ضبط التعريض وتوازن اللون الأبيض دفعة واحدة في Lightroom Classic، بالتعلّم من تعديلاتك
- [RAW Cleanup](https://github.com/johhhnny-sins/raw-cleanup/blob/main/README.ar.md): العثور على صور RAW التي لم تصدّرها ونقلها إلى مجلد منفصل
- [Photo Archive Shrinker](https://github.com/johhhnny-sins/photo-archive-shrinker/blob/main/README.ar.md): تصغير صور JPG المسلَّمة إلى نحو الثلث، مع إمكانية التراجع
- [Android Photo Backup](https://github.com/johhhnny-sins/android-photo-backup/blob/main/README.ar.md): نسخ الصور من هاتف Android إلى الحاسوب عبر USB مع التحقق منها
- [Debloat Android](https://github.com/johhhnny-sins/debloat-android/blob/main/README.ar.md): تعطيل تطبيقات Android غير الضرورية عبر ADB، دون روت وقابل للتراجع
- [Live Radio Translator](https://github.com/johhhnny-sins/live-radio-translator/blob/main/README.ar.md): تحويل الإذاعات الأجنبية إلى نص على حاسوبك، مع خادم MCP لـ Claude
- [WordPress Git Backup](https://github.com/johhhnny-sins/wordpress-git-backup/blob/main/README.ar.md): حفظ سجل صفحات ومقالات WordPress في Git

## المساهمة

افتح [issue](../../issues) واذكر طراز التلفاز وإصدار webOS والبرنامج الثابت، وما نجح وما لم ينجح. يفيدنا أيضًا النص الذي يعرضه **Simulate.bat**. احذف التطبيقات التي لا تريد إظهارها، ولا تنشر كلمات مرور أو مفاتيح SSH.

لديك سؤال أو فكرة؟ اكتب في [Discussions](../../discussions).

## الترخيص

رخصة [PolyForm Noncommercial 1.0.0](LICENSE). الاستخدام غير التجاري مجاني. للاستخدام التجاري، اسأل أولًا عبر [issue](../../issues). هذا مشروع مستقل لا علاقة له بشركات LG أو Netflix أو Amazon أو Google ولا بمشروع webosbrew. تستخدمه على مسؤوليتك.

عرفنا طريقة عمل خدمة التحميل المسبق في LG من وثائق [CleanYourTV](https://github.com/lasharor/cleanyourtv-WebOS) (MIT)، ولم يُنسخ أي كود.

صورتا اللافتة ([الصورة الرئيسية](https://pixabay.com/photos/netflix-peliculas-youtube-digital-3733812/) و[يد بإبهام مرفوع](https://pixabay.com/photos/hand-finger-like-arm-thumbs-up-5983039/)) من Pixabay، وتبقيان خاضعتين لـ[رخصة محتوى Pixabay](https://pixabay.com/service/license-summary/).
