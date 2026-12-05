import mysql.connector

def get_database_connection():

    connection = mysql.connector.connect(

       host ="gateway01.ap-southeast-1.prod.aws.tidbcloud.com",
        user = "3kYgt8QFJ5LFxLd.root",
        password = "er5vuXOJVvirHFht",
        database = "student_task_manager",
        port = 4000
    )

    return connection 