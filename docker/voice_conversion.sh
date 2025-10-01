
SRC_PATH="/app/data/src"
DEST_PATH="/app/data/dest"
OUT_PATH="/app/data/voice_conversion"

MODELS=(
  "voice_conversion_models/multilingual/vctk/freevc24"
  "voice_conversion_models/multilingual/multi-dataset/knnvc"
  "voice_conversion_models/multilingual/multi-dataset/openvoice_v1"
  "voice_conversion_models/multilingual/multi-dataset/openvoice_v2"
)

readarray -t SRC_WAVS < <(find /app/data/src -type f -name '*.wav' | sort)
readarray -t DEST_WAVS < <(find /app/data/dest -maxdepth 1 -type f -name '*.wav' | sort)

if [ "${#SRC_WAVS[@]}" -le 0 ]; then
  echo "Error: No WAV files found in $SRC_PATH"
  exit 1
elif [ "${#SRC_WAVS[@]}" -eq 1 ]; then
  SRC_WAV="${SRC_WAVS[0]}"
else
  echo "Warning: Multiple WAV files found in $SRC_PATH. Using the first one: ${SRC_WAVS[0]}"
  SRC_WAV="${SRC_WAVS[0]}"
fi

if [ "${#DEST_WAVS[@]}" -le 0 ]; then
  echo "No WAV files found in ${DEST_PATH}. Please put some WAV files there."
  exit 1
fi

mkdir -p "${OUT_PATH}"

for MODEL in ${MODELS[@]}; do
  MODEL_BASENAME=$(basename "$MODEL")

  CMD=( tts )
  CMD+=( --model_name "$MODEL" )
  CMD+=( --source_wav "${SRC_WAV}")
  CMD+=( --target_wav ${DEST_PATH}/*.wav )
  CMD+=( --out_path "${OUT_PATH}/${MODEL_BASENAME}.wav" )

  "${CMD[@]}"
done