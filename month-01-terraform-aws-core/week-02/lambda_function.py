# runtime converts the event and context to a Python dictionary and passes it to the handler function

# event is a json formatted document that contains data for your function to process. 
# if the function is invoked by another AWS service, the event will contain data from that service.
# for example, if the function is invoked by S3 uploads, the event contains the name of the bucket and the object key.

# context is an object is contains information about the functions invocation and execution environment.
def lambda_handler(event, context):
    return {
        'statusCode': 200,
        'body': 'Hello from Lambda!'
    }

# aws iam attach-role-policy --role-name your-role --policy-arn arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole