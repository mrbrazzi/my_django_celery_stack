#!/usr/bin/env bash
set -e
shopt -s extglob globstar

# Activate venv
source $VENV_HOME/bin/activate
cd $SRC_HOME
python manage.py migrate
exec celery -A celery_app.celery worker -E --loglevel=$LOG_LEVEL
