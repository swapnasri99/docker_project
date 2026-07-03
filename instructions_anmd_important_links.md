
install docker dekstop - first in windows


PS C:\Users\swapn> docker --version
Docker version 29.5.3, build d1c06ef
PS C:\Users\swapn>

go to hub.docker.com - search for python and get this url from tags and run this in terminal !

docker run -it python:3.12 python

-- “Docker, start a Python container and let me use it interactively like a terminal.” we install this because this goes into the container and doesnot need to be on ur machine --

you can also download any older versions of python u have into the docker -- 

docker run -it node ( it here means interactive terminal )  for install node js 

"""
PS C:\Users\swapn> docker run -it node
Unable to find image 'node:latest' locally
latest: Pulling from library/node
a90a67095ead: Pull complete
0b8a6fde6967: Pull complete
a47ef1569bfb: Pull complete
4d9ca9dbb25d: Download complete
5b6d9b49d179: Download complete
Digest: sha256:b46a10d964ad15136ebdf9012142131481caa0697d7a4d4eafe4bbabd818f876
Status: Downloaded newer image for node:latest
Welcome to Node.js v26.4.0.
Type ".help" for more information. """ 


DockerFile - a place to declare what image we want to use and run

Run my first docker file --

        docker build -f Dockerfile -t pyapp .

Create an image (docker build)- use the file named Dockerfile --  Give the image name or tag called pyapp and . Use the currrent folder as the project/build context(means use the files in current folder)

Terminology alert -- Docker file is the instructions recepie- image is ready pacakge created from docker file - and container is the runnning app from the image.

#publish on Dockerhub - for that 
we need to first login into our docker acc and then docker push image_name(pyapp in this case)

"worked commands for me for pushing my image onto my docker acc"

docker tag pyapp:latest geekbird1/pyapp:latest
docker push geekbird1/pyapp:latest


----------------------------------------------------------------------------------
Accessing Python WEb Servers in Docker part -

If we want to run the python on our local server -

------------------------------
yaml file  - 

YAML is just a file format used to write configuration/settings in a readable way.
YAML = settings file format. Docker Compose = Docker setup ni file lo save chesi run cheyyadam. Services = run cheyyalsina containers/apps.
Docker Compose use chestham because Docker commands ni oka file lo save chesi, one command tho run cheyyadaniki.

