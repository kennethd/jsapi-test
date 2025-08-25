# jsapi-test

This package provides tested reference implementations of a few popular node.js
API servers, and some basic tooling for making performance comparisons between them.

Why? It's been a long time since I geeked out on this stuff, and it's overdue.



## docker setup

The docker setup is a little convoluted with `supervisor` acting as the init
process monitoring `nginx` & backend node servers under test.

The intention is to simplify container creation and maintenance, and expected
usage is to run tests against only one server at a time.

A docker volume, `jsapi-test-data`, is created for outputs which may be used
for comparisons between configurations.


## quick intro to rake

Because it's not that commonly used in the node world, and there are so many 
similar projects, here's a 30-second intro to `rake` and why I chose to use it.

I have been automating web app builds and deploys and data migration processes
for 25 years, from `bash`+`tar` to gnu `make` to `fabric`, etc.  I really
love the low barrier-to-entry of `ruby` for teammates, while retaining
`make`'s powerful composability of Tasks via dependencies.

One of my favorite things about Rake is the transparency of what it is doing,
I very much prefer my team to know how to interact with project components
from the command line, and `rakelib` provides a valuable reference while
reinforcing that knowledge each time you run it by echoing commands it is
running back to you.

Also, as someone who switches between projects frequently, the built-in menu
of tasks is fantastic for remembering the workflow of a specific project, and
maximizing the amount of projects using the same interface, even if not the
same implementation is huge for efficiency, at least I find it to be for my
personal projects which span years of evolving preferences (it probably
doesn't scale to "enterprise" well, but neither do I).


## quirks

  * No AI assistance has been used in this project.  I don't generally care
    what tools a contributor uses on the other side of a PR, but because one
    reason I put this together is as a resume aid, I want to emphasize that
    this is my code.

