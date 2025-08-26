POWERSHELL := powershell
FLUTTER := flutter

feature:
	mason make feature --output-dir lib\features
	$(POWERSHELL) -Command "Get-ChildItem -Path . -Recurse -Filter .gitkeep | Remove-Item"

repo-domain:
	mason make repo_domain --output-dir lib\features

core:
	mason add core --git-url https://github.com/MHDN55/core_generator.git --path bricks/core
	mason make core

build-runner:
	dart run build_runner build --delete-conflicting-outputs

clean-gitkeep:
	$(POWERSHELL) -Command "Get-ChildItem -Path . -Recurse -Filter .gitkeep | Remove-Item"

run:
	$(FLUTTER) run

get:
	$(FLUTTER) pub get

clean:
	$(FLUTTER) clean

test:
	$(FLUTTER) test

analyze:
	$(FLUTTER) analyze

format:
	$(FLUTTER) format .

lint:
	dart analyze

build-android:
	$(FLUTTER) build apk --release

build-ios:
	$(FLUTTER) build ios --release

build-web:
	$(FLUTTER) build web

build-windows:
	$(FLUTTER) build windows

build-macos:
	$(FLUTTER) build macos

build-linux:
	$(FLUTTER) build linux

upgrade:
	$(FLUTTER) pub upgrade
