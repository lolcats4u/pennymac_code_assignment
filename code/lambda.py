import boto3
import botocore.exceptions
import logging
import datetime
import os


def lambda_handler(event, context):
    run_cleanup_dry_run()
    return


def run_cleanup_dry_run(
    delete_threshold: int = 365, region: str = "us-west-1", dry_run=True
):
    ########Remove before submission
    with open(f"{os.path.expanduser("~")}/aws.secrets") as file:
        for line in file:
            os.environ["AWS_ACCESS_KEY_ID"] = line.split(":")[0]
            os.environ["AWS_SECRET_ACCESS_KEY"] = line.split(":")[1]
            break
    if not os.getenv("AWS_ACCESS_KEY_ID"):
        raise Exception(
            "No AWS access id, please set 'AWS_ACCESS_KEY_ID' in your shell environment."
        )
    if not os.getenv("AWS_SECRET_ACCESS_KEY"):
        raise Exception(
            "No aws secret key, please set 'AWS_SECRET_ACCESS_KEY' in your shell environment."
        )
    # Use info level logging
    logger = logging.getLogger().setLevel(logging.INFO)

    # create_class_instance
    aws_cleanup = AWSCleanup(logger_context=logger, region=region, dry_run=dry_run)
    aws_cleanup.get_old(delete_threshold)
    aws_cleanup.delete()
    print(aws_cleanup)


class AWSCleanup:
    """Lambda Class"""

    def __init__(self, logger_context: object, region: str, dry_run: bool):
        self.region = region
        self.dry_run = dry_run
        self.logger = logger_context
        self.connect()

    def get_old(self, max_age: int = None):
        "Get old snapshots from cloud"
        self.max_age_dt = datetime.datetime.now(
            datetime.timezone.utc
        ) - datetime.timedelta(days=max_age)
        self.old = []
        pagination = self.ec2_session.get_paginator("describe_snapshots")
        try:
            pages = pagination.paginate(OwnerIds=[self.account_id])
            for page in pages:
                for snapshot in page.get("Snapshots", []):
                    start_time = snapshot["StartTime"]
                    if start_time < self.max_age_dt:
                        self.old.append(snapshot)
        except botocore.exceptions.ClientError as e:
            self.logger.error("Failed to fetch snapshots.\n")
            raise

    def delete(self):
        "Delete old snapshots from cloud"
        self.errors = []
        if not self.old():
            self.logger.info(f"Nothing too old to remove.\n")

        for snapshot in self.old:
            id = snapshot["SnapshotID"]
            self.logger.info(f"Deleting snapshot {id}.\n")
            if self.dry_run:
                self.logger.info(f"Would have deleted snapshot {id}.\n")
            else:
                delete_error = self.ec2_session.delete_snapshot(SnapshotId=id)
            if delete_error:
                self.errors.append(Exception(delete_error, message="id"))
        if self.errors:
            self.logger.error(ExceptionGroup("Deletion incomplete.\n", self.errors))
            raise

    def connect(self):
        try:
            "Connect to AWS"
            self.aws_session = boto3.session.Session()
            self.token_session = self.aws_session.client("sts")
            self.ec2_session = self.aws_session.client("ec2", region_name=self.region)
            self.account_id = self.token_session.get_caller_identity()["Account"]
        except botocore.exceptions.ClientError as e:
            self.logger.error("Failed to create AWS session.", e)
            raise
