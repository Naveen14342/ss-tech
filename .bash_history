clear
journalctl
ip addr show
clear
ip addr show
nmcli show
nmcli connection show
clear
nmcli con show
nmcli con show --active
nmcli device status
nmcli device show enX0
clear
nmcli device conncet show
nmcli device conncet eth0
nmcli device connect  eth0
cler
clear
dig google.com
sudo yum install dig
clear
lsblk
fsdisk
df -h
sudo -i
clear
sudo -i
clear
getenforce
sudo setenforce 0
getenforce
sudo setenforce 1
sestatus
ls -a
vim .bashrc
clear
visudo
sudo -i
clear
echo $PATH
clear
top
clear
ps aux
clear
ps aux
clear
htop
yum install htop
sudo yum install htop
ps -u root
clear
pid -15 4567
killpkill firefozpkill -u bob -15 4567
clear
top
clear
ps -ejh
ps -eo pid,etime,cmd
+
 lear
ps -ef
clear
ps -e0 pid,cmd,%cpu,%mem --sort=-%cpu
ps -eo pid,cmd,%cpu,%mem --sort=-%cpu
ps -eo pid,cmd,%cpu,%mem --sort=-%mem
clear
ps -aux
clear
tail ps -aux
ps -aux | tail
clear
ps -aux | head
ps -ef | head
clear
ps -auz
clear
ps -aux
clear
ps -ef
ps -eo %pid,cmd,%cpu,%mem --sort=-%mem
ps -eo pid,cmd,%cpu,%mem --sort=-%mem
ps 1
ps -aux
ps -eo stst
ps -eo stat
ps -eo user,pid,cmd,stat | grep 'z'
ps -eo user,pid,cmd,stat | grep 'r'
clear
ps -u root
clear
ps -aux | head
top
clear
vmstat
clear
journalctl -xe
clear
ip route
nmcli connection show
nmcli dev show
nmcli dev show  | grep DNS
clear
nslookup google.com
dig googel.com
yum insttall dig
sudo yum insttall dig
sudo yum inttall dig nslookup
sudo yum install dig nslookup
sudo yum install -y bind-utils
clear
nslookup google.com
sudo yum remove -y bind-utils
sudo yum clean all
sudo yum install -y bind-utils
nslookup google.com
clear
dig google.com
/etc/NetworkManager/NetworkManager.conf
sudo cat /etc/NetworkManager/NetworkManager.conf
clear
cd
cd /
cd
cd /etc
cd
watch -n 2 ip addr show eth0
ip addr show
watch -n 2 ip addr show enX0
clear
ping google.com -c 4
clear
sudo /usr/lib/firewlld/services
sdo cat  /usr/lib/firewlld/services
sudo cat  /usr/lib/firewlld/services
sudo cat  /usr/lib/firewalld/services
sudo cat  /usr/lib/firewalld/services/
clear
top
clear
free
clear
mkdir ss-industries-app
cd ss-industries-app
cat > pom.xml <<'EOF'
<project xmlns="http://maven.apache.org/POM/4.0.0">
  <modelVersion>4.0.0</modelVersion>

  <groupId>com.ssindustries</groupId>
  <artifactId>ss-industries-app</artifactId>
  <version>1.0.0</version>

  <parent>
    <groupId>org.springframework.boot</groupId>
    <artifactId>spring-boot-starter-parent</artifactId>
    <version>3.2.1</version>
  </parent>

  <dependencies>
    <dependency>
      <groupId>org.springframework.boot</groupId>
      <artifactId>spring-boot-starter-web</artifactId>
    </dependency>

    <dependency>
      <groupId>org.springframework.boot</groupId>
      <artifactId>spring-boot-starter-security</artifactId>
    </dependency>

    <dependency>
      <groupId>org.springframework.boot</groupId>
      <artifactId>spring-boot-starter-thymeleaf</artifactId>
    </dependency>
  </dependencies>

  <properties>
    <java.version>17</java.version>
  </properties>
</project>
EOF

cat pom.xml 
clear
mkdir -p src/main/java/com/ssindustries/app/{controller,config}
cat > src/main/java/com/ssindustries/app/SsIndustriesApplication.java <<'EOF'
package com.ssindustries.app;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@SpringBootApplication
public class SsIndustriesApplication {

    public static void main(String[] args) {
        SpringApplication.run(SsIndustriesApplication.class, args);
    }
}
EOF

cat > src/main/java/com/ssindustries/app/config/SecurityConfig.java <<'EOF'
package com.ssindustries.app.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.core.userdetails.User;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.provisioning.InMemoryUserDetailsManager;
import org.springframework.security.web.SecurityFilterChain;

@Configuration
public class SecurityConfig {

