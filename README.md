# Student Registration and Performance Analytics

# &#x20;

# Introduction \& Goals



This project aims to provide solutions on how to improve student performance by tailoring courses based on student category by region and age group. It also aims to provide a targeted campaigns to increase number of student registration by knowing the student original registration region and age groups.

This projects utilized tools like python for data extraction and loading, Data build too (dbt) for developing staging, intermediate and marts data models. Docker is used for automation of the pipeline. Google cloud storage and BIG Query are used for raw data storage and facilitation of data building using dbt.

Overall, the project provides data based solutions for tailoring courses to each category of student as well as to develop targeted campaigns.



# Contents

* [The Data Set](#the-data-set)
* [Used Tools](#used-tools)

  * [Connect](#connect)
  * [Processing](#processing)
  * [Storage](#storage)
  * [Visualization](#visualization)
* [Pipelines](#pipelines)
* [Storing Data Stream](#storing-data-stream)
* [Processing Data Stream](#processing-data-stream)
* [Conclusion](#conclusion)
* [Follow Me On](#follow-me-on)
* [Appendix](#appendix)



# The Data Set

The data is taken from Open University which is a online learning platform. Data were presented in csv format. These data were choosen so I can generate different data models to provide solutions to the purposed project. Data were already cleaned and not much transformation is needed to develop into require models. However, the data were presented in silos so challenge was develop right modeling strategy to provide solutions

# Used Tools

Following tools are used

Python: It is used for data extraction and loading. It is easier to write in python and files were small in size so python handles very easily

Data Build Tool: the data pipeline is designed as ELT so that we can create a semantic layer so can be used business name in the marts. It helps to follow data lineage and nicely incorporate into BIG Query for this purpose. I used dbt core which is free version too.

Cloud technology

Google cloud storage: it is cheaper and can be easily stored csv files using python

BIG Query: this is need to connect with dbt to develop data models as well as sql can be used to directly query the data



This is the flow of ELT pipeline

open university(url) ---> python ---> Extract ---> python ---> load ---> GCS and BI Query ---> DBT ---> staging ---> intermediate ---> marts ---> Power BI ---> Dashboard



## Connect

Docker is used to package everything in one and deployed to Google cloud storage and Big Query



## Processing

Python is used for download and load process and rest of the data processing is done inside BIG Query using DBT with a VM instance. This 

# Conclusion



* ELT pipeline is successfully run
* During the project, I learned how to design a ELT pipelines and how to use right tools to run and maintain the pipeline. I also learned about docket to automate the pipeline and dbt to build the different models and building dashboard using Power BI
* The project finds the solution based on student performance metrics 
* The biggest challenge is to choose the pipeline and fit every tools and technology in the right place

# Follow Me On

https://www.linkedin.com/in/bishnu-paudel/Appendix



