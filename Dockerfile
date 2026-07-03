# conditions for our docker container-- what image to use we declare it 

#FROM Image_name:latest
FROM python:latest


# docker build -f Dockerfile -t pyapp .
# docker run -it pyapp

#python -m http.server 8000 # this doesnot work because docker itself need the permission to run it on the local machnine
#so if we want to run on local machine we need our docker to recognize it actually!

# map local to 8000 container port 
#docker run -it -p 3000:8000 pyapp  


CMD ["python","-m","http.server","8000"] 

# what should run when container starts - CMD