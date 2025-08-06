FROM python:3.9


WORKDIR /code


COPY ./requirements.txt /code/requirements.txt


RUN pip install --no-cache-dir --upgrade -r /code/requirements.txt


COPY ./app /code/app

ENV MONGO_URI=mongodb://root:paSwort@mongo_mc_svc:27017/admin

CMD ["fastapi", "run", "app/main.py", "--port", "8000", "--reload"]