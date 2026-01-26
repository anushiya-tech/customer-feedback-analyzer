#!/usr/bin/env python3
import subprocess
import sys
import os

# Change to the project directory
os.chdir(os.path.dirname(__file__))

# Install requirements if not already installed
try:
    import flask
    import tensorflow
except ImportError:
    print("Installing required packages...")
    subprocess.check_call([sys.executable, '-m', 'pip', 'install', '-r', 'requirements.txt'])

# Run the Flask app
subprocess.run([sys.executable, '.vscode/main.py'])
