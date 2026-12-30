# Debloat LG TV: धीमे webOS टीवी की मेमोरी खाली करें, बदलाव वापस लिए जा सकते हैं

![Debloat LG TV शीर्षक के पास रिमोट पकड़े हुए एक हाथ](images/banner.png)

[English](README.md) · [中文](README.zh-CN.md) · **हिन्दी** · [Español](README.es.md) · [العربية](README.ar.md) · [Français](README.fr.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Română](README.ro.md)

Debloat LG TV, Windows PC से **रूट किए हुए** LG webOS टीवी की मेमोरी खाली करता है। यह बैकग्राउंड में खुले रह गए ऐप बंद करता है, LG को अपने-आप ऐसे ऐप चलाने से रोकता है जिन्हें आपने नहीं खोला, और जो ऐप आप कभी इस्तेमाल नहीं करते उन्हें हटा सकता है। LG की मूल सेटिंग टीवी पर ही सुरक्षित रहती हैं, इसलिए **Undo.bat** उन्हें वापस ला सकता है।

**इस टीवी पर इस्तेमाल किया गया:** LG 50QNED80 (webOS 25, वर्शन 10.3.2), 1.2 GB मेमोरी

<p align="center">
<a href="../../archive/refs/heads/main.zip"><img src="https://img.shields.io/badge/Download_for_Windows_%28ZIP%29-1F5FBF?style=for-the-badge&logo=windows&logoColor=white" alt="Download for Windows (ZIP)" height="46"></a>
&nbsp;
<a href="https://buy.stripe.com/5kQ8wQ01hbys7MVbGQ5wI01"><img src="https://img.shields.io/badge/Leave_a_tip-635BFF?style=for-the-badge&logo=stripe&logoColor=white" alt="टिप देकर सहयोग करें" height="46"></a>
</p>

**यही क्यों**

- **अपने-आप काम करता है**: बैकग्राउंड में छूटे ऐप रोज़ बंद करता है
- **पहले सिमुलेशन**: **Simulate.bat** दिखाता है कि क्या बदलेगा, पर कुछ बदलता नहीं
- **Windows पर कुछ इंस्टॉल नहीं**: पहले से मौजूद PowerShell और SSH इस्तेमाल करता है

> [!NOTE]
> **शुरुआती वर्शन (0.1), सिर्फ़ एक टीवी पर जाँचा गया।** पहले सिमुलेशन चलाएँ और ऐप की सूचियाँ देख लें।

![डेमो: Debloat LG TV](images/demo.gif)

## क्या-क्या जाँचा गया है

| सेटअप | स्थिति |
|---|---|
| LG 50QNED80, webOS 10.3.2, फ़र्मवेयर 33.31.75, CleanYourTV के साथ | सिमुलेशन, ऐप बंद करना, `-Keep`, प्रीलोड बंद करना, एक टेस्ट ऐप हटाना, रीस्टार्ट के बाद अपने-आप चलना और बदलाव वापस लेना। इस एक जाँच में YouTube बंद होने पर उपलब्ध मेमोरी 229 से बढ़कर 249 MB हुई। |
| SSH कुंजी की जगह पासवर्ड से लॉगिन | जाँचा नहीं गया |
| नकली (सिम्युलेटेड) टीवी | ऐप बंद करने, खुला रखने, प्रीलोड और बदलाव वापस लेने की स्वचालित जाँच |
| LG के दूसरे मॉडल और webOS वर्शन | जाँचे नहीं गए। टीवी से उम्मीद के मुताबिक जवाब न मिले, तो टूल रुक जाता है। |
| बिना रूट वाले LG टीवी | काम नहीं करता |

## यह क्या करता है

