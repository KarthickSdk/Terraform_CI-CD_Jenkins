import boto3

ec2 = boto3.client('ec2')

response = ec2.describe_instances(
    Filters=[
        {
            'Name': 'instance-state-name',
            'Values': ['running']
        }
    ]
)

instance_ids = []
ami = []

for reservation in response['Reservations']:
    for instance in reservation['Instances']:
        instance_ids.append(instance['InstanceId'])

for reservation in response['Reservations']:
    for instance in reservation['Instances']:
        ami.append(instance['ImageId'])

print(instance_ids)
print(ami)

for idx,id in enumerate(instance_ids):
    print(f"terraform import aws_instance.ec2_{idx} {id}")
