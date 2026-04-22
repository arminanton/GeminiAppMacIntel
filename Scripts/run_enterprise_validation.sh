#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PROJECT_PATH="${PROJECT_PATH:-$ROOT_DIR/GeminiIntelBlueprint.xcodeproj}"
SCHEME="${SCHEME:-GeminiIntel}"
DESTINATION="${DESTINATION:-platform=macOS}"
DERIVED_DATA="${DERIVED_DATA:-$ROOT_DIR/Build/DerivedData}"
RESULTS_DIR="${RESULTS_DIR:-$ROOT_DIR/Build/Results}"
ARCHIVE_PATH="${ARCHIVE_PATH:-$ROOT_DIR/Build/Archives/GeminiIntel.xcarchive}"
RUN_ARCHIVE="${RUN_ARCHIVE:-1}"

mkdir -p "$RESULTS_DIR" "$(dirname "$ARCHIVE_PATH")"

echo "== Enterprise validation pipeline =="
echo "Root: $ROOT_DIR"
echo "Project: $PROJECT_PATH"
echo "Scheme: $SCHEME"
echo "Destination: $DESTINATION"
echo

bash "$ROOT_DIR/Scripts/check_host_prereqs.sh"

echo
echo "== Generating Xcode project =="
(cd "$ROOT_DIR" && xcodegen generate)

echo
echo "== Building app and launcher =="
xcodebuild       -project "$PROJECT_PATH"       -scheme "$SCHEME"       -configuration Debug       -destination "$DESTINATION"       -derivedDataPath "$DERIVED_DATA"       build

echo
echo "== Running unit tests =="
xcodebuild       -project "$PROJECT_PATH"       -scheme "$SCHEME"       -configuration Debug       -destination "$DESTINATION"       -derivedDataPath "$DERIVED_DATA"       -resultBundlePath "$RESULTS_DIR/unit-tests.xcresult"       -only-testing:GeminiIntelUnitTests       -only-testing:GeminiIntelLauncherUnitTests       test

echo
echo "== Running integration tests =="
xcodebuild       -project "$PROJECT_PATH"       -scheme "$SCHEME"       -configuration Debug       -destination "$DESTINATION"       -derivedDataPath "$DERIVED_DATA"       -resultBundlePath "$RESULTS_DIR/integration-tests.xcresult"       -only-testing:GeminiIntelIntegrationTests       test

echo
echo "== Running UI tests =="
xcodebuild       -project "$PROJECT_PATH"       -scheme "$SCHEME"       -configuration Debug       -destination "$DESTINATION"       -derivedDataPath "$DERIVED_DATA"       -resultBundlePath "$RESULTS_DIR/ui-tests.xcresult"       -only-testing:GeminiIntelUITests       test

if [[ "$RUN_ARCHIVE" == "1" ]]; then
  echo
  echo "== Archiving app bundle =="
  xcodebuild         -project "$PROJECT_PATH"         -scheme "$SCHEME"         -configuration Debug         -destination "$DESTINATION"         -derivedDataPath "$DERIVED_DATA"         archive         -archivePath "$ARCHIVE_PATH"

  echo
  echo "Archive created at: $ARCHIVE_PATH"
else
  echo
  echo "Archive step skipped because RUN_ARCHIVE=$RUN_ARCHIVE"
fi

echo
echo "Validation complete."
echo "Results directory: $RESULTS_DIR"
