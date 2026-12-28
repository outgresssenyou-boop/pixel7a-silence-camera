# Silence Camera Sounds (Pixel 7a)

日本版 Google Pixel 7a（SKU: `G82U8` / コードネーム: `lynx`）で、**SKU（`ro.boot.hardware.sku`）や FeliCa / おサイフケータイを変更・無効化せずに**カメラのシャッター音・録画開始/終了音を消音する Magisk / KernelSU / APatch モジュールです。

A Magisk / KernelSU / APatch module that silences camera shutter and video recording sounds on the Japan Google Pixel 7a (`G82U8` / `lynx`) **without** modifying `ro.boot.hardware.sku`, keeping FeliCa / Osaifu-Keitai fully intact.

---

## 仕組み / How It Works

日本版 Pixel 7a では、起動時の `/vendor/etc/init/hw/init.lynx.rc` が `on property:ro.boot.hardware.sku=G82U8` を検知して `audio.camerasound.force=true` を設定します。しかもこのトリガーは `post-fs-data` よりも後に実行されるため、`system.prop` や `post-fs-data.sh` だけでは上書きが戻されることがあります。

本モジュールでは以下の 3 段階で確実に消音します。

1. **`system.prop` & `post-fs-data.sh`**: 早期に `audio.camerasound.force=false` を設定（Magisk / KernelSU / APatch の `resetprop` に自動対応）。
2. **`service.sh` (`late_start`)**: `init.lynx.rc` のトリガー発火後・`AudioService` 初期化前に `resetprop audio.camerasound.force false` を再適用（リトライループ付き）。
3. **システム音声の無音化 (`/product/media/audio/ui/`)**: 以下の 4 ファイルを無音の Ogg Vorbis ファイルに置き換え。
   - `camera_click.ogg`
   - `camera_focus.ogg`
   - `VideoRecord.ogg`
   - `VideoStop.ogg`

`ro.boot.hardware.sku` は一切書き換えないため、FeliCa / おサイフケータイへの影響はありません。

---

## 対応環境 / Requirements

- **端末 / Device**: Google Pixel 7a (`lynx`, Japan SKU `G82U8`)
- **Root 環境 / Root Manager**: Magisk (v20.4+) / KernelSU / APatch

---

## インストール方法 / Installation

1. [Releases](https://github.com/outgresssenyou-boop/pixel7a-silence-camera/releases) から最新の `silence_camera-v*.zip` をダウンロードします。
2. Magisk / KernelSU / APatch のマネージャーアプリから ZIP をインストールします。
3. 端末を再起動します。

---

## ソースからのビルド / Build from Source

リポジトリルートで以下のコマンドを実行すると、フラッシュ可能なモジュール ZIP を作成できます。

```bash
zip -r silence_camera-v1.2.zip \
  META-INF \
  system \
  customize.sh \
  module.prop \
  post-fs-data.sh \
  service.sh \
  system.prop
```

---

## ファイル構成 / Repository Structure

```text
.
├── META-INF/com/google/android/
│   ├── update-binary
│   └── updater-script
├── system/product/media/audio/ui/
│   ├── VideoRecord.ogg
│   ├── VideoStop.ogg
│   ├── camera_click.ogg
│   └── camera_focus.ogg
├── customize.sh
├── module.prop
├── post-fs-data.sh
├── service.sh
└── system.prop
```

---

## 注意事項 / Disclaimer

本モジュールの利用は自己責任で行ってください。周囲への配慮および適用される法令・ルールを遵守して使用してください。

## License

[MIT License](LICENSE)
