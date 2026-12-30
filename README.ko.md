# Debloat LG TV: 느려진 LG webOS TV의 메모리 확보, 되돌리기 가능

![리모컨을 든 손과 Debloat LG TV 제목](images/banner.png)

[English](README.md) · [中文](README.zh-CN.md) · [हिन्दी](README.hi.md) · [Español](README.es.md) · [العربية](README.ar.md) · [Français](README.fr.md) · [日本語](README.ja.md) · **한국어** · [Română](README.ro.md)

Debloat LG TV는 **루팅된** LG webOS TV의 메모리를 Windows PC에서 확보해 주는 도구입니다. 백그라운드에 남은 앱을 종료하고, 열지도 않은 앱을 LG가 알아서 실행하지 못하게 막으며, 쓰지 않는 앱을 제거할 수 있습니다. LG의 원래 설정은 TV에 저장되므로 **Undo.bat**으로 되돌릴 수 있습니다.

**사용한 기기:** LG 50QNED80(webOS 25, 버전 10.3.2), 메모리 1.2GB

<p align="center">
<a href="../../archive/refs/heads/main.zip"><img src="https://img.shields.io/badge/Download_for_Windows_%28ZIP%29-1F5FBF?style=for-the-badge&logo=windows&logoColor=white" alt="Download for Windows (ZIP)" height="46"></a>
&nbsp;
<a href="https://buy.stripe.com/5kQ8wQ01hbys7MVbGQ5wI01"><img src="https://img.shields.io/badge/Leave_a_tip-635BFF?style=for-the-badge&logo=stripe&logoColor=white" alt="팁 보내기" height="46"></a>
</p>

**이 도구를 고르는 이유**

- **알아서 동작**: 백그라운드에 남은 앱을 매일 닫습니다
- **먼저 시뮬레이션**: **Simulate.bat** 파일은 바뀔 내용만 보여 주고 아무것도 바꾸지 않습니다
- **Windows에 설치할 것이 없음**: 이미 있는 PowerShell과 SSH를 씁니다

> [!NOTE]
> **초기 버전(0.1)이며 TV 한 대에서만 테스트했습니다.** 먼저 시뮬레이션을 실행하고 앱 목록을 확인하세요.

![데모: Debloat LG TV](images/demo.gif)

## 테스트 현황

| 환경 | 결과 |
|---|---|
| LG 50QNED80, webOS 10.3.2, 펌웨어 33.31.75, CleanYourTV 설치됨 | 시뮬레이션, 앱 종료, `-Keep`, 사전 로드 끄기, 테스트 앱 제거, 재부팅 후 자동 실행, 되돌리기를 확인했습니다. YouTube가 종료된 뒤 사용 가능한 메모리는 229MB에서 249MB로 늘었습니다(1회 측정). |
| SSH 키 대신 비밀번호로 로그인 | 테스트하지 않음 |
| 가상 TV | 종료, 유지, 사전 로드, 되돌리기 자동 테스트 |
| 다른 LG 모델 및 webOS 버전 | 테스트하지 않음. TV가 예상대로 응답하지 않으면 도구가 중단됩니다. |
| 루팅하지 않은 LG TV | 작동하지 않음 |

## 기능

| 단계 | 달라지는 점 |
|---|---|
| 백그라운드 앱 종료 | 백그라운드에 남은 앱은 5~10분 뒤 종료됩니다. 화면에 떠 있는 앱, LG 기본 앱, Homebrew Channel, CleanYourTV는 종료하지 않습니다. 화면 보호기가 켜져 있을 때는 아무것도 종료하지 않습니다. |
| 사전 로드 끄기 | LG는 Netflix나 Prime Video 같은 일부 앱을 더 빨리 열기 위해 미리 실행해 둡니다. 어떤 앱을 막을지는 직접 고릅니다. 막은 앱은 여는 데 몇 초 더 걸릴 수 있습니다. |
| 앱 제거 | 직접 고른 앱만, 그것도 TV에서 삭제를 허용하는 경우에만 제거합니다. |

