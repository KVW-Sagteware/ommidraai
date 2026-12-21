# Ommidraai
---

## Linux (Debian)

### Setup

#### Requirements

* git
* docker

#### 1. Install Dependencies
##### Install apt packages
```bash
sudo apt update && sudo apt upgrade -y
sudo apt install git curl
```
##### Install Docker
```bash
curl -fsSL https://get.docker.com | sudo sh
sudo systemctlenable --now docker
sudo usermod -aG docker "$USER"
```
Log out then log back in.

#### 2. Download the project
```bash
git clone https://github.com/BroerSakki/ommidraai.git
cd ommidraai
```
#### 3. Configure OSRM
To add a region, add its [OpenStreetMaps](https://download.geofabrik.de/) URL to the osrm/maps.txt file.
#### 4. Set up environment variables
```bash
cp backend/.env.example backend/.env
```
Edit backend/.env - Recommended, but technically optional
#### 5. Set up database through alembic
```bash
docker compose -f docker-compose.yml -f docker-compose.linux.dev.yml up -d --build
docker compose exec backend alembic upgrade head
docker compose down
```
#### 6. Start the program
```bash
docker compose up -d
```
---

## Windows

### Setup

### Requirements

Before installing the application, make sure you have:

* Windows 10 or Windows 11
* Git
* Docker Desktop

### 1. Install Git

Download and install Git for Windows from the official website:

[Git for Windows](https://git-scm.com/download/win)

The default installation options are suitable for this project.

You can verify that Git was installed by opening **PowerShell** and running:

```powershell
git --version
```

### 2. Install Docker Desktop

Download and install Docker Desktop:

[Docker Desktop for Windows](https://www.docker.com/products/docker-desktop/)

During installation, use the **WSL 2** backend when prompted.

After installation, start Docker Desktop and wait until Docker reports that it is running.

You can verify the installation from PowerShell:

```powershell
docker --version
docker compose version
```

### 3. Download the project

Open **PowerShell** and clone the repository:

```powershell
git clone https://github.com/BroerSakki/ommidraai.git
cd ommidraai
```

### 4. Configure map data downloads in osrm/maps.txt

In osrm/maps.txt add desired map downloads url's from geofabrik (Url's will automatically be downloaded once the application starts)

### 5. Start the application

From the project directory, run:

```powershell
docker compose up -d --build
```

Docker will download the required images, build the application containers, and start the services.

### 5. Access the application

Once the containers have started, open the application in your web browser:

```text
http://localhost:3000
```

### Stopping the application

To stop the application without removing the containers:

```powershell
docker compose stop
```

To stop and remove the containers:

```powershell
docker compose down
```

To start the application again:

```powershell
docker compose up -d
```


