import os
import boto3

sns = boto3.client("sns")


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