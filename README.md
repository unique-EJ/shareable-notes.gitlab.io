# Shared wiki website - site isolated from changes -- glove-box and gloves tool 🧤📫

I think that because this project is to be public, the way to have it work  
is to make the automatic work give isolated, minimal control to the input  
that changes data in the website wiki of useful & functional quotations from people.

One thing to use in scripts is content check-sums (SHA) to know contents have NOT changed.

Continuous Integration and Continuous Delivery or Continuous Deployment (CI/CD) variables - 
hidden secure password values - are something to use but not in this project because I'd like to build this 
to be public, open to change and try to have security by system design (secure-by-design) has much more value
than secure by relying on obscurity (secrecy) as hidden access values could be misused if an attacker finds them,
then more work would be done after to change the system, to remove or stop flawed code that was used maliciously.

The plan is to use access control rights to the isolated content, from the security concept  
of capability based security, to allow minimal capability to change data through the "glove-box"  
gloves tool jobs interface... and to have in the "glove-box" isolated access repository,  
a register file of unique capabilities, with a CI/CD configuration file to run automatic pipeline jobs  
that change the repository data ("inside glove") and an automatic pipeline trigger to do the pipeline  
if the wiki website code calls the web API from GitLab.

So, the main idea is structured with...
 - a public group of all the project storage repositories to make a 
   "text wiki website authenticated with a glove-box design to change the site" 🧤📫
 - "within the glove", a CI/CD configuration code file to run an automatic job when GitLab's API gets a (job request) 
   call from this website - triggers help: https://gitlab.com/help/ci/triggers/_index.md
 - "within the glove box", a script of job code in the CI/CD repository, to change the isolated website data, 
   this would use a register of unique job requests to have more secure access control and use job variables sent to 
   the request
 - code with JavaScript and/or Web-Assembly, to show a little wiki website with built-in editor, this calls to GitLab's CI/CD 
   repository task pipeline trigger, an Application Programming Interface on the Internet authenticated by token text, 
   to change the site data by access to the API from in the website code - this is the 
   "glove-box automatic Internet-controlled machinery and outside glove"
 - a "glove-box repository of new data input and access history" to put new request data inside - because the history
   of web API access would be something to keep to help with security.
 - a site repository "isolated from changes" with the site data sources, I think keeping this the same 
   place (project repository) as the job code is put in because this for now would be a little project.

## License Notice

The Source Code Form (of this project work) is subject to the terms of the Mozilla Public License, version 2.0, or subsequent versions.

The MPL-2.0 licensed Covered Software in the Source Code Form 

is "Incompatible With Secondary Licenses" (to NOT distribute this Covered Software
under the terms of such licenses of a Larger Work),
 
as defined by the Mozilla Public License, version 2.0.
