# Jenkins Setting log

- Update Plugin Manager 
- Install plugin ( Whatever require )
	- Maven Integration
	- Pipeline: Declarative Agent API 
	- Publish Over SSH
	- SSH Agent
	- NodeJS 
	- Git Parameter
	- Gitlab
	- Pipeline Utility Steps
	- Jira
	- Docker API
	- Docker 
	- Jira Integration for Blue Ocean
	- Job Configuration History
	- Dashborad View
	- Build User vars
	- openJDK-native-plugin 
	- Overall/Manage permission enabler	
	- Role-based Authorization Strategy

```text
# Email Notification
# SMTP: technovage.io
# Port: 465
# Email: noc@technovage.io / ***
```

## User management
```text
|--- Group 
     | username | Full Name

|--- Admin (Default) | Full permission
     |- Admin | Admin
     |- nnou | Net NOU 
     |- dalin.ourn | Dalin OURN 

|--- DEV | Require permission
     |- praseth | Praseth SEANG 
     |- leanghorn | Leanghorn NGUON 
     |- povpiseth | PovPiseth PHAN

``` 
- Go on Manage Jenkins
```text
# Enable plugin "Role-based Authorization Strategy"
-> Plugin Manager -> Role-based Authorization Strategy
# Config "Role-based Strategy"
-> Configure Global Security -> Authorization -> Role-based Strategy
# Create Group 
-> Manage and Assign Roles -> Manage Roles 
   - Role to add : DEV (All roles can be selected)
# Create Users
-> Manage Users -> Create User
# Assign Role
-> Manage and Assign Roles -> Assign Roles

# NOTE: Currently Role-based Strategy is not workig 
# ERROR: User is missing the Overall/Read permission
# So I set all users into default admin group
```

## Credentials  
Jenkins will need to "git clone" the code from any repo, Gitlab, Github, Bitbucket, ...  
Jenkins also will need any connect to target server to deploy them that is credentials require   
- Go on Manage Jenkins 
```text
-> Manage Credentials -> Store -> Jenkins -> Global credentials (unrestricted) -> Add Credentials
```



