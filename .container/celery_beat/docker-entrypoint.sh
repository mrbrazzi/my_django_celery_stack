#!/usr/bin/env bash
set -e
shopt -s extglob globstar

# Activate venv
source $VENV_HOME/bin/activate
cd $SRC_HOME
# Each container has its own SQLite file, so beat needs its own schema
python manage.py migrate
exec celery -A celery_app.celery beat --loglevel=$LOG_LEVEL --scheduler django_celery_beat.schedulers:DatabaseScheduler
