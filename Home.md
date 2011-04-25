# The (Unofficial) Irssi Scripting Documentation Wiki

This wiki is primarily aimed at **scripting** information. If you are looking to
learn how to use Irssi, try the [[Usage|usage]] page.

<<<<<<< HEAD
* [[Overview|Home#Overview]]
* [[Where to Start|Home#Where_to_Start]]
* [[Theme Writing|Home#Theme_Writing]]
* [[Internals|Home#Internals]]
* [[Random Other Notes|notes]]
* [[Other Resources|Home#Other_Useful_Resources]]

<a name="Overview">
## Overview
</a>

It is intended to provide a more comprehensive listing and description of the
scripting capabilities of the
[[Irssi|http://irssi.org]][[img/external_link.png]] IRC Client than is currently
available elsewhere.  In theory, it should be editable by anyone with a github
account, and I encourage users to add further details where possible.  Please
read the [[Contributions]] page for details on how to add additional info.

<a name="Where_to_Start">
## Where to Start
</a>

### Diving In

Currently, the best place to get started is by reading the [[Guide]] page, which
covers a lot of the basics of Irssi scripting with plenty of helpful examples.

### API Documents

Those looking for the API may with start with the [[Irssi]] article, whose
namespace contains much of the scripting API, and has links to nearly all
of the other objects it refers to.

Another useful starting point is the [[Class Index|classindex]], or
[[Main Index|index]].

<a name="Theme_Writing">
## Theme Writing
</a>

* [[Theme Howto|theme_howto]]
* [[Irssi::UI::Theme|theme]] - The class documentation for theme-related functions
* [[Formats|formats]]
* [[User Interface Overview|UIOverview]] - A more in-depth look at how themes
  are built and rendered.

<a name="Internals">
## Internals
</a>

For those who are looking for documentation on [[Signals]], an annotated list is
available, or the full [[automatically extracted list|all_signals]] if you're
feeling brave.

A complete [[index]] is also available, although it must be generated off-site, 
and may not be 100% up to date.

### Going Deeper
=======
## Overview

It is intended to provide a more comprehensive listing and description of the
scripting capabilities of the [Irssi](http://irssi.org)[[external_link.png]] IRC
Client than is currently available elsewhere.  In theory, it should be editable
by anyone with a github account, and I encourage users to add further details
where possible.  Please read the [[Contributions]] page for details on how to
add additional info.

## Where to Start

Currently, the best place to get started is by reading the [[Guide]] page, or
beginning with the [[Irssi]] article which contains much of the scripting
functionality and links to other items.

For those who are looking for documentation on [[Signals]], an annotated list is
available, or the full [[automatically extracted list|all_signals]] if you're
feeling brave.

Anyone interested in hacking on the Irssi internals themselves, or looking to
write a loadable [[Module]] rather than just a script, should have a look at the
[[Internals]] page.
>>>>>>> fa0f19f... adding external link icons to some places as a test

For the impatient, there are full lists of:

* [[Functions|xsfuncs_args]] -- A complete dump of all the Perl accessible functions.
* [[Signals|all_signals]] -- Note that these do not have their parameters listed.
* [[Theme Dump|complete_themes]] - A list of all the abstracts and internal
  formats.
  
Anyone interested in hacking on the Irssi internals themselves, or looking to
write a loadable [[Module]] rather than just a script, should have a look at the
[[Internals]] page.

<a name="Other_Useful_Resources">
## Other Useful Resources
</a>

<<<<<<< HEAD
* [[http://scripts.irssi.org/]][[img/external_link.png]] - A huge collection of
pre-written scripts that may already do what you need.
* [[Juerd's Scripting Tutorial|http://juerd.nl/site.plp/irssiscripttut]]
[[img/external_link.png]] -- Maybe a little out-of-date now, but still contains
a lot of useful information about getting started with scripting.
* [[List of IRC Numeric Event Codes|http://www.alien.net.au/irc/irc2numerics.html]]
[[img/external_link.png]]
* [[Official Irssi Documentation|http://irssi.org/documentation]]
  * [[Perl Reference|http://irssi.org/documentation/perl]][[img/external_link.png]]
  * [[Signal Reference|http://irssi.org/documentation/signals]][[img/external_link.png]]
  * [[Special Variables|http://irssi.org/documentation/special_vars]][[img/external_link.png]]
  * [[Formats|http://irssi.org/documentation/formats]][[img/external_link.png]]
  * [[Settings|http://irssi.org/documentation/settings]][[img/external_link.png]]
* [[Official IRC Specifications|http://www.irchelp.org/irchelp/rfc/]][[img/external_link.png]]
* [[http://wouter.coekaerts.be/site/irssi/irssi]][[img/external_link.png]]
=======
* [[http://scripts.irssi.org/]][[external_link.png]] - A huge collection of pre-written scripts that may already do what you need.
* [[Juerd's Scripting Tutorial|http://juerd.nl/site.plp/irssiscripttut]][[external_link.png]]
* [[List of IRC Numeric Event Codes|http://www.alien.net.au/irc/irc2numerics.html]][[external_link.png]]
* [[Official Irssi Documentation|http://irssi.org/documentation]][[external_link.png]]
* [[Official IRC Specifications|http://www.irchelp.org/irchelp/rfc/]][[external_link.png]]
>>>>>>> fa0f19f... adding external link icons to some places as a test
