from flask import Flask

app = Flask(__name__)

@app.route('/')
def home():
    return "Success! You built your very first custom Docker container!"

if __name__ == '__main__':
    # Running on 0.0.0.0 is crucial—it allows the container to talk to Windows
    app.run(host='0.0.0.0', port=5000)