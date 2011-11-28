# Irssi Theming HOWTO

## File Locations and Basic Setup

The easiest way to make your own theme is to make a copy of the _default.theme_
file in your `~/.irssi` directory, name it something else, and start editing.

The default theme contains many useful comments, and most of the templates it
defines are well-documented.

## Introduction

Irssi supports a variety of [[themes|http://irssi.org/themes/]], which are
specific configuration files named F<~/.irssi/*.theme>.  These can control
a large number of the display items, controlling how Irssi looks and behaves
under normal uses.

For more detail, see [[UIOverview]].

The remainder of this page documents the various sections of a C<.theme> file.
Lines beginning with C<#> are comments, the remainder are part of a data
structure which defines the theme components.

### Writing Themes

B<TODO>: This section needs a whole lot of writing.

For now, there's a template file (which is just the C<default.theme> that ships
with Irssi, plus all the formats listed here, via C</save -formats>)
[[here|https://github.com/shabble/irssi-docs/raw/master/templates/default_themes_formats.theme]].

B<TODO:> If you do use the above file, comment or remove all abstract and format
settings which you do not explicitly alter, B<especially> formats. Otherwise,
you may overwrite the users personal settings and really annoy them.
