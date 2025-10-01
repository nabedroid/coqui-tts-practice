# はじめに
Coqui TTS を利用して TTS、Voice Cloning、Voice Conversion を行います。


# 環境構築
*git* からリポジトリをクローンし、コンテナをビルドします。

```bash
git clone https://github.com/nabedroid/coqui-tts-practice.git
cd coqui-tts-practice
docker compose build
```

- ホストの `data` とコンテナの `/app/data` が共有されます


# 使い方

1. コンテナに入る
   ```bash
   cd coqui-tts-practice
   docker compose up
   docker compose exec tts bash
   ```

1. モデル確認
   - 使用可能なモデル
      ```bash
      tts --list_models
      ```
   - モデルが使用可能な言語ID
     ```bash
     tts --model_name <モデル名> --list_languages_idxs
     ```
   - モデルが使用可能な話者ID
     ```bash
     tts --model_name <モデル名> --list_speakers_idxs
     ```
1. text to speech コマンド
   ```bash
   tts --model_name <モデル名> \
       --text <読み上げテキスト> \
       --speaker_idx <話者ID> \
       --language_idx <言語ID> \
       --out_path <音声の出力先>
   ```
   - *speaker_idx* / *language_idx* が不要なモデルもあります
1. voice cloning コマンド
   ```bash
   tts --model_name <モデル名> \
       --text <読み上げテキスト> \
       --speaker_wav <話者話者ID> \
       --language_idx <言語ID> \
       --out_path <音声の出力先>
   ```
   - *speaker_wav* はワイルドカードが使えます
1. voice conversion コマンド
   ```bash
   tts --model_name <モデル名> \
       --source_wav <入力音声> \
       --target_wav <出力音声> \
       --out_path <音声の出力先>
   ```
   - *target_wav* はワイルドカードが使えます
1. コンテナの終了
   ```bash
   docker compose down
   ```
1. イメージ削除
   ```bash
   docker rmi coqui-tts-practice-tts
   docker system prune
   ```

# 参考
- サンプルには **HiFi-Captain コーパス** を使用しています
  - Okamoto, T., Shiga, Y., & Kawai, H. (2023). [Hi-Fi-CAPTAIN: High-fidelity and high-capacity conversational speech synthesis corpus developed by NICT.](https://ast-astrec.nict.go.jp/en/release/hi-fi-captain/)
