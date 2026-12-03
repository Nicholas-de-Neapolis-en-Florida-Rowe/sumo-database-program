**PREREQUISITES**



1. Download and install **Java JDK 21** from:

https://adoptium.net/temurin/releases/?version=21

Make sure Java is added to your system PATH.

Verify the installation by running:
java -version
javac -version



2. Download **Apache Maven** from:
https://maven.apache.org/download.cgi

Download the binary ZIP or TAR.GZ archive.

Extract the archive to a directory of your choice.

Add the bin directory inside the extracted Maven folder to your system PATH.

Make sure the JAVA_HOME environment variable points to your JDK installation.

Open a new terminal.

Verify the installation by running:
mvn -version





3. For the **Database Setup** follow the instructions provided in setup.txt to configure and populate PostgreSQL and Cassandra.


Parameter                PostgreSQL            Cassandra

Host                     localhost             localhost

Port                     5432                  9042

Database/Keyspace        sumodb                bouts

Username                 postgres              Not required

Datacenter               N/A                   datacenter1













**PostgreSQL PASSWORD**

For Windows(PowerShell):

$env:POSTGRES_PASSWORD = "your_password"



For Linux/macOS(Bash):

export POSTGRES_PASSWORD="your_password"



**COMPILE**

Open a terminal in the directory containing pom.xml and execute:

mvn clean compile







**RUN**

Execute:

mvn exec:java "-Dexec.mainClass=Main"


