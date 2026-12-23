setup:
	cp config.example.json config.local.json

dev:
	YUME_SHELL_DEV=1 quickshell -p .

preview:
	quickshell -p .
