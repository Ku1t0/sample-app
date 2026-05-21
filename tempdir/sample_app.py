from flask import Flask, request, render_template

sample = Flask(__name__)

@sample.route("/")
def main():
    # En la segunda parte del lab, renderizará la plantilla HTML
    return render_template("index.html")

if __name__ == "__main__":
    sample.run(host="0.0.0.0", port=8080)# Add to this file for the sample app lab
