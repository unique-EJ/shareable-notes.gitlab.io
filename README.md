# READ-ME for a Shared wiki website, isolated from changes -- glove-box and gloves tool 🧤📫

This is a technical security-focused design describing a website of "useful and functional" pieces of writing from people - quotations of text or speech; and short notes from people.

## The main idea

A "text quote wiki" (collaborative, short content pages) website authenticated with a "glove-box"-style  
🧤📫 security system (and other editing rules) to limit changes to the useful & functional site quotes.

> A _glovebox_ (or _glove box_) is a sealed container that is designed to allow one to manipulate objects
> where a separate atmosphere is desired. Built into the sides of the glovebox are gloves arranged
> in such a way that the user can place their hands into the gloves and perform tasks inside the box
> without breaking containment. Part or all of the box is usually transparent to allow the user to see
> what is being manipulated [without compromising the secure environment].

 -- Wikipedia contributors, 'Glovebox', Wikipedia, The Free Encyclopedia, 13 May 2025, 16:25 UTC,
 <https://en.wikipedia.org/w/index.php?title=Glovebox&oldid=1290245756> (accessed 17 May 2025)

## Implementation - a way to have the idea work

I would structure the project to have...  
 - the "glove-box machine", a [public group](https://gitlab.com/glove-box-design-isolated-content-text-wiki)
   of all the project storage repositories
   - a repository with the site data sources ("inside isolated glove-box"), I think keeping this ~~the same place~~  
     in a different place (project repository)~~&nbsp;as~~ to the job code ~~is put in because this for now would be a little project.~~;
   - a repository of "new data input and access history" to put new request data inside - because the history
    of web access would be something to keep to help with security - it could be the same as the site data repository;
 - the "glove-box automatic Internet-controlled machinery" and "outside of the gloves" -  
   code, with JavaScript and/or Web-Assembly, to show a little wiki website with built-in editor,  
   this calls to GitLab's CI/CD (repository tasks instruction script) pipeline through a CI/CD trigger  
   _(this is an Application Programming Interface accessed on the Internet, authenticated by token text)_,  
   to let the source of isolated site content data be changed from within the website code if it calls the API;
 - "within the glove", a task script in the repository that has the CI/CD jobs with configuration file,  
   to run some automatic job pipeline(s) when that GitLab API gets a job request trigger call from the website  
   _( triggers help documentation: https://docs.gitlab.com/ci/triggers/ )_, that job or jobs would use  
   job variables sent to the request to have control over the trigger access, with  
   a register file of unique job request types - minimal access control capabilities (rights) to the isolated  
   site content, from the security concept of capability based security - an example is on Wikipedia;
 - "within the glove box", automatic job code to change the data.

I think that because this project is to be public, to make it secure it would:  
 - have the automatic work give isolated, minimal control to the input that changes data in the website;
 - maybe use content check-sums _(SHA)_ in scripts to know other contents have NOT changed.

CI/CD (_Continuous Integration and Continuous Delivery or Continuous Deployment_) variables,  
hidden password values, are something to use - but _not in this project_ because I'd like to build this 
to be public, open to change and try to have security by system design ([_"secure-by-design"_](https://en.m.wikipedia.org/wiki/Secure_by_design)).

This has much more value than _secure-by-_ (relying on) _obscurity_ (secrecy) as hidden access values could be misused  
if an attacker finds them, then more work would be done after to change the system, to remove or stop flawed code  
that was used maliciously.

So that is the long-term continuing project.

## License Notice

The Source Code Form (of this project work) is subject to the terms of the Mozilla Public License, version 2.0, or subsequent versions.

The MPL-2.0 licensed Covered Software in the Source Code Form,

is "Incompatible With Secondary Licenses" (to NOT distribute this Covered Software
under the terms of such licenses of a Larger Work),
 
as defined by the Mozilla Public License, version 2.0.
