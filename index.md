## 音声サンプル集
以下は実際にトレーニング済みモデルで出力した各音声サンプルです。
発話は「病気ではなくても、健康診断を受けに行きます」となっています。

## テキスト読み上げ（Text to Speech）

### モデル: xtts_v2
<audio controls>
  <source src="sample/text_to_speech/xtts_v2.wav" type="audio/wav">
</audio>

### モデル: kokoro/tacotron2-DDC
<audio controls>
  <source src="sample/text_to_speech/tacotron2-DDC.wav" type="audio/wav">
</audio>

### モデル: bark
<audio controls>
  <source src="sample/text_to_speech/bark.wav" type="audio/wav">
</audio>


## 音声複製（Voice Cloning）

### 複製先の音声サンプル[^1]
<audio controls>
  <source src="sample/dest/Seikatsu01_C-U__000100.wav" type="audio/wav">
</audio>

### モデル: xtts_v2
<audio controls>
  <source src="sample/voice_cloning/xtts_v2.wav" type="audio/wav">
</audio>

### モデル: xtts_v1.1
<audio controls>
  <source src="sample/voice_cloning/xtts_v1.1.wav" type="audio/wav">
</audio>

### モデル: bark
<audio controls>
  <source src="sample/voice_cloning/bark.wav" type="audio/wav">
</audio>


## 音声変換（Voice Conversion）

### 変換元の音声サンプル[^1]
<audio controls>
  <source src="sample/src/Seikatsu01_C-U__000100.wav" type="audio/wav">
</audio>

### 変換先の音声サンプル[^1]
<audio controls>
  <source src="sample/dest/Seikatsu01_C-U__000100.wav" type="audio/wav">
</audio>

### モデル: freevc24
<audio controls>
  <source src="sample/voice_conversion/freevc24.wav" type="audio/wav">
</audio>

### モデル: knnvc
<audio controls>
  <source src="sample/voice_conversion/knnvc.wav" type="audio/wav">
</audio>

### モデル: openvoice_v1
<audio controls>
  <source src="sample/voice_conversion/openvoice_v1.wav" type="audio/wav">
</audio>

### モデル: openvoice_v2
<audio controls>
  <source src="sample/voice_conversion/openvoice_v2.wav" type="audio/wav">
</audio>


## 参考
[^1]: Okamoto, T., Shiga, Y., & Kawai, H. (2023). [Hi-Fi-CAPTAIN: High-fidelity and high-capacity conversational speech synthesis corpus developed by NICT.](https://ast-astrec.nict.go.jp/en/release/hi-fi-captain/)