from google.cloud import storage
from pathlib import Path

def load_to_gcs(bucket_name, local_path, gcs_prefix):
    """Uploads a file to the specified Google Cloud Storage bucket.
    """

    client = storage.Client()
    bucket = client.bucket(bucket_name)
    base_path = Path(local_path)

    if not base_path.is_dir():
        raise ValueError(f'Local path {local_path} is not a directory.')
    if not base_path.exists():
        raise ValueError(f'Local path {local_path} does not exist.')

    for file_path in base_path.glob('*'):
       if file_path.is_file():
            relative_name = file_path.relative_to(base_path)
            blob_name = f'{gcs_prefix}/{relative_name}'
            blob = bucket.blob(blob_name)

            blob.upload_from_filename(str(file_path))

    print(f'File {file_path} uploaded to gs://{bucket_name}/{blob_name}')

bucket = 'open_university_data'
local_dir = '/home/ribishnu/code/bishnupaudel/data-engineering-challenges/final_project/open_university_data'
gcs_folder= 'student_data'

# loading all files into GCS
load_to_gcs(bucket_name=bucket, local_path = local_dir, gcs_prefix = gcs_folder)
