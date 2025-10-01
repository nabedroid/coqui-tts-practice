
TEXT="びょうきでわなくてもけんこうしんだんをうけにいきます"
DEST_PATH="/app/data/dest"
OUT_PATH="/app/data/voice_cloning"

MODELS=(
  "tts_models/multilingual/multi-dataset/xtts_v2||ja"
  "tts_models/multilingual/multi-dataset/xtts_v1.1||ja"
  "tts_models/multilingual/multi-dataset/bark||"
)

readarray -t DEST_WAVS < <(find /app/data/dest -maxdepth 1 -type f -name '*.wav' | sort)

if [ "${#DEST_WAVS[@]}" -le 0 ]; then
  echo "No WAV files found in ${DEST_PATH}. Please put some WAV files there."
  exit 1
fi

mkdir -p "${OUT_PATH}"

for ENTRY in "${MODELS[@]}"; do
  IFS="|" read -r MODEL SPEAKER LANG <<< "${ENTRY}"
  MODEL_BASENAME=$(basename "${MODEL}")

  CMD=( tts )
  CMD+=( --model_name "${MODEL}" )
  CMD+=( --text "${TEXT}" )
  CMD+=( --speaker_wav ${DEST_PATH}/*.wav )
  CMD+=( --out_path "${OUT_PATH}/${MODEL_BASENAME}.wav" )

  # 言語指定があれば追加
  if [ -n "$LANG" ]; then
    CMD+=( --language_idx "$LANG" )
  fi

  "${CMD[@]}"
done