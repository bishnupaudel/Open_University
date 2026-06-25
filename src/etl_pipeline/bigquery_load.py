from pathlib import Path
from google.cloud import bigquery

def load_to_bigquery(local_path: str, dataset_id: str):
    """
    Loads all CSV files from a local directory directly into BigQuery.
    Raises explicit errors if the path doesn't exist, isn't a folder, or contains no CSVs.
    """
    client = bigquery.Client()
    base_path = Path(local_path)

    # 1. Error Guard: Check if the path actually exists
    if not base_path.exists():
        raise FileNotFoundError(f"❌ The path '{local_path}' does not exist.")

    # 2. Error Guard: Check if the path is a directory
    if not base_path.is_dir():
        raise NotADirectoryError(f"❌ The path '{local_path}' is a file, not a directory.")

    # Find all CSV files in the folder
    csv_files = list(base_path.glob("*.csv"))

    # 3. Error Guard: Check if there are actually CSVs inside
    if not csv_files:
        raise FileNotFoundError(f"❌ No CSV files found inside the directory '{local_path}'.")

    dataset_ref = f"{client.project}.{dataset_id}"
    print(f"Dataset check if exists '{dataset_ref}'...")

    dataset = bigquery.Dataset(dataset_ref)
    dataset.location = "US"  # Set your dataset location
    client.create_dataset(dataset, exists_ok=True)

    # Configure BigQuery settings
    job_config = bigquery.LoadJobConfig(
        source_format=bigquery.SourceFormat.CSV,
        skip_leading_rows=1,              # Skip header row
        autodetect=True,                  # Auto-detect schemas (strings, ints, dates, etc.)
        write_disposition="WRITE_APPEND"  # Changes to "WRITE_TRUNCATE" to overwrite
    )

    print(f"Found total {len(csv_files)} CSV files. Starting upload...")

    # Loop and upload
    for file_path in csv_files:
        # Create table name from the file name (e.g., "sales_data.csv" -> "sales_data")
        table_name = file_path.stem.replace("-", "_").replace(" ", "_")
        table_id = f"{client.project}.{dataset_id}.{table_name}"

        print(f"Uploading {file_path.name} to {table_id}...")

        with open(file_path, "rb") as source_file:
            load_job = client.load_table_from_file(
                source_file, table_id, job_config=job_config
            )

        # Wait for the upload to finish
        load_job.result()
        print(f"Loaded {load_job.output_rows} rows.")

    print("All files processed successfully!")

local_path = '/home/ribishnu/code/bishnupaudel/data-engineering-challenges/final_project/open_university_data'
dataset_id = 'open_university_dbt'

load_to_bigquery(local_path=local_path, dataset_id=dataset_id)
