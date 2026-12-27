# My Stack
Implementation of Producer-Consumer using Docker containers with Django App, Celery Worker & Beat and RabbitMQ.

## How to setup initial configurations

### Setup database configuration
Make a copy of .env-sample 
```bash
cp .env-sample .env
```

Setup database configuration. Update values for:
```ini
SECRET_KEY=<output of: openssl rand -hex 32>
DB_NAME=<db_name>
```

### Setup Celery configuration
In file **.env**, created before when *[setup database configuration](#setup-database-configuration)*; update values for:
```ini
# RABBITMQ
BROKER_USER=<broker_user>
BROKER_PASSWORD=<broker_user_password>
BROKER_HOST=<broker_server_ip_or_hostname|localhost>
BROKER_PORT=<broker_server_port|5672>

# CELERY
CELERY_TASK_DEFAULT_QUEUE=<default_tasks_queue_name|my_stack_dq>
CELERY_TASK_DEFAULT_EXCHANGE=<default_tasks_exchange_name|my_stack_ex>
CELERY_TASK_DEFAULT_ROUTING_KEY=<default_tasks_routing_key|my_stack_rk>
```


### Setup containers configuration
Make a copy of .container/.env-sample
```bash
cp .container/.env-sample .container/.env
```

No password is provided by default, and the stack does not start until you set them. Generate a different
one for each variable with `openssl rand -hex 32`:
```ini
RABBITMQ_DEFAULT_PASS=<rabbitmq_admin_password>
CELERY_BROKER_PASSWORD=<same value as BROKER_PASSWORD in .env>
FLOWER_PASSWORD=<flower_password>
```

Never commit the **.env** files. If you used the passwords or the `SECRET_KEY` published in older versions of this
repository, replace them: they are still visible in the Git history.

### Start the stack with Docker
From root directory execute:
```
docker compose -f .container/docker-compose.yml up -d
```
With Podman, build the images with `--format docker`.

All the ports are published only on `127.0.0.1`.


### Create the user for Celery Worker, Celery Beat and Flower
[Start the stack with Docker](#start-the-stack-with-docker), then create the user with the password set in
`BROKER_PASSWORD`:
```bash
docker exec my_stack_rabbit rabbitmqctl add_user celery_user <broker_user_password>
docker exec my_stack_rabbit rabbitmqctl set_permissions -p / celery_user ".*" ".*" ".*"
```


### Using RabbitMQ Manager tool
Visit url http://localhost:15672/ and login with `RABBITMQ_DEFAULT_USER` and `RABBITMQ_DEFAULT_PASS` from
**.container/.env**

If you are upgrading from a RabbitMQ 3.x volume, follow the
[RabbitMQ upgrade guide](https://www.rabbitmq.com/docs/upgrade) or start with a new volume.


### Using Celery Browser
Visit url http://localhost:8008/ and login with `FLOWER_USER` and `FLOWER_PASSWORD` from **.container/.env**
