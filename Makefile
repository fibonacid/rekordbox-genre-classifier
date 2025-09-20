build:
	docker build -t rekordbox-classifier .

run:
	docker run -it --rm rekordbox-classifier /bin/bash
