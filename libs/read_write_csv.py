
import csv

def write_user_cridentials(file_name:str, username:str, password:str):
    with open(file_name, 'w', newline='') as csvfile:
        writer = csv.writer(csvfile, delimiter=',')
        writer.writerow([username, password])

def read_user_cridentials(file_name:str):
    with open(file_name, newline='') as csvfile:
        reader = csv.reader(csvfile, delimiter=',')
        return list(reader)[0]

# write_user_cridentials("data.csv", "lotfi", "hocini")
# a= read_user_cridentials("data.csv")
# print(a)
