import pandas as pd
import urllib.request
import os
import zipfile

url = 'https://archive.ics.uci.edu/static/public/349/open+university+learning+analytics+dataset.zip'
zip_path = '/home/ribishnu/code/bishnupaudel/data-engineering-challenges/final_project/open_university_data/open_university_data.zip'
extract_dir = '/home/ribishnu/code/bishnupaudel/data-engineering-challenges/final_project/open_university_data'

def download_and_extract_all(url, zip_path, extract_dir):
    """Downloads a ZIP file from the specified URL and extracts its contents to the specified directory.
    """
    print('Download Started ----')
    urllib.request.urlretrieve(url, zip_path)

    print('Download completed ----  '  )

    print('extraction started ----')
    with zipfile.ZipFile(zip_path, 'r') as zip:
        zip.extractall(extract_dir)

    print('list of files in the extracted directory ----')
    for file in os.listdir(extract_dir):
        print(file)
    os.remove(zip_path)


download_and_extract_all(url, zip_path, extract_dir)
