from google.cloud import bigquery
from google.oauth2 import sevice_account
import os


def get_bigquery_client(project_name: str) -> bigquery.Client:
    """Get big Query Client"""
    try:
        service_account_path = os.environ.get("")
