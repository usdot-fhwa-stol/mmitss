# CARMA Time Library Deployment Note

This document records the deployment and testing details of CARMA Time Library. It follows the README.md in the root directory.


### Install library

We install CARMA Time Library via `apt` first.

**Prerequisites**

- Ubuntu ( 20.04 focal )
- CMake 3.10
- Python 3


```shell
sudo apt-get update
sudo apt-get install -y ca-certificates curl
# Download the STOL APT public key from the shared actions repository.
sudo curl -fsSL https://raw.githubusercontent.com/usdot-fhwa-stol/actions/main/add-stol-apt-repository/stol-apt-repository.gpg \
    -o /usr/share/keyrings/stol-apt-repository.gpg &&
sudo chmod a+r /usr/share/keyrings/stol-apt-repository.gpg
# Get ubuntu distribution code name. All STOL APT debian packages are pushed to S3 bucket based on distribution codename.
. /etc/lsb-release
# add the STOL APT repository, use sudo to avoid permission deny
echo "deb [signed-by=/usr/share/keyrings/stol-apt-repository.gpg] https://s3.amazonaws.com/stol-apt-repository ${DISTRIB_CODENAME} main" | sudo tee /etc/apt/sources.list.d/stol-apt-repository.list > /dev/null
sudo apt update
sudo apt install carma-clock-1
```

The steps above add the relevant STOL apt repository for pulling the correct Debian package.

### Clone the repo and open it in dev container

Install dev container extension in VS Code. Do this step in VS Code.


### Install Python bindings for CARMA Time Lib
We install Python binding locally with the following steps

Install the VS Code dev container extension and re-open the repo in a container

In the container terminal, run the following

```shell
./install_dependencies.sh
cmake -Bbuild -DBUILD_PYTHON_BINDINGS=ON .
cmake --build build
```

After building, you will see if the installation passes tests. 

#### Add user to docker group

If you encounter repeated permission issues when running docker commands add the current user to the docker group with the following commands

```shell
# check docker status
sudo systemctl status docker

# if not active, start it
sudo systemctl start docker

# add user
sudo usermod -aG docker $USER 

# restart your computer
```
