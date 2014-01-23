# Irssi Class Index

**See Also [[Main Index|Index]]**

* [[Irssi]]
   * [[Irssi::Channel|Channel]]
   * [[Irssi::Ignore|Ignore]]
   * [[Irssi::Irc|Irc]]
      * [[Irssi::Irc::Channel|Irc::Channel]]
      * [[Irssi::Irc::Dcc|Dcc]]
      * [[Irssi::Irc::Notifylist|Notifylist]]
      * [[Irssi::Irc::Server|Irc::Server]]
   * [[Irssi::Log|Log]]
   * [[Irssi::Query|Query]]
   * [[Irssi::Rawlog|Rawlog]]
   * [[Irssi::Server|Server]]
   * [[Irssi::TextUI|TextUI]]
      * [[Irssi::TextUI::Line|Line]]
      * [[Irssi::TextUI::StatusbarItem|StatusbarItem]]
      * [[Irssi::TextUI::TextBufferView|TextBufferView]]
   * [[Irssi::UI|ui]]
      * [[Irssi::UI::Server|UI::Server]]
      * [[Irssi::UI::TextDest|TextDest]]
      * [[Irssi::UI::Theme|Theme]]
      * [[Irssi::UI::Window|UI::Window]]
   * [[Irssi::Window|Window]]
   * [[Irssi::Windowitem|Windowitem]]

=head2 Class Hierarchy

         Windowitem
          ^      ^
      Channel    Query         Server          Nick
         ^          ^            ^               ^
    Irc::Channel  Irc::Query  Irc::Server     Irc::Nick
    .