    @Bean
    public SecurityFilterChain filterChain(HttpSecurity http) throws Exception {
        http
          .authorizeHttpRequests(auth -> auth
              .requestMatchers("/login").permitAll()
              .anyRequest().authenticated()
          )
          .formLogin(form -> form
              .loginPage("/login")
              .defaultSuccessUrl("/welcome", true)
              .permitAll()
          )
          .logout(logout -> logout.permitAll());

        return http.build();
    }

    @Bean
    public InMemoryUserDetailsManager userDetailsService() {
        UserDetails user = User.withDefaultPasswordEncoder()
                .username("admin")
                .password("admin123")
                .roles("USER")
                .build();

        return new InMemoryUserDetailsManager(user);
    }
}
EOF

cat > src/main/java/com/ssindustries/app/controller/HomeController.java <<'EOF'
package com.ssindustries.app.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import java.security.Principal;

@Controller
public class HomeController {

    @GetMapping("/login")
    public String login() {
        return "login";
    }

    @GetMapping("/welcome")
    public String welcome(Model model, Principal principal) {
        model.addAttribute("username", principal.getName());
        return "welcome";
    }
}
EOF

mkdir -p src/main/resources/templates
cat > src/main/resources/templates/login.html <<'EOF'
<!DOCTYPE html>
<html>
<head>
    <title>SS Industries Login</title>
</head>
<body>
<h2>Login to SS Industries</h2>
<form method="post" action="/login">
    Username: <input type="text" name="username"/><br/><br/>
    Password: <input type="password" name="password"/><br/><br/>
    <button type="submit">Login</button>
</form>
</body>
</html>
EOF

cat > src/main/resources/templates/welcome.html <<'EOF'
<!DOCTYPE html>
<html xmlns:th="http://www.thymeleaf.org">
<head>
    <title>Welcome</title>
</head>
<body>
<h1>Welcome to SS Industries</h1>
<p>Logged in as: <b th:text="${username}"></b></p>
</body>
</html>
EOF

mkdir -p src/main/resources/templates
cat > src/main/resources/templates/login.html <<'EOF'
<!DOCTYPE html>
<html>
<head>
    <title>SS Industries Login</title>
</head>
<body>
<h2>Login to SS Industries</h2>
<form method="post" action="/login">
    Username: <input type="text" name="username"/><br/><br/>
    Password: <input type="password" name="password"/><br/><br/>
    <button type="submit">Login</button>
</form>
</body>
</html>
EOF

ls
cd src/
ls
cd main
ls
cd resources/
ls
cd .
cd java
cd ..
cd java/
ls
cd com
ls
cd ..
cd resources/
cd templates/
ls
cd ..
mvn spring-boot:run
sudo dnf install mvn
sudo dnf search maven
sudo dnf install maven -y
mvn spring-boot:run
cd ..

