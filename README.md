# Shared wiki website - site isolated from changes -- glove-box and gloves tool
-- (text) wiki website authenticated with a glove-box design to change the site.

I think that because this project is to be public, the way to have it work  
is to make the automatic work give isolated, minimal control to the input  
that changes the website wiki page data.

One thing to use in scripts is content check-sums (SHA) to know contents have NOT changed.
Continuous Integration and Continuous Delivery or Continuous Deployment (CI/CD) hidden values
can help but I'd like to build this to be public and open to change.

The plan is to use access control rights to the isolated content, from the security concept of capability based security,
to allow minimal capability to change data through the "glove-box" gloves tool jobs interface...

and to have in the "glove-box" isolated access repository,
 - a register file of unique capabilities (`pipeline-api.json`)
 - a CI/CD configuration file to run automatic pipeline jobs that change the repository data ("inside glove")
 - an automatic pipeline trigger to do the pipeline if the website (Web-Assembly?) code calls the web API from GitLab - in CI/CD Settings - with job variables added to the request ("outside glove")

and use the "glove-box" data input repository to put the new data inside because the history of access would be something to keep.

CI/CD triggers help - https://gitlab.com/help/ci/triggers/_index.md

## License Notice

The Source Code Form (of this project work) is subject to the terms of the Mozilla Public License, version 2.0, or subsequent versions.

The MPL-2.0 licensed Covered Software in the Source Code Form 

is "Incompatible With Secondary Licenses" (to NOT distribute this Covered Software
under the terms of such licenses of a Larger Work),
 
as defined by the Mozilla Public License, version 2.0.
