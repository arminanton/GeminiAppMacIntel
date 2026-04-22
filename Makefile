.PHONY: bootstrap scaffold port-todo refresh-manifest status parse validate zip preflight build test-unit test-integration test-ui test-all smoke archive

RE_KIT ?= ../Gemini_RE_Kit
BLUEPRINT_ROOT ?= .
ZIP_NAME ?= Gemini_Intel_Blueprint_Completed_QA.zip
PROJECT ?= GeminiIntelBlueprint.xcodeproj
SCHEME ?= GeminiIntel
DERIVED_DATA ?= Build/DerivedData
RESULTS_DIR ?= Build/Results
ARCHIVE_PATH ?= Build/Archives/GeminiIntel.xcarchive
DESTINATION ?= platform=macOS

bootstrap:
	xcodegen generate

preflight:
	bash Scripts/check_host_prereqs.sh

build: bootstrap
	xcodebuild -project $(PROJECT) -scheme $(SCHEME) -configuration Debug -destination '$(DESTINATION)' -derivedDataPath $(DERIVED_DATA) build

test-unit: bootstrap
	xcodebuild -project $(PROJECT) -scheme $(SCHEME) -configuration Debug -destination '$(DESTINATION)' -derivedDataPath $(DERIVED_DATA) -resultBundlePath $(RESULTS_DIR)/unit-tests.xcresult -only-testing:GeminiIntelUnitTests -only-testing:GeminiIntelLauncherUnitTests test

test-integration: bootstrap
	xcodebuild -project $(PROJECT) -scheme $(SCHEME) -configuration Debug -destination '$(DESTINATION)' -derivedDataPath $(DERIVED_DATA) -resultBundlePath $(RESULTS_DIR)/integration-tests.xcresult -only-testing:GeminiIntelIntegrationTests test

test-ui: bootstrap
	xcodebuild -project $(PROJECT) -scheme $(SCHEME) -configuration Debug -destination '$(DESTINATION)' -derivedDataPath $(DERIVED_DATA) -resultBundlePath $(RESULTS_DIR)/ui-tests.xcresult -only-testing:GeminiIntelUITests test

test-all: bootstrap
	xcodebuild -project $(PROJECT) -scheme $(SCHEME) -configuration Debug -destination '$(DESTINATION)' -derivedDataPath $(DERIVED_DATA) -resultBundlePath $(RESULTS_DIR)/all-tests.xcresult test

smoke:
	bash Scripts/run_enterprise_validation.sh

archive: bootstrap
	xcodebuild -project $(PROJECT) -scheme $(SCHEME) -configuration Debug -destination '$(DESTINATION)' -derivedDataPath $(DERIVED_DATA) archive -archivePath $(ARCHIVE_PATH)

scaffold:
	python3 Scripts/scaffold_from_source_paths.py --source-paths $(RE_KIT)/source_paths.txt --blueprint-root $(BLUEPRINT_ROOT)

port-todo:
	python3 Scripts/generate_port_todo_from_rekit.py --re-kit $(RE_KIT) --blueprint-root $(BLUEPRINT_ROOT) --output Docs/latest_delta_report.md

refresh-manifest:
	python3 Scripts/refresh_blueprint_manifest.py --re-kit $(RE_KIT) --blueprint-root $(BLUEPRINT_ROOT)

status:
	python3 Scripts/update_implementation_status.py --blueprint-root $(BLUEPRINT_ROOT)

parse:
	python3 Scripts/parse_swift_sources.py --blueprint-root $(BLUEPRINT_ROOT)

validate: status parse refresh-manifest

zip:
	rm -f ../$(ZIP_NAME)
	cd .. && zip -r $(ZIP_NAME) Gemini_Intel_Blueprint_Completed
