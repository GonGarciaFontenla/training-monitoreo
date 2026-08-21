import json
import random

def lambda_handler(event, context):
    
    roll = random.random()
    
    if roll < 0.15:
        import time
        time.sleep(8)
    
    if roll < 0.30:
        raise Exception("Simulated random error for CloudWatch metrics!")
    
    return {
        "statusCode": 200,
        "headers": {
            "Content-Type": "application/json"
        },
        "body": json.dumps({
            "message": "Hello from practice Lambda function!",
            "status": "healthy"
        })
    }