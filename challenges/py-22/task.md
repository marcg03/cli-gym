`pip install geo` reported success, but `.venv/bin/python app.py` still
fails with `ModuleNotFoundError: No module named 'geo'`. Find out where geo
went, and install it where app.py's Python looks.

(No network here: pip installs from the local wheelhouse `wheels`.)
