build:
	docker compose up --build --remove-orphans
logs:
	docker compose logs
down:
	docker compose down -v
bash:
	docker compose exec -it web bash 
makemigrations:
	docker compose run --rm web python3 manage.py makemigrations
migrate:
	docker compose run --rm web python3 manage.py migrate
collectstatic:
	docker compose run --rm web python3 manage.py collectstatic --no-input
superuser:
	docker compose run --rm web python3 manage.py createsuperuser