광고나 추적은 차단하지 않습니다. 그런 기능은 [CleanYourTV](https://github.com/lasharor/cleanyourtv-WebOS)를 이용하세요. 두 도구는 함께 쓸 수 있습니다.

## 필요한 것

| 항목 | 필수 여부 | 준비 방법 |
|---|---|---|
| **루팅된** LG webOS TV | 필수 | [CanI.RootMy.TV](https://cani.rootmy.tv/)에서 모델을 확인한 뒤 [webosbrew 가이드](https://www.webosbrew.org/rooting/)를 따르세요. 루팅 자체에도 위험이 있습니다. |
| [Homebrew Channel](https://github.com/webosbrew/webos-homebrew-channel) | 필수 | 보통 루팅할 때 함께 설치됩니다. TV를 켤 때마다 스크립트를 실행합니다. |
| SSH Server 켜기 | 필수 | TV에서 Homebrew Channel → Settings → **SSH Server**를 켠 다음 TV를 재부팅하세요 |
| Windows 10 또는 11 | 필수 | |
| Windows PowerShell 5.1 및 OpenSSH Client | 필수 | Windows에 포함되어 있습니다. `ssh`가 없으면 설정 → 시스템 → 선택적 기능에서 추가하세요. |
| 같은 네트워크에 연결된 TV와 PC | 필수 | |
| 인터넷 연결 | 다운로드할 때만 | |

Python, Node.js, LG 개발자 도구, USB 메모리는 필요 없습니다.

## 빠른 시작

![4단계: SSH 켜기, 시뮬레이션, 시작, 되돌리기](images/steps.png)

1. TV를 켜고 네트워크 설정에서 IP 주소를 확인하세요.
2. ZIP 파일 전체의 압축을 푸세요. 압축 파일 안에서 바로 실행하지 마세요.
3. **Simulate.bat**을 열고 IP 주소를 입력하세요. 바꿀 수 있는 항목만 보여 주고 아무것도 변경하지 않습니다.
4. **Start.bat**을 열고 `y`(예) 또는 `n`(아니요)으로 답하세요.
5. 백그라운드로 음악을 듣는다면, 계속 열어 둘 앱을 물을 때 해당 앱의 ID를 입력하세요. ID는 시뮬레이션 결과의 괄호 안에 나옵니다.

SSH가 비밀번호를 묻는데 바꾼 적이 없다면 `alpine`입니다. 그다음 [SSH 키](#faq)를 설정하세요. 기본 비밀번호를 그대로 두면 같은 네트워크에 있는 누구나 TV를 제어할 수 있습니다.

`Simulate.bat` 출력 예시(일부 생략):

![Simulate.bat이 열린 앱, 사전 로드되는 앱, 제거할 수 있는 앱을 보여 주는 화면](images/simulation.png)

## 되돌리기

**Undo.bat**을 열고 IP 주소를 입력하세요. TV에서 스크립트가 삭제되고 사전 로드는 LG의 원래 값으로 돌아갑니다. 원래 값이 TV에 저장되어 있어 어느 PC에서든 되돌릴 수 있습니다.

**제거한 앱은 돌아오지 않습니다.** LG Content Store에서 다시 설치하고 로그인하세요.

PC를 쓸 수 없다면 TV에서 root 권한으로 다음을 실행하세요.

```sh
sh /var/lib/webosbrew/init.d/60-debloat-lg-tv undo
```

## 명령줄

```powershell
powershell -ExecutionPolicy Bypass -File .\debloat-tv.ps1 -Tv 192.168.1.50 -Simulate
powershell -ExecutionPolicy Bypass -File .\debloat-tv.ps1 -Tv 192.168.1.50 -CloseBackground -Preload netflix,amazon
powershell -ExecutionPolicy Bypass -File .\debloat-tv.ps1 -Tv 192.168.1.50 -Status
powershell -ExecutionPolicy Bypass -File .\debloat-tv.ps1 -Tv 192.168.1.50 -Undo
```

- `-CloseBackground`: 백그라운드에 남은 앱을 종료합니다
- `-Keep`: 계속 열어 둘 앱의 ID, 쉼표로 구분
- `-Preload`: LG가 알아서 실행하지 못하게 할 앱의 ID
- `-Remove`: 제거할 앱의 ID
- `-Status`: 스크립트가 실행 중인지, TV를 켠 뒤 어떤 앱을 종료했는지 보여 줍니다
- `-Key`: SSH 키의 경로(기본 위치에 없을 때)

앞의 네 옵션 중 하나라도 쓰면 스크립트가 질문하지 않고 지정한 항목만 변경합니다. 다시 실행하면 이전 설정에 추가됩니다.

## Claude Code, Codex 등 AI CLI와 함께 쓰기

[`AGENTS.md`](AGENTS.md)는 에이전트가 TV에서 안전하게 작업하는 방법을 알려 줍니다. Codex는 자동으로 읽고, Claude Code는 `CLAUDE.md`를 통해 불러옵니다. 다른 도구를 쓴다면 먼저 `AGENTS.md`를 읽으라고 하세요.

```
git clone https://github.com/johhhnny-sins/debloat-lg-tv
cd debloat-lg-tv
```

해당 폴더에서 도구를 실행한 다음 붙여 넣으세요.

> AGENTS.md를 읽어 줘. 루팅된 내 LG TV 주소는 192.168.1.50이야. 시뮬레이션을 실행하고 각 앱이 하는 일을 설명해 줘. 무엇이든 바꾸기 전에는 먼저 나에게 물어봐.

## 다른 도구와 비교

| 도구 | 크기 | 주요 기능 |
|---|---|---|
| **Debloat LG TV** | **0.6 MB** | 백그라운드 앱을 닫아 메모리 확보 |
| [own-your-glass 0.8.14](https://github.com/JulioFerrero/own-your-glass) | 1.1 MB | 개인정보 설정 |
| [lg-debloat 0.3](https://github.com/ChrisTitusTech/lg-debloat) | 6.8 MB | 광고와 홍보 숨기기 |
| [CleanYourTV 1.6.41](https://github.com/lasharor/cleanyourtv-WebOS) | 7.4 MB | 새 홈 화면, 광고 끄기 |

2026년 12월 30일에 확인했습니다. 한 테스트에서 사용 가능한 메모리가 229 MB에서 249 MB로 늘었습니다. 광고와 개인정보 쪽은 다른 도구가 더 많은 기능을 제공합니다.

## 다른 도구

| 도구 | 이런 경우에 더 좋습니다 |
|---|---|
| [CleanYourTV](https://github.com/lasharor/cleanyourtv-WebOS) | 새로운 홈 화면, 광고와 원격 측정 차단, 메모리 압축을 원할 때. 사전 로드도 끌 수 있습니다. |
| [lg-debloat](https://github.com/ChrisTitusTech/lg-debloat) | 광고 타일을 숨기고 프로모션과 콘텐츠 인식을 끄고 싶거나 Linux를 쓸 때 |
| [own-your-glass](https://github.com/JulioFerrero/own-your-glass) | 개인정보 보호가 우선일 때: 마이크, 추적, 동의 항목 |

이 도구는 메모리가 적은 TV를 위한 것으로, 열어 둔 채 남은 앱을 계속 정리합니다.

## FAQ

**루팅하지 않아도 쓸 수 있나요?** 아니요. LG는 일반 앱이 다른 앱을 종료하거나 사전 로드 설정을 바꾸는 것을 허용하지 않습니다.

**Netflix나 YouTube에서 보던 화면이 사라지나요?** 앱이 종료된 뒤 다시 열면 첫 화면부터 시작합니다. 로그인 상태는 유지됩니다.

**TV가 고장 날 수도 있나요?** 펌웨어나 시스템 파티션은 건드리지 않습니다. 스크립트 하나만 추가하며, 되돌리면 삭제됩니다. TV가 이상하게 동작하면 **Undo.bat**을 실행하고 재부팅하세요.

**"Cannot connect"가 나오나요?** TV가 켜져 있는지, IP 주소가 맞는지, Homebrew Channel에서 SSH Server가 켜져 있는지 확인하세요. SSH는 TV를 재부팅해야 시작됩니다.

**비밀번호 대신 SSH 키를 쓰려면 어떻게 하나요?** PowerShell에서 `ssh-keygen`을 실행한 뒤 `.pub` 파일의 내용을 TV의 `/home/root/.ssh/authorized_keys`에 새 줄로 추가하세요. 이 파일이 있으면 Homebrew Channel이 기본 비밀번호를 비활성화합니다.

**앱이 여전히 저절로 실행됩니다.** TV를 켜면 LG가 사전 로드 설정을 초기화합니다. 스크립트가 약 3분 안에 다시 끄고 그 뒤로는 5분마다 확인합니다. CleanYourTV가 관리하는 앱이라면 그쪽에서 변경하세요.

**펌웨어를 업데이트해도 유지되나요?** 업데이트하면 루팅이 풀리면서 스크립트도 사라질 수 있습니다. Homebrew Channel에는 업데이트를 막는 옵션이 있습니다. webOS 25를 쓰는 테스트 TV에서는 이 옵션이 `nsu.lge.com` 및 `snu-dev.lge.com` 주소를 막지 않았고, 2026년 12월에도 TV가 webOS 26 업데이트를 제안했습니다(설치되지는 않았습니다). 자동 업데이트를 꺼 두고 제안을 수락하지 마세요. 저희는 `/etc/hosts` 파일에서도 두 주소를 차단했습니다. Homebrew Channel은 켜질 때마다 이 파일을 다시 만들기 때문에 매번 줄을 다시 추가해야 합니다. 이것만으로 다운로드가 막히는지는 확인하지 못했습니다.

## 다른 무료 도구

- [SD Archive](https://github.com/johhhnny-sins/sd-archive/blob/main/README.ko.md): SD 카드를 두 드라이브에 복사하고 모든 파일을 검증
- [Wedding Auto Exposure](https://github.com/johhhnny-sins/lightroom-wedding-auto-exposure/blob/main/README.ko.md): Lightroom Classic에서 노출과 화이트 밸런스를 일괄 보정, 내 편집에서 학습
- [RAW Cleanup](https://github.com/johhhnny-sins/raw-cleanup/blob/main/README.ko.md): 내보내지 않은 RAW 사진을 찾아 따로 옮기기
- [Photo Archive Shrinker](https://github.com/johhhnny-sins/photo-archive-shrinker/blob/main/README.ko.md): 납품한 JPG 사진을 약 3분의 1 크기로 축소, 되돌리기 가능
- [Android Photo Backup](https://github.com/johhhnny-sins/android-photo-backup/blob/main/README.ko.md): Android 휴대폰 사진을 USB로 PC에 복사하고 검증
- [Debloat Android](https://github.com/johhhnny-sins/debloat-android/blob/main/README.ko.md): ADB로 Android 불필요한 앱 비활성화, 루팅 불필요, 되돌리기 가능
- [Live Radio Translator](https://github.com/johhhnny-sins/live-radio-translator/blob/main/README.ko.md): 외국 라디오를 PC에서 텍스트로 변환, Claude용 MCP 서버 포함
- [WordPress Git Backup](https://github.com/johhhnny-sins/wordpress-git-backup/blob/main/README.ko.md): WordPress 페이지와 글의 변경 기록을 Git에 저장

## 기여하기

[issue](../../issues)를 열어 TV 모델, webOS 및 펌웨어 버전, 작동한 것과 작동하지 않은 것을 알려 주세요. **Simulate.bat**의 출력이 있으면 도움이 됩니다. 공개하고 싶지 않은 앱은 지우고, 비밀번호나 SSH 키는 올리지 마세요.

질문이나 아이디어는 [Discussions](../../discussions)에 남겨 주세요.

## 라이선스

[PolyForm Noncommercial 1.0.0](LICENSE). 비상업적 용도로는 무료입니다. 상업적으로 쓰려면 먼저 [issue](../../issues)로 문의하세요. LG, Netflix, Amazon, Google, webosbrew 프로젝트와 관련 없는 독립 프로젝트입니다. 사용에 따른 책임은 사용자에게 있습니다.

LG 사전 로드 서비스의 동작 방식은 [CleanYourTV](https://github.com/lasharor/cleanyourtv-WebOS)(MIT) 문서를 참고했습니다. 코드는 복사하지 않았습니다.

배너에 쓰인 사진 두 장([메인 사진](https://pixabay.com/photos/netflix-peliculas-youtube-digital-3733812/), [엄지를 든 손](https://pixabay.com/photos/hand-finger-like-arm-thumbs-up-5983039/))은 Pixabay에서 가져왔으며 [Pixabay 콘텐츠 라이선스](https://pixabay.com/service/license-summary/)가 적용됩니다.
