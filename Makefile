.PHONY: start stop restart logs clean help psql

help:
	@echo "Available commands and their descriptions:"
	@echo "make start - Start PostgreSQL the container and load the data"
	@echo "make stop - Stop and remove the container"
	@echo "make restart - Restart the container"
	@echo "make logs - View container logs"
	@echo "make psql - Connect to the PostgreSQL database"
	@echo "make clean - Remove the container and volume (deletes all data)"

# Start the service
start:
	docker-compose up -d
	@echo ""
	@echo "PostgreSQL is starting up..."
	@echo ""
	@echo "Connection details:"
	@echo "Host: localhost"
	@echo "Port: 5432"
	@echo "User: postgres"
	@echo "Password: postgres"
	@echo "Database: olist_db"
	@echo ""
	@echo "Database is getting ready..."
	@powershell -Command "Start-Sleep -Seconds 5"
	@docker-compose exec postgres pg_isready -U postgres && echo "Database is ready for use" || echo "Database is starting, wait a moment..."

# Stop the service
stop:
	docker-compose down
	@echo "Container stopped"

# Restart the service
restart: stop start

# View logs
logs:
	docker-compose logs -f postgres

# Connect to PostgreSQL
psql:
	docker-compose exec postgres psql -U postgres -d olist_db

#! Clean up everything (delete data)
clean:
	docker-compose down -v
	@echo "Container and volume removed"
