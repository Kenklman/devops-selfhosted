import json
import os
from flask import Flask, redirect, render_template, request

app = Flask(__name__)
DATA_FILE = "/data/todos.json"


def load_todos():
    if not os.path.exists(DATA_FILE):
        return []
    with open(DATA_FILE, "r", encoding="utf-8") as f:
        return json.load(f)


def save_todos(todos):
    os.makedirs(os.path.dirname(DATA_FILE), exist_ok=True)
    with open(DATA_FILE, "w", encoding="utf-8") as f:
        json.dump(todos, f, indent=2)


@app.route("/", methods=["GET"])
def index():
    return render_template("index.html", todos=load_todos())


@app.route("/add", methods=["POST"])
def add():
    task = request.form.get("task", "").strip()
    if task:
        todos = load_todos()
        todos.append({"text": task, "done": False})
        save_todos(todos)
    return redirect("./")


@app.route("/toggle/<int:idx>", methods=["POST"])
def toggle(idx):
    todos = load_todos()
    if 0 <= idx < len(todos):
        todos[idx]["done"] = not todos[idx]["done"]
        save_todos(todos)
    return redirect("../")


@app.route("/delete/<int:idx>", methods=["POST"])
def delete(idx):
    todos = load_todos()
    if 0 <= idx < len(todos):
        todos.pop(idx)
        save_todos(todos)
    return redirect("../")


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
