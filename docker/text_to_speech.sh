
TEXT="びょうきでわなくてもけんこうしんだんをうけにいきます"
OUT_PATH="/app/data/text_to_speech"

MODELS=(
  "tts_models/multilingual/multi-dataset/xtts_v2|Kazuhiko Atallah|ja"
  "tts_models/multilingual/multi-dataset/bark||"
  "tts_models/ja/kokoro/tacotron2-DDC||"
)

mkdir -p "${OUT_PATH}"

for ENTRY in "${MODELS[@]}"; do
  IFS="|" read -r MODEL SPEAKER LANG <<< "$ENTRY"
  MODEL_BASENAME=$(basename "$MODEL")

  CMD=( tts )
  CMD+=( --model_name "$MODEL" )
  CMD+=( --text "$TEXT" )
  CMD+=( --out_path "${OUT_PATH}/${MODEL_BASENAME}.wav" )

  # 言語指定があれば追加
  if [ -n "$LANG" ]; then
    CMD+=( --language_idx "$LANG" )
  fi

  # スピーカー指定があれば追加
  if [ -n "$SPEAKER" ]; then
    CMD+=( --speaker_idx "$SPEAKER" )
  fi

  # 実行
  "${CMD[@]}"
done