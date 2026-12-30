# Debloat LG TV：動作が重い LG テレビ（webOS）のメモリを解放、元に戻せます

![リモコンを持つ手と Debloat LG TV の文字](images/banner.png)

[English](README.md) · [中文](README.zh-CN.md) · [हिन्दी](README.hi.md) · [Español](README.es.md) · [العربية](README.ar.md) · [Français](README.fr.md) · **日本語** · [한국어](README.ko.md) · [Română](README.ro.md)

Debloat LG TV は、**root 化済み**の LG webOS テレビのメモリを Windows PC から解放するツールです。バックグラウンドに残ったアプリを終了し、開いていないアプリを LG が勝手に起動するのを止めます。使わないアプリのアンインストールもできます。LG の元の設定はテレビに保存されるので、**Undo.bat** で元に戻せます。

**使用機種：** LG 50QNED80（webOS 25、バージョン 10.3.2）、メモリ 1.2 GB

<p align="center">
<a href="../../archive/refs/heads/main.zip"><img src="https://img.shields.io/badge/Download_for_Windows_%28ZIP%29-1F5FBF?style=for-the-badge&logo=windows&logoColor=white" alt="Download for Windows (ZIP)" height="46"></a>
&nbsp;
<a href="https://buy.stripe.com/5kQ8wQ01hbys7MVbGQ5wI01"><img src="https://img.shields.io/badge/Leave_a_tip-635BFF?style=for-the-badge&logo=stripe&logoColor=white" alt="チップを送る" height="46"></a>
</p>

**選ぶ理由**

- **自動で動く**：バックグラウンドに残ったアプリを毎日閉じます
- **まずシミュレーション**：**Simulate.bat** は変更内容を表示するだけで、何も変えません
- **Windows へのインストールは不要**：標準の PowerShell と SSH を使います

> [!NOTE]
> **初期バージョン（0.1）です。テストしたテレビは 1 台だけです。** 先にシミュレーションを実行し、アプリの一覧を確認してください。

![デモ: Debloat LG TV](images/demo.gif)

## テスト状況

| 環境 | 結果 |
|---|---|
| LG 50QNED80、webOS 10.3.2、ファームウェア 33.31.75、CleanYourTV 導入済み | シミュレーション、アプリの終了、`-Keep`、プリロードの停止、テスト用アプリの削除、再起動後の自動実行、復元を確認。YouTube の終了後、使用可能なメモリは 229 MB から 249 MB に増えました（1 回の測定）。 |
| SSH 鍵ではなくパスワードでのログイン | 未テスト |
| 模擬テレビ | 終了、除外、プリロード、復元の自動テスト |
| その他の LG 機種と webOS バージョン | 未テスト。テレビから想定どおりの応答がなければ、ツールは停止します。 |
| root 化していない LG テレビ | 動作しません |

## できること

| 項目 | 変わること |
|---|---|
| バックグラウンドのアプリを終了 | バックグラウンドに残ったアプリを 5～10 分後に終了します。画面に表示中のアプリ、LG の標準アプリ、Homebrew Channel、CleanYourTV は終了しません。スクリーンセーバーの表示中は何も終了しません。 |
| プリロードを停止 | LG は、すばやく開けるように Netflix や Prime Video などを自動で起動しておくことがあります。どれを止めるかは自分で選べます。止めたアプリは、開くまでに数秒長くかかることがあります。 |
| アプリをアンインストール | 自分で選んだアプリのうち、テレビ側で削除が許可されているものだけが対象です。 |

