slang:
	flutter pub run slang

generate:
	flutter pub run build_runner build --delete-conflicting-outputs

watch:
	flutter pub run build_runner watch

.PHONY: slang generate watch