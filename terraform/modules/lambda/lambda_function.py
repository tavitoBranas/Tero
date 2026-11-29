import os
import boto3
from botocore.config import Config

sns = boto3.client(
    "sns",
    config=Config(
        connect_timeout=2,
        read_timeout=3,
        retries={"total_max_attempts": 1}
    )
)

def lambda_handler(event, context):

    project = event["project"]
    environment = event["environment"]
    status = event["status"]
    commit = event["commit"]
    branch = event["branch"]

    subject = f"{project} - Despliegue {status} en {environment}"

    message = (
        f"Proyecto: {project}\n"
        f"Ambiente: {environment}\n"
        f"Estado: {status}\n"
        f"Commit: {commit}\n"
        f"Rama: {branch}\n"
    )

    response = sns.publish(
        TopicArn=os.environ["SNS_TOPIC_ARN"],
        Subject=subject,
        Message=message
    )

    return {
        "statusCode": 200,
        "messageId": response["MessageId"]
    }