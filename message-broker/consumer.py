#!/usr/bin/env python
import os
import subprocess
import sys
from pathlib import Path

import pika

QR_SCRIPT = Path(__file__).resolve().parents[1] / "gestion-qrcode" / "Script.py"

def main():
    connection = pika.BlockingConnection(pika.ConnectionParameters(host='localhost'))
    channel = connection.channel()

    channel.queue_declare(queue='hello', durable=True, arguments={'x-queue-type': 'quorum'})

    def callback(ch, method, properties, body):
        print(f" [x] Received {body.decode('utf-8')}", flush=True)
        subprocess.run([sys.executable, str(QR_SCRIPT)], check=True)
        ch.basic_ack(delivery_tag=method.delivery_tag)

    channel.basic_consume(queue='hello', on_message_callback=callback, auto_ack=False)

    print(' [*] Waiting for messages. To exit press CTRL+C')
    channel.start_consuming()

if __name__ == '__main__':
    try:
        main()
    except KeyboardInterrupt:
        print('Interrupted')
        try:
            sys.exit(0)
        except SystemExit:
            os._exit(0)