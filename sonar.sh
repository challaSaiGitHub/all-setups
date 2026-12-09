#! /bin/bash
#Launch an instance with 9000 and t2.medium
cd /opt/
wget https://binaries.sonarsource.com/Distribution/sonarqube/sonarqube-8.9.6.50800.zip
unzip sonarqube-8.9.6.50800.zip
yum install java-17-amazon-corretto -y
useradd sonar
chown sonar:sonar sonarqube-8.9.6.50800 -R
chmod 777 sonarqube-8.9.6.50800 -R
su - sonar


cd /opt/
wget https://binaries.sonarsource.com/Distribution/sonarqube/sonarqube-26.12.0.136340.zip
unzip sonarqube-26.12.0.136340.zip
dnf install java-21-amazon-corretto-devel -y
sysctl -w vm.max_map_count=524288
useradd sonar
chown sonar:sonar sonarqube-26.12.0.136340 -R
chmod 755 sonarqube-26.12.0.136340 -R
su - sonar

#run this on server manually
#sh /opt/sonarqube-8.9.6.50800/bin/linux/sonar.sh start
#echo "user=admin & password=admin"