| चरण | बदलाव |
|---|---|
| बैकग्राउंड ऐप बंद करता है | बैकग्राउंड में छूटा ऐप 5 से 10 मिनट बाद बंद हो जाता है। स्क्रीन पर चल रहा ऐप, LG के अपने ऐप, Homebrew Channel और CleanYourTV खुले रहते हैं। स्क्रीनसेवर चलने पर कुछ भी बंद नहीं होता। |
| प्रीलोड बंद करता है | LG कुछ ऐप पहले से चला देता है ताकि वे जल्दी खुलें, जैसे Netflix या Prime Video। किसे रोकना है, यह आप चुनते हैं। रोके गए ऐप खुलने में कुछ सेकंड ज़्यादा ले सकते हैं। |
| ऐप हटाता है | सिर्फ़ आपके चुने हुए ऐप, और तभी जब टीवी उन्हें हटाने की अनुमति देता हो। |

यह विज्ञापन या ट्रैकिंग नहीं रोकता। उसके लिए [CleanYourTV](https://github.com/lasharor/cleanyourtv-WebOS) इस्तेमाल करें। दोनों साथ में काम करते हैं।

## क्या-क्या चाहिए

| क्या | ज़रूरी? | कैसे मिलेगा |
|---|---|---|
| **रूट किया हुआ** LG webOS टीवी | हाँ | [CanI.RootMy.TV](https://cani.rootmy.tv/) पर अपना मॉडल देखें, फिर [webosbrew की गाइड](https://www.webosbrew.org/rooting/) के अनुसार चलें। रूट करने के अपने जोखिम हैं। |
| [Homebrew Channel](https://github.com/webosbrew/webos-homebrew-channel) | हाँ | आम तौर पर रूट करते समय इंस्टॉल हो जाता है। टीवी चालू होने पर हर बार यही स्क्रिप्ट चलाता है। |
| SSH Server चालू हो | हाँ | टीवी पर: Homebrew Channel → Settings → **SSH Server**, फिर टीवी रीस्टार्ट करें |
| Windows 10 या 11 | हाँ | |
| Windows PowerShell 5.1 और OpenSSH Client | हाँ | Windows में पहले से मौजूद। `ssh` न मिले तो: सेटिंग्स → सिस्टम → वैकल्पिक सुविधाएँ। |
| टीवी और PC एक ही नेटवर्क पर हों | हाँ | |
| इंटरनेट कनेक्शन | सिर्फ़ डाउनलोड के लिए | |

Python, Node.js, LG के डेवलपर टूल या USB ड्राइव की ज़रूरत नहीं है।

## जल्दी शुरू करें

![चार चरण: SSH चालू करें, सिमुलेशन चलाएँ, शुरू करें, बदलाव वापस लें](images/steps.png)

1. टीवी चालू करें और नेटवर्क सेटिंग में उसका IP पता देखें।
2. पूरी ZIP फ़ाइल एक्सट्रैक्ट करें। उसे ZIP के अंदर से सीधे न चलाएँ।
3. **Simulate.bat** खोलें और IP पता लिखें। यह सिर्फ़ दिखाता है कि क्या बदल सकता है, बदलता कुछ नहीं।
4. **Start.bat** खोलें और `y` (हाँ) या `n` (नहीं) में जवाब दें।
5. अगर आप बैकग्राउंड में संगीत सुनते हैं, तो जब पूछा जाए कि कौन से ऐप खुले रहें, उस ऐप का ID लिखें। ID सिमुलेशन में कोष्ठक के अंदर दिखते हैं।

अगर SSH पासवर्ड माँगे और आपने उसे कभी नहीं बदला, तो वह `alpine` है। इसके बाद [SSH कुंजी](#faq) सेट करें: डिफ़ॉल्ट पासवर्ड रहने पर आपके नेटवर्क का कोई भी व्यक्ति टीवी को नियंत्रित कर सकता है।

`Simulate.bat` के आउटपुट का छोटा किया हुआ उदाहरण:

![Simulate.bat खुले, प्रीलोड होने वाले और हटाए जा सकने वाले ऐप दिखाता है](images/simulation.png)

## बदलाव वापस लें

**Undo.bat** खोलें और IP पता लिखें। स्क्रिप्ट टीवी से हट जाती है और प्रीलोड LG की सेटिंग पर लौट आता है। यह किसी भी PC से हो सकता है, क्योंकि मूल सेटिंग टीवी पर ही रखी जाती हैं।

**हटाए गए ऐप वापस नहीं आते।** उन्हें LG Content Store से फिर इंस्टॉल करें और दोबारा साइन इन करें।

अगर PC पास में न हो, तो टीवी पर root के रूप में यह चलाएँ:

```sh
sh /var/lib/webosbrew/init.d/60-debloat-lg-tv undo
```

## कमांड लाइन

```powershell
powershell -ExecutionPolicy Bypass -File .\debloat-tv.ps1 -Tv 192.168.1.50 -Simulate
powershell -ExecutionPolicy Bypass -File .\debloat-tv.ps1 -Tv 192.168.1.50 -CloseBackground -Preload netflix,amazon
powershell -ExecutionPolicy Bypass -File .\debloat-tv.ps1 -Tv 192.168.1.50 -Status
powershell -ExecutionPolicy Bypass -File .\debloat-tv.ps1 -Tv 192.168.1.50 -Undo
```

- `-CloseBackground`: बैकग्राउंड में छूटे ऐप बंद करता है
- `-Keep`: जिन ऐप को खुला रहना है उनके ID, कॉमा से अलग किए हुए
- `-Preload`: जिन ऐप को LG अपने-आप न चलाए उनके ID
- `-Remove`: जिन ऐप को हटाना है उनके ID
- `-Status`: स्क्रिप्ट चल रही है या नहीं, और टीवी चालू होने के बाद उसने क्या बंद किया
- `-Key`: आपकी SSH कुंजी का पाथ, अगर वह डिफ़ॉल्ट जगह पर नहीं है

पहले चार में से कोई भी विकल्प देने पर स्क्रिप्ट सवाल नहीं पूछती और सिर्फ़ वही बदलती है जो आपने लिखा है। दोबारा चलाने पर नए विकल्प पुराने विकल्पों में जुड़ जाते हैं।

## Claude Code, Codex या किसी दूसरे AI CLI के साथ

[`AGENTS.md`](AGENTS.md) एजेंट को बताती है कि टीवी पर सुरक्षित ढंग से कैसे काम करना है। Codex इसे अपने-आप पढ़ता है और Claude Code इसे `CLAUDE.md` के ज़रिए लोड करता है। किसी और टूल में, उससे पहले `AGENTS.md` पढ़ने को कहें।

```
git clone https://github.com/johhhnny-sins/debloat-lg-tv
cd debloat-lg-tv
```

उस फ़ोल्डर में अपना टूल चालू करें और यह पेस्ट करें:

> AGENTS.md पढ़ो। मेरा रूट किया हुआ LG टीवी 192.168.1.50 पर है। सिमुलेशन चलाओ, बताओ कि हर ऐप क्या करता है, और कुछ भी बदलने से पहले मुझसे पूछो।

## दूसरे टूल से तुलना

| टूल | साइज़ | मुख्य काम |
|---|---|---|
| **Debloat LG TV** | **0.6 MB** | मेमोरी ख़ाली करने के लिए बैकग्राउंड ऐप बंद करता है |
| [own-your-glass 0.8.14](https://github.com/JulioFerrero/own-your-glass) | 1.1 MB | प्राइवेसी सेटिंग |
| [lg-debloat 0.3](https://github.com/ChrisTitusTech/lg-debloat) | 6.8 MB | विज्ञापन और प्रमोशन छिपाता है |
| [CleanYourTV 1.6.41](https://github.com/lasharor/cleanyourtv-WebOS) | 7.4 MB | नई होम स्क्रीन, विज्ञापन बंद |

30 दिसंबर 2026 को जाँचा गया। एक टेस्ट में उपलब्ध मेमोरी 229 से 249 MB हुई। विज्ञापन और प्राइवेसी के लिए दूसरे टूल ज़्यादा करते हैं।

## दूसरे विकल्प

| टूल | कब बेहतर है |
|---|---|
| [CleanYourTV](https://github.com/lasharor/cleanyourtv-WebOS) | जब नई होम स्क्रीन, विज्ञापन और टेलीमेट्री से छुटकारा और कंप्रेस्ड मेमोरी चाहिए। यह प्रीलोड भी बंद कर सकता है। |
| [lg-debloat](https://github.com/ChrisTitusTech/lg-debloat) | जब विज्ञापन वाली टाइलें छिपानी हों, प्रमोशन और कंटेंट की पहचान बंद करनी हो, या Linux इस्तेमाल करते हों |
| [own-your-glass](https://github.com/JulioFerrero/own-your-glass) | जब प्राइवेसी सबसे ज़रूरी हो: माइक्रोफ़ोन, ट्रैकिंग और सहमतियाँ |

यह टूल कम मेमोरी वाले टीवी के लिए है: आप जो ऐप खुले छोड़ देते हैं, उन्हें यह लगातार बंद करता रहता है।

## FAQ

**क्या यह बिना रूट के चलेगा?** नहीं। LG सामान्य ऐप को दूसरे ऐप बंद करने या प्रीलोड बदलने की अनुमति नहीं देता।

**क्या Netflix या YouTube में मैं जहाँ था, वह जगह खो जाएगी?** ऐप बंद होने के बाद लौटने पर वह पहली स्क्रीन से शुरू होता है। आपका खाता साइन इन रहता है।

**क्या इससे टीवी ख़राब हो सकता है?** यह फ़र्मवेयर या सिस्टम पार्टिशन नहीं बदलता। यह सिर्फ़ एक स्क्रिप्ट जोड़ता है, जो बदलाव वापस लेने पर हट जाती है। टीवी ठीक से न चले तो **Undo.bat** चलाएँ और टीवी रीस्टार्ट करें।

**"Cannot connect" दिख रहा है?** देखें कि टीवी चालू है, IP पता सही है और Homebrew Channel में SSH Server चालू है। SSH टीवी रीस्टार्ट करने के बाद ही शुरू होता है।

**पासवर्ड की जगह SSH कुंजी कैसे इस्तेमाल करें?** PowerShell में `ssh-keygen` चलाएँ, फिर `.pub` फ़ाइल की सामग्री टीवी पर `/home/root/.ssh/authorized_keys` में नई लाइन के रूप में जोड़ें। यह फ़ाइल मौजूद होने पर Homebrew Channel डिफ़ॉल्ट पासवर्ड बंद कर देता है।

**कोई ऐप अब भी अपने-आप चल जाता है।** टीवी चालू होने पर LG प्रीलोड की सेटिंग रीसेट कर देता है। स्क्रिप्ट लगभग 3 मिनट के अंदर उसे फिर बंद करती है और उसके बाद हर 5 मिनट में जाँचती है। अगर वह ऐप CleanYourTV के नियंत्रण में है, तो उसे वहीं बदलें।

**क्या फ़र्मवेयर अपडेट के बाद भी यह रहता है?** अपडेट से रूट हट सकता है और उसके साथ स्क्रिप्ट भी। Homebrew Channel में अपडेट रोकने का विकल्प है। webOS 25 वाले हमारे टेस्ट टीवी पर इस विकल्प में `nsu.lge.com` और `snu-dev.lge.com` शामिल नहीं थे, और दिसंबर 2026 में टीवी ने फिर भी webOS 26 का प्रस्ताव दिखाया, पर उसे इंस्टॉल नहीं किया। ऑटोमैटिक अपडेट बंद रखें और प्रस्ताव स्वीकार न करें। हमने दोनों पते `/etc/hosts` में भी ब्लॉक किए। Homebrew Channel हर बार चालू होने पर यह फ़ाइल फिर से बनाता है, इसलिए लाइनें हर बार दोबारा जोड़नी पड़ती हैं। हमने यह पुष्टि नहीं की है कि केवल इससे डाउनलोड रुक जाता है।

## और मुफ़्त टूल

- [SD Archive](https://github.com/johhhnny-sins/sd-archive/blob/main/README.hi.md): SD कार्ड को दो ड्राइव पर कॉपी करता है और हर फ़ाइल जाँचता है
- [Wedding Auto Exposure](https://github.com/johhhnny-sins/lightroom-wedding-auto-exposure/blob/main/README.hi.md): Lightroom Classic में एक साथ कई फ़ोटो का एक्सपोज़र और व्हाइट बैलेंस, आपकी अपनी एडिटिंग से सीखकर
- [RAW Cleanup](https://github.com/johhhnny-sins/raw-cleanup/blob/main/README.hi.md): वे RAW फ़ोटो ढूँढता है जिन्हें आपने कभी एक्सपोर्ट नहीं किया और उन्हें अलग रखता है
- [Photo Archive Shrinker](https://github.com/johhhnny-sins/photo-archive-shrinker/blob/main/README.hi.md): डिलीवर की गई JPG फ़ोटो को लगभग एक तिहाई आकार का बनाता है, वापस लाने की सुविधा के साथ
- [Android Photo Backup](https://github.com/johhhnny-sins/android-photo-backup/blob/main/README.hi.md): Android फ़ोन की फ़ोटो USB से PC पर कॉपी करता है और जाँचता है
- [Debloat Android](https://github.com/johhhnny-sins/debloat-android/blob/main/README.hi.md): ADB से Android के बेकार ऐप बंद करता है, बिना रूट, वापस चालू किए जा सकते हैं
- [Live Radio Translator](https://github.com/johhhnny-sins/live-radio-translator/blob/main/README.hi.md): विदेशी रेडियो को आपके PC पर टेक्स्ट में बदलता है, Claude के लिए MCP सर्वर के साथ
- [WordPress Git Backup](https://github.com/johhhnny-sins/wordpress-git-backup/blob/main/README.hi.md): WordPress के पेज और पोस्ट का इतिहास Git में रखता है

## योगदान दें

एक [issue](../../issues) खोलें और टीवी का मॉडल, webOS और फ़र्मवेयर वर्शन, क्या चला और क्या नहीं, यह लिखें। **Simulate.bat** का आउटपुट भी मदद करता है। जो ऐप आप नहीं दिखाना चाहते उन्हें हटा दें, और पासवर्ड या SSH कुंजी पोस्ट न करें।

कोई सवाल या सुझाव है? [Discussions](../../discussions) में लिखें।

## लाइसेंस

[PolyForm Noncommercial 1.0.0](LICENSE)। गैर-व्यावसायिक इस्तेमाल के लिए मुफ़्त। व्यावसायिक इस्तेमाल के लिए पहले [issue](../../issues) में पूछें। यह स्वतंत्र प्रोजेक्ट है और LG, Netflix, Amazon, Google या webosbrew प्रोजेक्ट से जुड़ा नहीं है। इस्तेमाल की ज़िम्मेदारी आपकी अपनी है।

LG की प्रीलोड सेवा कैसे काम करती है, यह [CleanYourTV](https://github.com/lasharor/cleanyourtv-WebOS) (MIT) के दस्तावेज़ों से समझा गया। कोई कोड कॉपी नहीं किया गया।

बैनर की दोनों फ़ोटो ([मुख्य फ़ोटो](https://pixabay.com/photos/netflix-peliculas-youtube-digital-3733812/), [अंगूठा दिखाता हाथ](https://pixabay.com/photos/hand-finger-like-arm-thumbs-up-5983039/)) Pixabay से ली गई हैं और उन पर [Pixabay का कंटेंट लाइसेंस](https://pixabay.com/service/license-summary/) लागू रहता है।
