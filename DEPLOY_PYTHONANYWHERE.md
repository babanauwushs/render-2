# Publish on PythonAnywhere

The site can use a PythonAnywhere subdomain such as
`your-username.pythonanywhere.com`. You need a PythonAnywhere account to create
the web app and choose the account name.

## Upload a clean copy

Upload the project files to a directory such as
`/home/your-username/ikh-zasag-polytechnic`. Include `app.py`,
`news_integration.py`, `translations.py`, `requirements.txt`, `static/`, and
`templates/`.

Do not upload the local `venv/`, `instance/users.sqlite3`, or
`SampleDataBase.db`. The existing local database contains enrollment records.
The hosted app will create a fresh database under your PythonAnywhere home
directory, keeping those records private.

## Install dependencies

In a PythonAnywhere Bash console, create a virtual environment using a Python
version available in both the console and Web tab, then install the project
requirements:

```bash
mkvirtualenv --python=/usr/bin/python3.13 ikh-zasag
workon ikh-zasag
cd ~/ikh-zasag-polytechnic
pip install -r requirements.txt
```

If Python 3.13 is unavailable on your account, use another version listed by
PythonAnywhere in both places.

## Configure the web app

In the Web tab, add a **Manual configuration** web app using the same Python
version as the virtual environment. Set the Virtualenv field to
`/home/your-username/.virtualenvs/ikh-zasag`.

Edit the WSGI configuration file linked from the Web tab. Before importing the
Flask app, set the project path and production settings:

```python
import os
import sys

project_path = "/home/your-username/ikh-zasag-polytechnic"
if project_path not in sys.path:
    sys.path.insert(0, project_path)

os.environ["APP_ENV"] = "production"
os.environ["DATABASE_PATH"] = os.path.expanduser(
    "~/ikh-zasag-data/users.sqlite3"
)
os.environ["FLASK_SECRET_KEY"] = "PASTE_A_PRIVATE_RANDOM_SECRET_HERE"
os.environ["FLASK_ADMIN_USERNAME"] = "CHOOSE_AN_ADMIN_USERNAME"
os.environ["FLASK_ADMIN_PASSWORD"] = "CHOOSE_A_PRIVATE_PASSWORD"

from app import app as application
```

Replace the example values in the WSGI file on PythonAnywhere only. Do not put
real secrets in the project files or send them in chat. Generate a secret in a
PythonAnywhere Bash console with:

```bash
python -c "import secrets; print(secrets.token_urlsafe(48))"
```

Choose an admin password of 12–128 characters. The production app refuses to
start without a persistent secret and explicit admin credentials, and it
enables secure session cookies. The database directory is created
automatically and persists in your account.

Finally, save the WSGI file and click **Reload** in the Web tab. The public
address is shown there. The site title is **Ikh Zasag Polytechnic College**.