cd templates/
ls
mvn spring-boot:run
ls
cd ss-industries-app/
cd src/
cd main/
ls
cd java/
ls
cd com/
ls
cd ssindustries/
ls
cd app/
ls
cd config/
ls
vim SecurityConfig.java 
mvn spring-boot:run
cd
cd ss-industries-app/
ls
mvn spring-boot:run
c.s.app.SsIndustriesApplication
ls
cd src
ls
cd main/
ls
cd java/
ls
cd
cd ss-industries-app/src/main/java/com/
ls
cd ssindustries/
ls
cd app/
ls
cd con
cd config/
ls
cd SecurityConfig.java 
pwd
ls
vim SecurityConfig.java 
clear
nano ../SsIndustriesApplication.java
vim ../SsIndustriesApplication.java
mvn clean package
java -jar target/*.jar
cd 
cd ss-industries-app/
ls
mvn clean package
java -jar target/*.jar
✅ SecurityConfig LOADED
clear
ps -ef
clear
ps -ef | grep java
ss -tulnp | grep 8080
ss -tulnp
ls
mvn clean package
java -jar target/*.jar
clear
vim pom.xml 
mvn clean package
jar tf target/ss-industries-app-1.0.0.jar | grep BOOT-INF
java -jar target/ss-industries-app-1.0.0.jar
clear
ls
cd src/
ls
cd main/
ls
cd resources/
ls
cd templates/
ls
pwd
ls
curl -I http://localhost:8080/
cd.
cd 
cd ss-industries-app/
curl -I http://localhost:8080/
ps -ef | grep java
ss -tulnp | grep 8080
ps -ef | grep java
cd ~/ss-industries-app
java -jar target/ss-industries-app-1.0.0.jar
clear
ps -ef | grep java
ss tulp | grep 8080
ss -tulp | grep 8080
cd ss-industries-app/
ls
cd src/main/resources/
vim application.properties
kill 4183
ps -ef |grep java
cd 
cd ss-industries-app/
java -jar target/ss-industries-app-1.0.0.jar
clear
cd ss-industries-app/
ps -ef
clear
ps -ef | grep java
ss -tulp | grep 8080
cd ~/ss-industries-app
ls target/
java -jar target/ss-industries-app-1.0.0.jar
clear
ps -ef | grep java
ss -tulpn | grep8080
ss -tulpn | grep 8080
ps -ef | grep java
nohup mvn spring-boot:run > app.log 2>&1 &
tail -f app.log
cd ss-industries-app/
nohup mvn spring-boot:run > app.log 2>&1 &
tail -f app.log
ps -ef | grep java
clear
ss -tulp | grep 8080
ps aux | grep java
cd /home/ec2-user/ss-industries-app/src/main/resources/templates
ls
cd
cd ss-industries-app
ls
cd src/main/java/
ls
cd com/
ls
cd ssindustries/
ls
cd app/
ls
cd con
cat controller/
cd controller/
ls
cat HomeController.java 
cd ..
ls
catS
cat SsIndustriesApplication.java 
cd /home/ec2-user/ss-industries-app/src/main/resources/templates
ls
cd
cd ss-industries-app/
ls
cd src/
ls
cd main/
ls
cd java/
ls
cd com/
ls
cd ssindustries/
ls
cd app/
ls
cd controller/
ls
vim HomeController.java 
sudo -i
clear
ls -l
ls -a
cd ss-industries-app/
ls
ps -ef | grep java
nohup java -jar target/ss-industries-app-1.0.0.jar > app.log 2>&1 &
tail -f app.log
clear
ps -ef | grep java
ss -tulpn | grep 8080
wget
sudo yum install wget
clear
sudo mdir -p /certs
sudo mkdir -p /certs
cd /certs/
sudo wget https://truststore.pki.rds.amazonaws.com/global/global-bundle.pem
ls
sudo chmod 644 global-bundle.pem 
mysql -h myapp-rds.ccl6w8gesyv1.us-east-1.rds.amazonaws.com -P 3306 -u admin -p --ssl-verify-server-cert  --ssl-ca=/certs/global-bundle.pem mysql
sudo yum install mysql
sudo dnf install -y mariadb
mysql -h myapp-rds.ccl6w8gesyv1.us-east-1.rds.amazonaws.com -P 3306 -u admin -p --ssl-verify-server-cert  --ssl-ca=/certs/global-bundle.pem mysql
clear
mysql -h myapp-rds.ccl6w8gesyv1.us-east-1.rds.amazonaws.com -P 3306 -u admin -p --ssl-verify-server-cert  --ssl-ca=/certs/global-bundle.pem mysql
clear
mysql -h myapp-rds.ccl6w8gesyv1.us-east-1.rds.amazonaws.com -P 3306 -u admin -p --ssl-verify-server-cert  --ssl-ca=/certs/global-bundle.pem mysql
clear
mysql -h myapp-rds.ccl6w8gesyv1.us-east-1.rds.amazonaws.com -u ssapp -p --ssl-ca=/certs/global-bundle.pem ss_industries
cd ..
ls
cd
cd ss-industries-app/
ls
cd src/main/resources/
ls
cat application.properties 
vim application.properties 
cd templates/
ls
cat welcome.html 
vim welcome.html 
clear
ls
cd.
cd
cd ss-industries-app/
ls
cd src/
ls
cd main/
ls
cd resources/
ls
cd ..
cd java/
ls
cd com/
ls
cd ssindustries/
ls
cd app/
ls
cd con
cd config/
ls
cat se
cd SecurityConfig.java 
clear
cat SecurityConfig.java 
cd 
clear
cd ss-industries-app/src/main/resources/
ls
cd templates/
ls
cd ..
mkdir -p static/css
ls
cd static/css/
vim style.css
cd ..
ls
cd templates/
ls
cd 
clear
ls
cd ss-industries-app/
cd src/main/
ls
cd java/
ls
cd com/
ls
cd ssindustries/
ls
cd app/
ls
cd config/
ls
cat SecurityConfig.java 
vim SecurityConfig.java 
clear
cd
ps -ef | grep java
nohup java -jar target/ss-industries-app-1.0.0.jar > app.log 2>&1 &
ps -ef | grep java
tail -f app.log 
find ~ -name "ss-industries-app-1.0.0.jar"
cd ss-industries-app/
nohup java -jar target/ss-industries-app-1.0.0.jar > app.log 2>&1 &
ps -ef | grep java
tail -f app.log 
sudo lsof -i :8080
ss -tulpn | grep 8080 
kill 1315
nohup java -jar target/ss-industries-app-1.0.0.jar > app.log 2>&1 &
ps -ef | grep java
ss -tulpn | grep 8080
clear
tail -f app.log 
cd src/main/java/com/ssindustries/
ls
cd app/
ls
cd con
cd controller/
ls
cat HomeController.java 
cd ..
ls
cd
cd ss-industries-app/
cd src/
ls
cd main/
ls
cd resources/
ls
cd templates/
ls
cat welcome.html 
vim welcome.html 
cd 
cd ss-industries-app/
clear
mvn clean package
clear
ps -ef | grep java
pkill -f java
ps -ef | grep java
nohup java -jar target/ss-industries-app-1.0.0.jar > app.log 2>&1 &
tail -f app.log 
cd 
clear
mysql -h myapp-rds.ccl6w8gesyv1.us-east-1.rds.amazonaws.com -P 3306 -u ssapp -p --ssl-verify-server-cert  --ssl-ca=/certs/global-bundle.pem mysql
StrongPassword@123
mysql -h myapp-rds.ccl6w8gesyv1.us-east-1.rds.amazonaws.com -P 3306 -u ssapp -p --ssl-verify-server-cert  --ssl-ca=/certs/global-bundle.pem mysql
ls
cd ss-industries-app/
ls
cd /
ls
cd certs
ls
mysql -h myapp-rds.ccl6w8gesyv1.us-east-1.rds.amazonaws.com -P 3306 -u ssapp -p --ssl-verify-server-cert  --ssl-ca=/certs/global-bundle.pem mysql
StrongPassword@123
mysql -h myapp-rds.ccl6w8gesyv1.us-east-1.rds.amazonaws.com -P 3306 -u ssapp -p --ssl-verify-server-cert  --ssl-ca=/certs/global-bundle.pem mysql
clear
mysql -h myapp-rds.ccl6w8gesyv1.us-east-1.rds.amazonaws.com -P 3306 -u admin -p --ssl-verify-server-cert  --ssl-ca=/certs/global-bundle.pem mysql
cd 
clear
cd ss-industries-app/
cat pom.xml 
clear
vim pom.xml 
ls
cd ss-industries-app/
ls
mkdir -p app/entity
cd app/entity/
vim UserEntity.java
cat UserEntity.java 
cd
clear
ls
cd ss-industries-app/
ls
cd src
ls
cd mai
cd main/
ls
cd java/
ls
cd com/
ls
cd ssindustries/
ls
cd app/
ls
cd con
cd config/
ls
cd ..
cd con
cd controller/
ls
cd src
cd src/
cd 
cd ss-industries-app/src/main/resources/
ls
vim application.properties 
cat application.properties 
cd
cd ss
cd ss-industries-app/
clear
mvn clean package
java -jar target/ss-industries-app-1.0.0.jar
pkill -f java
ps -ef | grep java
java -jar target/ss-industries-app-1.0.0.jar
clear
ps -ef | grep java
java -jar target/ss-industries-app-1.0.0.jar > /dev/null 2>&1 &
ps -ef | grep java
ss -tulpn | grep java
la
ls
cd 
ls
cd /
ls
cd certs/
ls
mysql -h myapp-rds.ccl6w8gesyv1.us-east-1.rds.amazonaws.com -P 3306 -u admin  --ssl-verify-server-cert  --ssl-ca=/certs/global-bundle.pem mysql
mysql -h myapp-rds.ccl6w8gesyv1.us-east-1.rds.amazonaws.com       -P 3306       -u admin       -p       --ssl-ca=/certs/global-bundle.pem ss_industries
cd
cd ss-industries-app/
cat pom.xml 
vim pom.xml 
cd ss-industries-app/
mvn clean package
nohup java -jar target/ss-industries-app-1.0.0.jar > app.log 2>&1 &
tailf -f app.log
tail -f app.log
cd 
clear
cd /certs/
mysql -h myapp-rds.ccl6w8gesyv1.us-east-1.rds.amazonaws.com -P 3306 -u ssapp -p --ssl-verify-server-cert  --ssl-ca=/certs/global-bundle.pem mysql
mysql -h myapp-rds.ccl6w8gesyv1.us-east-1.rds.amazonaws.com -P 3306 -u ssapp -p 'StrongPassword@123' --ssl-verify-server-cert  --ssl-ca=/certs/global-bundle.pem mysql
mysql -h myapp-rds.ccl6w8gesyv1.us-east-1.rds.amazonaws.com -P 3306 -u admin -p --ssl-verify-server-cert  --ssl-ca=/certs/global-bundle.pem mysql
cd 
cd ss-industries-app/
tail -n 100 logs OR console output
tail -n 100 logs
