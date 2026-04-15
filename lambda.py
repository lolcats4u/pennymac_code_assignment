import boto3
import logging
def main(DELETE_THRESHOLD:int = 365, region:str="us-west-1", dry_run=True):
    #Use info level logging
    logger = logging.getLogger().setLevel(logging.INFO)

    #create_class_instance
    aws_cleanup = Lambda(region, dry_run)

class Lambda():
    """Lambda Class"""
    def __init__(self, logger_context:object, region:str=None, dry_run:bool=None):
        self.region = region
        self.dry_run = dry_run
        self.logger = logger_context
    
    @classmethod
    def get_old():
        "Get old snapshots from cloud"
        pass
    
    @classmethod
    def delete(max_age:int=None):
        "Delete old snapshots from cloud"
        pass
    
    @classmethod
    def connect(self):
        try:
            "Connect to AWS"
            aws_session = boto3.session.Session()
            token_session = aws_session.client("sts")
            ec2_session = aws_session.client("ec2", self.region)
            aws_account_id = token_session.get_caller_identity()["Account"]
        except boto3.ClientError as e:
            self.logger.error("Failed to create AWS session.", e)
            raise