広告やトラッキングはブロックしません。その用途には [CleanYourTV](https://github.com/lasharor/cleanyourtv-WebOS) をお使いください。併用できます。

## 必要なもの

| 項目 | 必須か | 入手方法 |
|---|---|---|
| **root 化済み**の LG webOS テレビ | 必須 | [CanI.RootMy.TV](https://cani.rootmy.tv/) で機種を確認し、[webosbrew のガイド](https://www.webosbrew.org/rooting/)に従ってください。root 化そのものにもリスクがあります。 |
| [Homebrew Channel](https://github.com/webosbrew/webos-homebrew-channel) | 必須 | 通常は root 化のときに導入されます。テレビの起動時にスクリプトを実行します。 |
| SSH Server を有効にする | 必須 | テレビで Homebrew Channel → Settings → **SSH Server** を有効にし、テレビを再起動します |
| Windows 10 または 11 | 必須 | |
| Windows PowerShell 5.1 と OpenSSH Client | 必須 | Windows に付属しています。`ssh` がない場合は、設定 → システム → オプション機能から追加します。 |
| テレビと PC が同じネットワークにあること | 必須 | |
| インターネット接続 | ダウンロード時のみ | |

Python、Node.js、LG の開発者ツール、USB メモリは不要です。

## クイックスタート

![4 つの手順：SSH を有効化、シミュレーション、開始、復元](images/steps.png)

1. テレビの電源を入れ、ネットワーク設定で IP アドレスを確認します。
2. ZIP をすべて展開します。圧縮ファイルの中から直接実行しないでください。
3. **Simulate.bat** を開き、IP アドレスを入力します。変更できる内容が表示されるだけで、何も変更されません。
4. **Start.bat** を開き、`y`（はい）か `n`（いいえ）で答えます。
5. 音楽をバックグラウンドで再生する場合は、開いたままにするアプリを聞かれたときに、そのアプリの ID を入力します。ID はシミュレーション結果のかっこ内に表示されます。

SSH でパスワードを求められ、変更した覚えがなければ `alpine` です。その後、[SSH 鍵](#faq)を設定してください。初期パスワードのままでは、同じネットワークにいる誰でもテレビを操作できます。

`Simulate.bat` の出力例（一部省略）：

![Simulate.bat が開いているアプリ、プリロードされるアプリ、削除できるアプリを一覧表示](images/simulation.png)

## 元に戻す

**Undo.bat** を開き、IP アドレスを入力します。スクリプトがテレビから削除され、プリロードは LG の設定に戻ります。元の設定はテレビに保存されているため、どの PC からでも戻せます。

**アンインストールしたアプリは戻りません。** LG Content Store から入れ直し、もう一度サインインしてください。

PC が使えないときは、テレビ上で root として次を実行します。

```sh
sh /var/lib/webosbrew/init.d/60-debloat-lg-tv undo
```

## コマンドライン

```powershell
powershell -ExecutionPolicy Bypass -File .\debloat-tv.ps1 -Tv 192.168.1.50 -Simulate
powershell -ExecutionPolicy Bypass -File .\debloat-tv.ps1 -Tv 192.168.1.50 -CloseBackground -Preload netflix,amazon
powershell -ExecutionPolicy Bypass -File .\debloat-tv.ps1 -Tv 192.168.1.50 -Status
powershell -ExecutionPolicy Bypass -File .\debloat-tv.ps1 -Tv 192.168.1.50 -Undo
```

- `-CloseBackground`：バックグラウンドに残ったアプリを終了します
- `-Keep`：開いたままにするアプリの ID（カンマ区切り）
- `-Preload`：LG に自動起動させないアプリの ID
- `-Remove`：アンインストールするアプリの ID
- `-Status`：スクリプトが動作中かどうかと、テレビの起動後に終了したアプリを表示します
- `-Key`：SSH 鍵のパス（既定の場所にない場合）

最初の 4 つのどれかを指定すると、質問は表示されず、指定した内容だけが変更されます。もう一度実行すると、前回の設定に追加されます。

## Claude Code、Codex などの AI CLI で使う

[`AGENTS.md`](AGENTS.md) には、エージェントがテレビを安全に操作するための手順が書かれています。Codex は自動で読み込み、Claude Code は `CLAUDE.md` 経由で読み込みます。ほかのツールでは、最初に `AGENTS.md` を読むよう指示してください。

```
git clone https://github.com/johhhnny-sins/debloat-lg-tv
cd debloat-lg-tv
```

そのフォルダーでツールを起動し、次の文を貼り付けます。

> AGENTS.md を読んでください。root 化済みの LG テレビのアドレスは 192.168.1.50 です。シミュレーションを実行して各アプリの役割を説明し、何かを変更する前に必ず確認してください。

## ほかのツールとの比較

| ツール | サイズ | 主な役割 |
|---|---|---|
| **Debloat LG TV** | **0.6 MB** | バックグラウンドのアプリを閉じてメモリを空ける |
| [own-your-glass 0.8.14](https://github.com/JulioFerrero/own-your-glass) | 1.1 MB | プライバシー設定 |
| [lg-debloat 0.3](https://github.com/ChrisTitusTech/lg-debloat) | 6.8 MB | 広告と宣伝を隠す |
| [CleanYourTV 1.6.41](https://github.com/lasharor/cleanyourtv-WebOS) | 7.4 MB | 新しいホーム画面、広告なし |

2026 年 12 月 30 日に確認。あるテストでは、空きメモリが 229 MB から 249 MB に増えました。広告やプライバシーの対策は、ほかのツールのほうが充実しています。

## ほかの選択肢

| ツール | こんな場合におすすめ |
|---|---|
| [CleanYourTV](https://github.com/lasharor/cleanyourtv-WebOS) | 新しいホーム画面、広告とテレメトリーの停止、メモリ圧縮が欲しい場合。プリロードも停止できます。 |
| [lg-debloat](https://github.com/ChrisTitusTech/lg-debloat) | 広告タイルを隠し、プロモーションとコンテンツ認識を止めたい場合。Linux にも対応しています。 |
| [own-your-glass](https://github.com/JulioFerrero/own-your-glass) | プライバシーを最優先したい場合（マイク、トラッキング、同意設定） |

このツールは、メモリの少ないテレビ向けです。開いたまま残ったアプリを継続的に終了します。

## FAQ

**root 化しなくても使えますか？** いいえ。LG は、通常のアプリがほかのアプリを終了したり、プリロードを変更したりすることを許可していません。

**Netflix や YouTube の途中の画面は失われますか？** アプリが終了した後に開き直すと、最初の画面から始まります。サインインの状態は保たれます。

**テレビが壊れることはありますか？** ファームウェアやシステムパーティションは変更しません。追加するスクリプトは 1 つだけで、元に戻すと削除されます。テレビの動作がおかしいときは、**Undo.bat** を実行して再起動してください。

**「Cannot connect」と表示されます。** テレビの電源が入っているか、IP アドレスが正しいか、Homebrew Channel で SSH Server が有効かを確認してください。SSH はテレビを再起動するまで開始されません。

**パスワードの代わりに SSH 鍵を使うには？** PowerShell で `ssh-keygen` を実行し、`.pub` ファイルの内容をテレビの `/home/root/.ssh/authorized_keys` に新しい行として追加します。このファイルがあると、Homebrew Channel は初期パスワードを無効にします。

**まだ勝手に起動するアプリがあります。** テレビの起動時に、LG がプリロードの設定を元に戻します。スクリプトは約 3 分以内に再び停止し、その後は 5 分ごとに確認します。CleanYourTV で管理しているアプリは、そちらで変更してください。

**ファームウェアを更新しても使えますか？** 更新によって root 化が解除され、スクリプトも消えることがあります。Homebrew Channel には更新をブロックする設定があります。 webOS 25 のテスト機では、この設定は `nsu.lge.com` と `snu-dev.lge.com` を対象にしておらず、2026 年 12 月にも webOS 26 への更新が提案されました（インストールはされていません）。自動更新はオフのままにし、提案を承認しないでください。私たちは `/etc/hosts` でも両方のアドレスをブロックしました。Homebrew Channel は起動のたびにこのファイルを作り直すため、毎回行を追加し直す必要があります。これだけでダウンロードを防げるかどうかは確認できていません。

## その他の無料ツール

- [SD Archive](https://github.com/johhhnny-sins/sd-archive/blob/main/README.ja.md): SD カードを 2 台のドライブにコピーし、全ファイルを検証
- [Wedding Auto Exposure](https://github.com/johhhnny-sins/lightroom-wedding-auto-exposure/blob/main/README.ja.md): Lightroom Classic で露出とホワイトバランスを一括調整。自分の編集から学習
- [RAW Cleanup](https://github.com/johhhnny-sins/raw-cleanup/blob/main/README.ja.md): 書き出していない RAW 写真を見つけて別フォルダーへ移動
- [Photo Archive Shrinker](https://github.com/johhhnny-sins/photo-archive-shrinker/blob/main/README.ja.md): 納品済みの JPG 写真を約 3 分の 1 に縮小。元に戻せます
- [Android Photo Backup](https://github.com/johhhnny-sins/android-photo-backup/blob/main/README.ja.md): Android スマホの写真を USB で PC にコピーして検証
- [Debloat Android](https://github.com/johhhnny-sins/debloat-android/blob/main/README.ja.md): ADB で Android の不要アプリを無効化。root 不要、元に戻せます
- [Live Radio Translator](https://github.com/johhhnny-sins/live-radio-translator/blob/main/README.ja.md): 海外ラジオを PC で文字起こし。Claude 用 MCP サーバー付き
- [WordPress Git Backup](https://github.com/johhhnny-sins/wordpress-git-backup/blob/main/README.ja.md): WordPress の固定ページと投稿の履歴を Git に保存

## 協力するには

[issue](../../issues) を作成し、テレビの機種、webOS とファームウェアのバージョン、動いた機能と動かなかった機能を書いてください。**Simulate.bat** の出力があると助かります。公開したくないアプリは削除し、パスワードや SSH 鍵は載せないでください。

質問やアイデアは [Discussions](../../discussions) へどうぞ。

## ライセンス

[PolyForm Noncommercial 1.0.0](LICENSE)。非商用であれば無料です。商用利用の場合は、事前に [issue](../../issues) でお問い合わせください。本プロジェクトは独立したもので、LG、Netflix、Amazon、Google、webosbrew プロジェクトとは関係ありません。ご利用は自己責任でお願いします。

LG のプリロードサービスの仕組みは、[CleanYourTV](https://github.com/lasharor/cleanyourtv-WebOS)（MIT）のドキュメントを参考にしました。コードはコピーしていません。

バナーの写真 2 点（[メイン写真](https://pixabay.com/photos/netflix-peliculas-youtube-digital-3733812/)、[親指を立てた手](https://pixabay.com/photos/hand-finger-like-arm-thumbs-up-5983039/)）は Pixabay のもので、[Pixabay コンテンツライセンス](https://pixabay.com/service/license-summary/)が適用されます。
