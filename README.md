# I believe that 57 is a prime number.

PowerShellでTorを経由して指定したページのHTMLを取得し、ローカルの `page.html` として保存・表示するためのツールです。

## 準備

Windows、PowerShell、インターネット接続が必要です。

1. リポジトリをダウンロードし、展開します。
2. `0.ps1` を右クリックし、「PowerShellで実行」を選択します。
3. Tor Browserのインストールが完了するまで待ちます。

## 使用方法

1. `1.ps1` を右クリックし、「PowerShellで実行」でTorプロキシを起動します。
2. メッセージに `100%` と表示されるまで待ちます。
3. 別のウィンドウで `2.ps1` を右クリックし、「PowerShellで実行」を選択します。
4. `URL:` の入力を求められるので、開きたいページの完全なURLを入力します。

終了するときは、<b>必ずCtrl+Cでプロセスを終了<b>してからウィンドウを閉じてください。
そうしないとバックグラウンドで稼働室ずけてしまう可能性が非常に高くなります。

取得したページはスクリプトと同じフォルダーの `page.html` に保存されます。ブラウザーで自動的に開きます。

## 注意事項

- サイトによっては取得できない、レイアウトが崩れる、または正しく動作しない場合があります。
- 取得を繰り返すと、前回保存した `page.html` は上書きされます。
- 動的なコンテンツ、ログイン、動画、ゲームなどの利用を目的としていません。
- フィルタリングやアクセス制限を回避しようとする目的では使用しないでください。
- 利用する前に、対象サイトの利用規約とお使いの国・地域の法律を確認してください。

## ファイル構成

| ファイル | 内容 |
| --- | --- |
| `0.ps1` | Tor Browserをインストールします |
| `1.ps1` | Torプロキシを起動します |
| `2.ps1` | URLを受け取り、ページを取得して表示します |
| `使い方.md` | 詳細な使い方メモです |

## 痕跡を残さない方法

次の手順でTor Browserのフォルダーを削除できます。

1. エクスプローラーを開く
2. デスクトップフォルダーを開く
3. `Tor Browser` フォルダーを削除する
4. ごみ箱を空にする

---

# Tsearch (English)

A tool that retrieves the HTML of a specified page through Tor using PowerShell and saves and opens it locally as `page.html`.

## Requirements

A Windows environment, PowerShell, and an internet connection are required.

1. Download and extract the repository.
2. Right-click `0.ps1` and select "Run with PowerShell."
3. Wait until Tor Browser finishes installing.

## Usage

1. Right-click `1.ps1` and select "Run with PowerShell" to start the Tor proxy.
2. Wait until the message displays `100%`.
3. In another window, right-click `2.ps1` and select "Run with PowerShell."
4. When prompted with `URL:`, enter the complete URL of the page you want to open.

Enter `exit` at the `URL:` prompt to finish.

The retrieved page is saved as `page.html` in the same folder as the scripts and is opened automatically in your browser.

## Notes

- Some sites may prevent retrieval, alter the layout, or not work correctly.
- Each retrieval overwrites the previously saved `page.html`.
- This tool is not intended for dynamic content, logins, videos, games, or similar uses.
- Do not use this tool to bypass filtering or access restrictions.
- Before use, review the terms of service of the target site and the laws of your country or region.

## File structure

| File | Description |
| --- | --- |
| `0.ps1` | Installs Tor Browser |
| `1.ps1` | Starts the Tor proxy |
| `2.ps1` | Accepts a URL, retrieves the page, and displays it |
| `使い方.md` | Detailed usage notes |

## Removing traces

You can remove the Tor Browser folder by following these steps:

1. Open File Explorer
2. Open the Desktop folder
3. Delete the `Tor Browser` folder
4. Empty the Recycle Bin
