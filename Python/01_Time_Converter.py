# Given number of minutes, convert it into human readable form.
# Example :
# 130 becomes “2 hrs 10 minutes”
# 110 becomes “1hr 50minutes”

def convert_minutes(minutes):
    hours = minutes // 60
    remaining = minutes % 60
    if hours == 1:
        return f"{hours} hr {remaining} minutes"
    else:
        return f"{hours} hrs {remaining} minutes"

minutes=int(input("Enter the number of minutes: "))
print(convert_minutes(minutes))

# Test
# print(convert_minutes(130))  # 2 hrs 10 minutes
# print(convert_minutes(110))  # 1 hr 50 minutes