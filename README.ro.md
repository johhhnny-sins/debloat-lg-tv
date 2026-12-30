# Debloat LG TV: eliberezi memoria unui televizor webOS lent, reversibil

![O mână ține o telecomandă lângă titlul Debloat LG TV](images/banner.png)

[English](README.md) · [中文](README.zh-CN.md) · [हिन्दी](README.hi.md) · [Español](README.es.md) · [العربية](README.ar.md) · [Français](README.fr.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · **Română**

Debloat LG TV eliberează memoria unui televizor LG webOS **cu root**, de pe un PC cu Windows. Închide aplicațiile rămase deschise în fundal, nu mai lasă LG să pornească aplicații pe care nu le-ai deschis și le poate dezinstala pe cele pe care nu le folosești. Valorile inițiale LG rămân salvate pe televizor, așa că **Undo.bat** le poate pune la loc.

**Folosit pe:** LG 50QNED80 (webOS 25, versiunea 10.3.2), un televizor cu 1,2 GB de memorie

<p align="center">
<a href="../../archive/refs/heads/main.zip"><img src="https://img.shields.io/badge/Download_for_Windows_%28ZIP%29-1F5FBF?style=for-the-badge&logo=windows&logoColor=white" alt="Download for Windows (ZIP)" height="46"></a>
&nbsp;
<a href="https://buy.stripe.com/5kQ8wQ01hbys7MVbGQ5wI01"><img src="https://img.shields.io/badge/Leave_a_tip-635BFF?style=for-the-badge&logo=stripe&logoColor=white" alt="Lasă un bacșiș" height="46"></a>
</p>

**De ce asta**

- **Lucrează singur**: închide zi de zi aplicațiile lăsate în fundal
- **Întâi simulare**: **Simulate.bat** arată ce s-ar schimba, fără să schimbe nimic
- **Nimic de instalat pe Windows**: folosește PowerShell și SSH, care există deja

> [!NOTE]
> **Versiune timpurie (0.1), testată pe un singur televizor.** Rulează întâi simularea și verifică listele de aplicații.

![Demo: Debloat LG TV](images/demo.gif)

## Ce s-a testat

| Configurație | Stare |
|---|---|
| LG 50QNED80, webOS 10.3.2, firmware 33.31.75, cu CleanYourTV instalat | Simularea, închiderea, `-Keep`, oprirea preîncărcării, dezinstalarea unei aplicații de test, pornirea după restart, anularea. Cu YouTube închis, memoria disponibilă a crescut de la 229 la 249 MB în acel test. |
| Conectare cu parolă în loc de cheie SSH | Netestată |
| Televizor simulat | Teste automate pentru închidere, păstrare, preîncărcare și anulare |
| Alte modele LG și versiuni webOS | Netestate. Unealta se oprește dacă televizorul nu răspunde cum trebuie. |
| Televizoare LG fără root | Nu funcționează |

## Ce face

| Pas | Ce se schimbă |
|---|---|
| Închide aplicațiile din fundal | O aplicație lăsată în fundal se închide după 5-10 minute. Rămân deschise aplicația de pe ecran, aplicațiile LG, Homebrew Channel și CleanYourTV. Cât timp e pornit screensaverul, nu se închide nimic. |
| Oprește preîncărcarea | LG pornește singur unele aplicații, ca să se deschidă mai repede, de exemplu Netflix sau Prime Video. Tu alegi pe care le oprești. S-ar putea să se deschidă cu câteva secunde mai greu. |
| Dezinstalează aplicații | Doar cele alese de tine și doar dacă televizorul permite ștergerea lor. |

Nu blochează reclamele și nici urmărirea. Pentru asta există [CleanYourTV](https://github.com/lasharor/cleanyourtv-WebOS), iar cele două merg împreună.

## Cerințe și dependențe

| Ce | Obligatoriu? | De unde îl iei |
|---|---|---|
| Televizor LG webOS **cu root** | Da | Caută-ți modelul pe [CanI.RootMy.TV](https://cani.rootmy.tv/), apoi urmează [ghidul webosbrew](https://www.webosbrew.org/rooting/). Rootarea are riscurile ei. |
| [Homebrew Channel](https://github.com/webosbrew/webos-homebrew-channel) | Da | De obicei se instalează odată cu rootarea. El pornește scriptul la fiecare pornire a televizorului. |
| SSH Server pornit | Da | Pe televizor: Homebrew Channel → Settings → **SSH Server**, apoi repornești televizorul |
| Windows 10 sau 11 | Da | |
| Windows PowerShell 5.1 și OpenSSH Client | Da | Incluse în Windows. Dacă lipsește `ssh`: Setări → Sistem → Caracteristici opționale. |
| Televizorul și PC-ul în aceeași rețea | Da | |
| Conexiune la internet | Doar la descărcare | |

Nu ai nevoie de Python, Node.js, uneltele LG pentru dezvoltatori sau un stick USB.

## Pornire rapidă

![Patru pași: pornești SSH, simulezi, pornești, anulezi](images/steps.png)

1. Pornește televizorul și caută-i adresa IP în setările de rețea.
2. Extrage tot ZIP-ul. Nu rula nimic direct din arhivă.
3. Deschide **Simulate.bat** și scrie adresa IP. Îți arată ce s-ar putea schimba, fără să modifice nimic.
4. Deschide **Start.bat** și răspunde cu `y` sau `n`.
5. Dacă asculți muzică în fundal, scrie ID-ul acelei aplicații când te întreabă ce trebuie să rămână deschis. ID-urile apar în simulare, între paranteze.

Dacă SSH cere o parolă și nu ai schimbat-o niciodată, e `alpine`. După aceea configurează o [cheie SSH](#faq): cu parola implicită, oricine din rețeaua ta poate controla televizorul.

Exemplu de rezultat din `Simulate.bat`, scurtat:

![Simulate.bat arată aplicațiile deschise, cele preîncărcate și cele care se pot șterge](images/simulation.png)

## Anulare

Deschide **Undo.bat** și scrie adresa IP. Scriptul e șters de pe televizor, iar preîncărcarea revine la valorile LG. Merge de pe orice PC, pentru că valorile inițiale sunt păstrate pe televizor.

**Aplicațiile dezinstalate nu revin.** Le reinstalezi din LG Content Store și te conectezi din nou la cont.

Dacă nu ai PC-ul la îndemână, rulează asta pe televizor, ca root:

```sh
sh /var/lib/webosbrew/init.d/60-debloat-lg-tv undo
```

## Linie de comandă

```powershell
powershell -ExecutionPolicy Bypass -File .\debloat-tv.ps1 -Tv 192.168.1.50 -Simulate
powershell -ExecutionPolicy Bypass -File .\debloat-tv.ps1 -Tv 192.168.1.50 -CloseBackground -Preload netflix,amazon
powershell -ExecutionPolicy Bypass -File .\debloat-tv.ps1 -Tv 192.168.1.50 -Status
powershell -ExecutionPolicy Bypass -File .\debloat-tv.ps1 -Tv 192.168.1.50 -Undo
```

- `-CloseBackground`: închide aplicațiile rămase în fundal
- `-Keep`: ID-urile aplicațiilor care trebuie să rămână deschise, separate prin virgulă
- `-Preload`: ID-urile aplicațiilor pe care LG nu trebuie să le mai pornească singur
- `-Remove`: ID-urile aplicațiilor de dezinstalat
- `-Status`: dacă scriptul rulează și ce a închis de la pornirea televizorului
- `-Key`: calea cheii SSH, dacă nu e în locul implicit

Cu oricare dintre primele patru, scriptul nu mai pune întrebări și schimbă doar ce ai scris. O nouă rulare se adaugă la cea dinainte.

## Folosire cu Claude Code, Codex sau alt AI din terminal

[`AGENTS.md`](AGENTS.md) îi explică agentului cum să lucreze în siguranță pe televizor. Codex îl citește automat, iar Claude Code îl încarcă prin `CLAUDE.md`. În orice altă unealtă, cere-i să citească întâi `AGENTS.md`.

```
git clone https://github.com/johhhnny-sins/debloat-lg-tv
cd debloat-lg-tv
```

Pornește unealta în acel folder, apoi lipește:

> Citește AGENTS.md. Televizorul meu LG cu root e la 192.168.1.50. Rulează simularea, explică-mi ce face fiecare aplicație și întreabă-mă înainte să schimbi ceva.

## Față de alte programe

| Unealtă | Mărime | Rolul principal |
|---|---|---|
| **Debloat LG TV** | **0,6 MB** | Închide aplicațiile din fundal ca să elibereze memorie |
| [own-your-glass 0.8.14](https://github.com/JulioFerrero/own-your-glass) | 1,1 MB | Setări de confidențialitate |
| [lg-debloat 0.3](https://github.com/ChrisTitusTech/lg-debloat) | 6,8 MB | Ascunde reclamele și promoțiile |
| [CleanYourTV 1.6.41](https://github.com/lasharor/cleanyourtv-WebOS) | 7,4 MB | Ecran principal nou, fără reclame |

Verificat pe 30 decembrie 2026. Într-un test, memoria disponibilă a crescut de la 229 la 249 MB. Celelalte fac mai mult pentru reclame și confidențialitate.

## Alternative

| Unealtă | E mai bună dacă vrei |
|---|---|
| [CleanYourTV](https://github.com/lasharor/cleanyourtv-WebOS) | Un ecran Home nou, fără reclame și telemetrie, cu memorie comprimată. Poate opri și preîncărcarea. |
| [lg-debloat](https://github.com/ChrisTitusTech/lg-debloat) | Casetele cu reclame ascunse, promoțiile și recunoașterea conținutului oprite, suport pentru Linux |
| [own-your-glass](https://github.com/JulioFerrero/own-your-glass) | Intimitate înainte de toate: microfoane, urmărire și acorduri |

Unealta de față e pentru televizoare cu puțină memorie: închide mereu aplicațiile pe care le lași deschise.

## FAQ

**Merge fără root?** Nu. LG nu lasă aplicațiile obișnuite să închidă alte aplicații sau să schimbe preîncărcarea.

**Pierd locul unde am rămas în Netflix sau YouTube?** Dacă revii după ce aplicația a fost închisă, ea pornește de la primul ecran. Rămâi conectat la cont.

**Poate strica televizorul?** Nu modifică firmware-ul și nici partițiile de sistem. Adaugă un singur script, pe care anularea îl șterge. Dacă televizorul se poartă ciudat, rulează **Undo.bat** și repornește-l.

**Apare „Cannot connect”?** Verifică dacă televizorul e pornit, dacă adresa IP e corectă și dacă SSH Server e activat în Homebrew Channel. SSH pornește abia după ce repornești televizorul.

**Cum folosesc o cheie SSH în locul parolei?** Rulează `ssh-keygen` în PowerShell, apoi adaugă conținutul fișierului `.pub` ca rând nou în `/home/root/.ssh/authorized_keys` pe televizor. Când există acest fișier, Homebrew Channel dezactivează parola implicită.

**O aplicație tot pornește singură.** LG resetează preîncărcarea la pornirea televizorului. Scriptul o oprește din nou în circa 3 minute, apoi verifică la fiecare 5 minute. Dacă aplicația e controlată de CleanYourTV, schimb-o acolo.

**Rezistă la o actualizare de firmware?** O actualizare poate elimina rootul și, odată cu el, scriptul. Homebrew Channel are o opțiune care blochează actualizările. Pe televizorul nostru de test, cu webOS 25, opțiunea nu acoperea `nsu.lge.com` și `snu-dev.lge.com`, iar în decembrie 2026 televizorul a propus totuși webOS 26, fără să îl instaleze. Ține actualizările automate oprite și nu accepta oferta. Noi am blocat și cele două adrese în `/etc/hosts`. Homebrew Channel reface fișierul la fiecare pornire, deci rândurile trebuie adăugate din nou de fiecare dată. Nu am confirmat că asta oprește singură descărcarea.

## Alte unelte gratuite

- [SD Archive](https://github.com/johhhnny-sins/sd-archive/blob/main/README.ro.md): Copiază cardurile SD pe două discuri și verifică fiecare fișier
- [Wedding Auto Exposure](https://github.com/johhhnny-sins/lightroom-wedding-auto-exposure/blob/main/README.ro.md): Expunere și temperatură de culoare în serie în Lightroom Classic, învățate din editările tale
- [RAW Cleanup](https://github.com/johhhnny-sins/raw-cleanup/blob/main/README.ro.md): Găsește pozele RAW pe care nu le-ai exportat și le mută separat
- [Photo Archive Shrinker](https://github.com/johhhnny-sins/photo-archive-shrinker/blob/main/README.ro.md): Face pozele JPG livrate de vreo trei ori mai mici, cu anulare
- [Android Photo Backup](https://github.com/johhhnny-sins/android-photo-backup/blob/main/README.ro.md): Copiază pozele de pe un telefon Android pe PC prin USB, cu verificare
- [Debloat Android](https://github.com/johhhnny-sins/debloat-android/blob/main/README.ro.md): Oprește aplicațiile inutile de pe Android prin ADB, fără root, reversibil
- [Live Radio Translator](https://github.com/johhhnny-sins/live-radio-translator/blob/main/README.ro.md): Transformă radioul străin în text pe PC-ul tău, cu server MCP pentru Claude
- [WordPress Git Backup](https://github.com/johhhnny-sins/wordpress-git-backup/blob/main/README.ro.md): Păstrează în Git istoricul paginilor și articolelor WordPress

## Contribuții

Deschide un [issue](../../issues) cu modelul televizorului, versiunea webOS și firmware-ul, ce a mers și ce nu. Ajută și textul din **Simulate.bat**. Scoate aplicațiile pe care nu vrei să le arăți și nu publica parole sau chei SSH.

Ai o întrebare sau o idee? Scrie în [Discussions](../../discussions).

## Licență

[PolyForm Noncommercial 1.0.0](LICENSE). Gratuit pentru uz necomercial. Pentru uz comercial, întreabă întâi printr-un [issue](../../issues). Proiect independent, fără legătură cu LG, Netflix, Amazon, Google sau proiectul webosbrew. Îl folosești pe propria răspundere.

Modul în care funcționează serviciul de preîncărcare LG l-am aflat din documentația [CleanYourTV](https://github.com/lasharor/cleanyourtv-WebOS) (MIT). Nu s-a copiat cod.

Bannerul folosește două poze de pe Pixabay ([poza principală](https://pixabay.com/photos/netflix-peliculas-youtube-digital-3733812/), [mâna cu degetul mare ridicat](https://pixabay.com/photos/hand-finger-like-arm-thumbs-up-5983039/)), care rămân sub [licența Pixabay](https://pixabay.com/service/license-summary/).
