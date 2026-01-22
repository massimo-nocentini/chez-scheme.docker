


build:
	docker build -t ghcr.io/massimo-nocentini/chez-scheme.docker:10.3.0 .

run:
	docker run -it --rm ghcr.io/massimo-nocentini/chez-scheme.docker:10.3.0