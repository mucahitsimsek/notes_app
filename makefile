gen:
	fvm flutter pub run build_runner build --delete-conflicting-outputs

clean:
	fvm	flutter clean
	fvm flutter pub get

remove-lock-files:
	rm -rf pubspec.lock
	rm -rf ios/Podfile.lock			

deep-clean:
	$(MAKE) remove-lock-files
	$(MAKE) clean
	cd ios && pod cache clean --all
	cd ios && pod repo update
	cd ios && pod install

asset-gen: ## add your asset-gen files
	cd generator && dart asset_gen.dart icons images svg gif lottie

watch:
	fvm flutter pub run build_runner watch --delete-conflicting-outputs

gen-lang:
	fvm flutter pub run easy_localization:generate -S assets/translations -O lib/product/init/language -o locale_keys.g.dart -f keys