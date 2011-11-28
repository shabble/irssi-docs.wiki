# Irssi Theming HOWTO

This article is intended to describe the basic functionality and capabilities of
an Irssi theme, and provide useful information about creating or modifying theme
files to alter your Irssi appearance.


## Overview

Theming refers to the alteration of the various visual aspects of the Irssi
interface. Usually this includes setting things like the colours of particular
user interface widgets, such as statusbars and channel messages, but can also
modify the output strings like _"-!- __foo__ is now known as __bar__"_ as well.

This latter feature is particularly useful if you wish to translate the
interface elements into another language, for example.

### Terminology

A few terms have quite precise meaning within the theming system, and are
described as follows:

* `theme`
* `abstract`
* `template`
* `format`
* `expando`
* `variable`

## Writing a Theme

### File Locations and Basic Setup

The easiest way to make your own theme is to make a copy of the _default.theme_
file in your `~/.irssi` directory, name it something else, and start editing.

The default theme contains many useful comments, and most of the templates it
defines are well-documented.

Alternatively, either the
[[plain `default.theme` file|https://github.com/shabble/irssi-docs/raw/master/templates/default.theme]]
or the version
[[including all format-strings|https://github.com/shabble/irssi-docs/raw/master/templates/default_themes_formats.theme]]
can be downloaded and used.


### Loading Your Theme

To load your (or indeed, any other) theme file, you issue the command `/set
theme mytheme` where _mytheme_ is the name of your theme file, without the
`.theme` extension.

For themes installed in your `~/.irssi/` directory, just the name is sufficient.

__TODO:__ It appears that relative paths (`/set theme themes/test` to refer to
a file in `~/.irssi/themes/test.theme` for example) are acceptable, but absolute
paths (`/home/shabble/.irssi/test`) are not.

__Reloading Note:__ Setting the [[theme|http://irssi.org/documentation/settings#theme]]
variable will only reload your theme if the value of the variable _changes_! So


```
> /set theme

[lookandfeel]
theme = default
 
> /set theme themes/foo

-!- Irssi: Now using theme themes/foo (/home/shabble/.../irssi/themes/foo.theme)
[lookandfeel]
theme = themes/foo

> /set theme themes/foo
[lookandfeel]
theme = themes/foo 

```

### Reloading Themes

* `/alias THEMERELOAD script exec Irssi::themes_reload()` - The best option.
* `/alias THEMERELOAD2 eval set theme default; set theme $theme` - If you don't
  have Perl scripting support.
* `/reload` __WARNING__: will discard any other changes you've set in memory but
  not saved to your config file.


## Introduction

Irssi supports a variety of [[themes|http://irssi.org/themes/]], which are
specific configuration files named `~/.irssi/*.theme`.  These can control
a large number of the display items, controlling how Irssi looks and behaves
under normal uses.

For more detail, see [[UIOverview]].

<!-- The remainder of this page documents the various sections of a `.theme` file. -->
<!-- Lines beginning with `#` are comments, the remainder are part of a data -->
<!-- structure which defines the theme components. -->

### Writing Themes

__TODO:__ This section needs a whole lot of writing.

For now, there's a template file (which is just the `default.theme` that ships
with Irssi, plus all the formats listed here, via `/save -formats`)
[[here|https://github.com/shabble/irssi-docs/raw/master/templates/default_themes_formats.theme]].

__TODO:__ If you do use the above file, comment or remove all abstract and format
settings which you do not explicitly alter, __especially__ formats. Otherwise,
you may overwrite the users personal settings and really annoy them.
