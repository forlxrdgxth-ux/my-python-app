import os
import logging
from flask import Flask, request


app = Flask(__name__)


port = int(os.environ.get('PORT', 3000)) # Получение порта из переменного окружения PORT



# Настройка логгирования в формате JSON
logging.basicConfig(
     level=logging.INFO,
     format='{"timestamp":"%(asctime)s","level": "%levelname)s", "message": "%(message)s"}'
)
logger = logging.getLogger(__name__)


@app.route('/')
def home()
  # Логгирование запроса к главной странице IP и User-Agent
 logger.info(
    'Received request for root path',
    extra={
        'ip': request.remote.addr, 
        'user_agent':request.headers.get('User-Agent')
  }
)
 return 'Hello World!'

@app.route('/health')
def health():
 # Эндпоинт для проверки работаспособности приложения
 logger.info('Healthcheck request')
 return 'OK', 200

if _name__ == '__main__':
  app.run(host='0.0.0.0', port=port)
