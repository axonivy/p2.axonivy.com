# ivy-website-p2

## Setup

	./up.sh
	
Website will run under http://localhost:8080
	
## Testing

	./run-tests.sh

## After changing Dockerfile

	docker compose build

## Update php libraries

	docker build --file build/Dockerfile.composer --tag p2-composer build
	docker run --rm --user $(id -u):$(id -g) --volume $PWD:/app --workdir /app p2-composer update

## Ressources

* SlimFramework <http://www.slimframework.com>
