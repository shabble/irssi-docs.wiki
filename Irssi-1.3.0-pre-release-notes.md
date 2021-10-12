Download: https://anti.teamidiot.de/static/nei/irssi-1.3.0-pre7.tar.xz  
Signature: https://anti.teamidiot.de/static/nei/irssi-1.3.0-pre7.tar.xz.asc  
Binary test package for openSUSE/Debian 11/Fedora 34: https://software.opensuse.org/download.html?project=home:ailin_nemui:irssi-an&package=irssi-an

## Proposed features for Irssi 1.3.0

There have been 565 commits since Irssi 1.2.0.

All fixes of Irssi 1.2.3 are also included in Irssi 1.3.0.

Yet, there are still many bugs in Irssi which will not be fixed in Irssi 1.3.0. And there are many desirable features which will not be implemented in Irssi 1.3.0.



For the development process, I (Nei) tried to follow our unofficial [Roadmap](https://github.com/shabble/irssi-docs/wiki/Roadmap) as good as possible.

> This release proposal wouldn't be possible without all the people: Alex Shafer, Berker Peksag, Claes Nästén, Dan Collins, David Gall, Dennis Pentmeier, DFrostByte, Doug Freed, dx, ffrogman, Francis Mteo, Guntbert Reiter, Heikki Orsila, Jacob V. Rasmussen, Jari Matilainen, Jessica Sophie Porter, Joseph Bisch, Lauri Tirkkonen, Marcus "Teschi" Prinz, Marius Gedminas, Mathis Beer, Michael Hansen, Mike Quin, Misty De Meo, Nia Alarie, Nutchanon Wetchasit, Pinguin1234, Rene Kita, Sergey Valentey, Shivaram Lingamneni, Thomas Stagner, Will Storey, Zero King


In other news, Ticho is working on a Matrix plug-in for Irssi at https://codeberg.org/ticho/irssi-matrix/ -- maybe some more people can help out? It is likely that this effort might require additional fixes inside Irssi, too.

On a personal note, I (Nei) have been--and will foreseeably continue to-- scratch my own itches and sometimes also those of others, as good as I can, in my spare time. However, that time is scarce and scarcer. Irssi could benefit from more contributions :-)

Special thanks to Jari Matilainen for helping me test the pre releases.


You can find the full change log below.

### Major news

- Several IRCv3 features were added: extended-join (tracks account names on join), setname, account-notify, invite-notify, away-notify, chghost, (message-tags are received and ignored), server-time

  These features are hidden behind /SETs: show_extended_join, away_notify_public, show_account_notify, show_server_time

- Accounts are tracked with WHOX on join

- There is a script for using IRCv3 account-tag at https://anti.teamidiot.de/static/nei/*/Code/Irssi/account_expando.pl  -- it should be able to completely replace old' Freenode's identify-msg (using account-tag, WHOX, and extended-join)

- TLS connections now default to certificate verification

- The display system now renders formats on the fly. That means something will happen if you change the theme and do /SCROLLBACK REDRAW

  It also means that some scripts such as nickcolor.pl are now broken. Apart from using nickcolor_expando.pl, trilkk also published a replacement script at https://github.com/trilkk/irssi-colored-nicks

- /IGNORE ... NOHILIGHT can be used to ignore some hilights

- Unignore time is shown in /IGNORE output

- irc_op_public messages should now trigger hilights

  However, you can also try the script https://anti.teamidiot.de/static/nei/*/Code/Irssi/no_opmsg.pl to get rid of this message type when you are frequently using +mz channels on Libera.Chat

- In order to check for a STARTTLS advertisement, Irssi will now wait for a response (even an error) to CAP LS 302. If your bouncer/server does not want to communicate before receiving USER/PASS at all, use -nocap to disable the CAP check.

- Scripts can use module formats using ...->format_create_dest(...)->printformat_module("module", "format", args...) -- no more CORE::GLOBAL::caller hacks

- The Build System was ported to Meson

- Some function names were corrected, module authors please take note.

## Full Change Log

### Changes

- /SET resolve_reverse_lookup setting was removed ([#1135](https://github.com/irssi/irssi/issues/1135 "Remove resolve_reverse_lookup setting"))
- Irssi will try to connect on IPv4 if IPv6 connection failed ([#1146](https://github.com/irssi/irssi/issues/1146 "Reconnect retry IPv4 on IPv6 failure ")). By Shivaram Lingamneni
- The display system now renders formats on the fly ([#1079](https://github.com/irssi/irssi/issues/1079 "reapply a theme to previous formats"), [#1188](https://github.com/irssi/irssi/issues/1188 "fix npe on no text from format_get_text_theme_charargs"), [#1191](https://github.com/irssi/irssi/issues/1191 "fix NULL assertion in format args"), [#1192](https://github.com/irssi/irssi/issues/1192 "add ''print format'' signal to perl"), [#1204](https://github.com/irssi/irssi/issues/1204 "fix extended bg colours"), [#1205](https://github.com/irssi/irssi/issues/1205 "properly restore the saved text dest"), [#1209](https://github.com/irssi/irssi/issues/1209 "fix missing wrapping of line in signals"), [#1349](https://github.com/irssi/irssi/issues/1349 "/lastlog -hilight does not find /hilight'ed lines"), [an#13](https://github.com/ailin-nemui/irssi/issues/13 "Add code to make hilight work with textbuffer changes"), [an#14](https://github.com/ailin-nemui/irssi/issues/14 "Allow access to ''gui render line text'' from Perl"), [an#28](https://github.com/ailin-nemui/irssi/issues/28 "/hilight -line extra space?"), [an#29](https://github.com/ailin-nemui/irssi/issues/29 "actually remember the hilight -color"), [an#36](https://github.com/ailin-nemui/irssi/issues/36 "correctly store updated message levels e.g. from /hilight"), [an#37](https://github.com/ailin-nemui/irssi/issues/37 "fix pedantic error in MSGLEVEL enum"))
  
  This major change will break scripts that try to modify printed text during "print text" signal ([#1189](https://github.com/irssi/irssi/issues/1189 "new scrollback_format code breaks ''print text'' modifiers")). They need to be ported to modify the text during "print format" instead. It also breaks the usage of using /FORMAT to add different colours to a line. Such usage needs to be ported to using $expando variables instead. Affected scripts include format_identify.pl, friends_peder.pl, nickcolor.pl, nm.pl, people.pl
  
  The "gui print text finished" and "gui print text after finished" signals gained a TEXT_DEST_REC *parameter in the process.
  
  A new "gui render line text" signal is available to change the rendering of a line
- made the $Z expando (time) dynamic ([#1087](https://github.com/irssi/irssi/issues/1087 "make the $Z time overridable"), [#1207](https://github.com/irssi/irssi/issues/1207 "day changed messages broken"), [#1208](https://github.com/irssi/irssi/issues/1208 "do not use localtime result after other functions"))
  
  This change breaks the usage of /SET timestamp_format to supply a custom displayed time stamp. Affected scripts include binary_time.pl
- /HILIGHT -priority now affects which hilight rule gets applied ([#1228](https://github.com/irssi/irssi/issues/1228 "hilight does not respect -priority arg"), [#1232](https://github.com/irssi/irssi/issues/1232 "Implement priority on the matched lines for /hilight"))
- The NAMES list is now hidden by default if there are more than 18 users on the channel ([an#7](https://github.com/ailin-nemui/irssi/issues/7 "add a limit to showing /NAMES on join"))
  
  To revert to the previous behaviour
  
  
      /SET show_names_on_join_limit -1
- -tls_verify is now enabled by default ([#1170](https://github.com/irssi/irssi/issues/1170 "use starttls / enable tls_verify"), [an#18](https://github.com/ailin-nemui/irssi/issues/18 "fix reading of old config ssl_verify key"), [#1309](https://github.com/irssi/irssi/issues/1309 "irssi uses tls on connect despite /server modify -notls"),
   [an#23](https://github.com/ailin-nemui/irssi/issues/23 "do not unconditionally enable tls on /connect -!"))
  
  This may cause an ugly display of notls_verify in the output of /SERVER LIST, even on plain-text connection, on old configs. Kindly remove the "tls_verify = "no";" entries from your config file manually.
- Irssi will now attempt STARTTLS if advertised ([#1170](https://github.com/irssi/irssi/issues/1170 "use starttls / enable tls_verify"), [#1312](https://github.com/irssi/irssi/issues/1312 "slightly improve nocap detection"), [an#19](https://github.com/ailin-nemui/irssi/issues/19 "fix reading of starttls = ''no'' in config"))
  
  Use -disallow_starttls if you absolutely do not want this
  
  In order to check for a STARTTLS advertisement, Irssi will now wait for a response (even an error) to CAP LS 302. If your bouncer/server does not want to communicate before receiving USER/PASS at all, use -nocap to disable the CAP check.
- Channel sync requests (WHO, MODE) are now sent "later" than user commands. This should improve responsiveness to user commands in the autojoin phase ([an#26](https://github.com/ailin-nemui/irssi/issues/26 "send channel sync requests ''later'' in the command queue"), [an#32](https://github.com/ailin-nemui/irssi/issues/32 "queue disorder"), [an#33](https://github.com/ailin-nemui/irssi/issues/33 "fix queue bug"))
- Irssi is now using full paths in #include directives and consequently does not add all directories to the include path anymore ([#1040](https://github.com/irssi/irssi/issues/1040 "Use full paths to includes"))
- The Build System was ported to Meson ([#1064](https://github.com/irssi/irssi/issues/1064 "meson build support"), [#1065](https://github.com/irssi/irssi/issues/1065 "Misc Meson Fixes"), [#1068](https://github.com/irssi/irssi/issues/1068 "Improve Meson documentation"), [#1071](https://github.com/irssi/irssi/issues/1071 "carry rpath to working perl test"), [#1072](https://github.com/irssi/irssi/issues/1072 "Add ''automatically generated by configure'' comments to source"), [#1073](https://github.com/irssi/irssi/issues/1073 "manually maintain irc loader"), [#1074](https://github.com/irssi/irssi/issues/1074 "Link to Ninja site and use HTTPS for Meson site"), [#1075](https://github.com/irssi/irssi/issues/1075 "do not use ?: to stay compatible with meson 0.49"), [#1084](https://github.com/irssi/irssi/issues/1084 "fix build system debug config to include -fno-omit-frame-pointer"), [#1085](https://github.com/irssi/irssi/issues/1085 "fix glib version dependency in meson"), [#1118](https://github.com/irssi/irssi/issues/1118 "Add a new meson option : -Dstatic-dependency=yes to use static dependencies"), [#1166](https://github.com/irssi/irssi/issues/1166 "fix perl module build on openbsd"), [#1223](https://github.com/irssi/irssi/issues/1223 "Compiling fails with capsicum enabled on FreeBSD 12.1 and 13-CURRENT using meson"), [#1224](https://github.com/irssi/irssi/issues/1224 "Fix meson capsicum"), [#1245](https://github.com/irssi/irssi/issues/1245 "use cc.links in meson.build to fix regression of meson 0.56"), [#1313](https://github.com/irssi/irssi/issues/1313 "downgrade meson in github actions"), [#1314](https://github.com/irssi/irssi/issues/1314 "fix build with meson 0.58.0"), [an#31](https://github.com/ailin-nemui/irssi/issues/31 "add a PACKAGE_VERSION override for meson"))
- Scriptassist was changed to use a YAML database ([#1163](https://github.com/irssi/irssi/issues/1163 "update docs and sync scriptassist"))
  
  It will tell you when you need to update your setting
- /BIND shows all partial matches ([#1155](https://github.com/irssi/irssi/issues/1155 "rewrite how /bind searches for bindings when listing them"))
- Cleanup of unused functions ([#1017](https://github.com/irssi/irssi/issues/1017 "Remove unused functions"), [#1132](https://github.com/irssi/irssi/issues/1132 "Remove an unused function and deprecate another"), [#1145](https://github.com/irssi/irssi/issues/1145 "remove GTimeVal following glib 2.61.2 deprecation"), [#1182](https://github.com/irssi/irssi/issues/1182 "remove some old compat code"), [#1246](https://github.com/irssi/irssi/issues/1246 "correct wrong function prefixes"), [#1264](https://github.com/irssi/irssi/issues/1264 "correct two more wrong prefixes"))
  
  Functions removed:
  
  
      NET_CALLBACK
      NET_HOST_CALLBACK
      RESOLVED_NAME_REC
      net_gethostbyaddr_nonblock
      net_connect_nonblock
      [ SIMPLE_THREAD_REC, simple_init, simple_readpipe ]
      hash_save_key
  
  Functions deprecated:
  
  
      dec2octal
      g_timeval_cmp
      get_timeval_diff
  
  Function names corrected:
  
  
      g_input -> i_input
      g_istr -> i_istr
      g_io_channel -> i_io_channel
      g_hash_free_value -> i_hash_free_value
      remove g_free_true
      gslist -> i_slist
      glog_func -> i_log_func
      glist -> i_list
  
  If multi-version compatibility is desired, module authors can find an example of backwards compatible code in cdidier/irssi-xmpp#55

### Additions

- Add MSGLEVEL_HIDDEN to Perl ([#1044](https://github.com/irssi/irssi/issues/1044 "Make MSGLEVEL_HIDDEN accessible from scripts"))
- Add $view->set_hidden_level and $view->remove_lines_by_level to Perl ([#1026](https://github.com/irssi/irssi/issues/1026 "add access to set hidden_level from perl"))
- Add a /SET scrollback_max_age setting ([#1022](https://github.com/irssi/irssi/issues/1022 "Implement a method to delete messages older than given time in scroll…")). By Heikki Orsila
- Add /SET actlist_prefer_window_name ([#1025](https://github.com/irssi/irssi/issues/1025 "Add setting to choose between window name and visible name in actlist"))
- Add -window option to /CAT ([#1023](https://github.com/irssi/irssi/issues/1023 "Add -out parameter to /CAT"), [#1159](https://github.com/irssi/irssi/issues/1159 "Make sure witem exists in cmd_cat when using -window"))
- Add an option to list specific sections with
  
  
      /SET -section lookandfeel
  
  ([#1048](https://github.com/irssi/irssi/issues/1048 "Make it possible to list specific section with /set"))
- Add support for IRCv3 CAP LS 302 ([#1091](https://github.com/irssi/irssi/issues/1091 "enable irc cap ls 302"))
- Add a new "print noformat" signal that goes together with "print format" ([#1088](https://github.com/irssi/irssi/issues/1088 "add a new ''print noformat'' signal to be emitted on printtext"), [#1192](https://github.com/irssi/irssi/issues/1192 "add ''print format'' signal to perl"))
- Add support for IRCv3 extended-join. /SET show_extended_join to enable ([#1097](https://github.com/irssi/irssi/issues/1097 "use extended-join capability"), [#1107](https://github.com/irssi/irssi/issues/1107 "make extended account info visible and formattable"), [#1124](https://github.com/irssi/irssi/issues/1124 "fix crash in join due to incorrect free"))
  
  There are two new /FORMATs, join_extended and join_extended_account, that theme writers need to take into account if desired.
- Add support for IRCv3 setname ([#1093](https://github.com/irssi/irssi/issues/1093 "request the setname capability"), [#1104](https://github.com/irssi/irssi/issues/1104 "fix crash in setname"), [#1254](https://github.com/irssi/irssi/issues/1254 "undraft setname capability"), [GL#33](https://gitlab.com/irssi/irssi/issues/33))
- Add support for IRCv3 account-notify ([#1100](https://github.com/irssi/irssi/issues/1100 "refactor quit message into a separate function"), [#1098](https://github.com/irssi/irssi/issues/1098 "use account-notify capability"), [GL#33](https://gitlab.com/irssi/irssi/issues/33), [#1105](https://github.com/irssi/irssi/issues/1105 "fix crashes when nick is missing"), [#1131](https://github.com/irssi/irssi/issues/1131 "missing free in nicklist/account")). Credit to oss-fuzz /SET show_account_notify to enable
- Add support for IRCv3 invite-notify ([#1094](https://github.com/irssi/irssi/issues/1094 "show invites of other users when provided"))
- Add support for receiving IRCv3 message-tags ([#576](https://github.com/irssi/irssi/issues/576 "Minimal message-tags handling - just skip the @ part"), [#1090](https://github.com/irssi/irssi/issues/1090 "incoming irc message tags support"))
- Add support for sending IRCv3 message-tags ([#1092](https://github.com/irssi/irssi/issues/1092 "sending of tag messages and customisable maximum irc message length"), [an#34](https://github.com/ailin-nemui/irssi/issues/34 "remove oragono.io/maxline-2"))
- Enable the znc.in/self-message CAP by default ([#1123](https://github.com/irssi/irssi/issues/1123 "enable self-message support"))
- Add support for IRCv3 away-notify. /SET away_notify_public to enable ([#1099](https://github.com/irssi/irssi/issues/1099 "support cap away-notify"), [GL#33](https://gitlab.com/irssi/irssi/issues/33), [#1105](https://github.com/irssi/irssi/issues/1105 "fix crashes when nick is missing"))
- Add support for IRCv3 chghost ([#1096](https://github.com/irssi/irssi/issues/1096 "add chghost capability support"), [GL#33](https://gitlab.com/irssi/irssi/issues/33), [#1105](https://github.com/irssi/irssi/issues/1105 "fix crashes when nick is missing"))
  
  For servers with broken chghost implementation that fill the status window with host changed messages, one may add "quote cap req -chghost" to the -autosendcmd or, if the host change messages are entirely undesired, "/format -delete host_changed"
- Add support for IRCv3 server-time. /SET show_server_time to enable ([#1108](https://github.com/irssi/irssi/issues/1108 "implement server-time"))
- Add support for logging IRCv3 server-time. /SET log_server_time to disable ([#1318](https://github.com/irssi/irssi/issues/1318 "When connecting to ZNC show_server_time=on shows a different timestamp in client vs in logs"), [an#16](https://github.com/ailin-nemui/irssi/issues/16 "add a log_server_time setting"))
- Add IRCv3 features to signals.txt ([#1111](https://github.com/irssi/irssi/issues/1111 "add various new message events to signals.txt"))
  
  In particular, "message join" now takes 2 additional arguments, script and module authors must beware of this change.
- Show the unignore time in /IGNORE output ([#1158](https://github.com/irssi/irssi/issues/1158 "-time was missing in /ignore output and made it human-readable"), [#1161](https://github.com/irssi/irssi/issues/1161 "unignore_time can not be NULL, check for 0 instead"))
- Add /SET quit_on_hup to make the behaviour of SIGHUP configurable ([#828](https://github.com/irssi/irssi/issues/828 "irssi fails to close when launched embedded in a terminal"), [#1169](https://github.com/irssi/irssi/issues/1169 "Added option to quit in SIGHUP")). By Pinguin1234
- Support numeric 489 as ERR_SECUREONLYCHAN ([#1193](https://github.com/irssi/irssi/issues/1193 "Support numeric 489 as ERR_SECUREONLYCHAN"), [#1196](https://github.com/irssi/irssi/issues/1196 "Add better support for numeric 489 ERR_SECUREONLYCHAN along with a print format")). By Michael Hansen
- Improve support for building Irssi in Termux-Android with Meson ([#1199](https://github.com/irssi/irssi/issues/1199 "Add support for building in Termux-Android in meson"))
- Add usermode key to Irssi::Irc::Chatnet in Perl ([#1288](https://github.com/irssi/irssi/issues/1288 "add IRC_CHATNET_REC->usermode to perl chatnet hashes")). By Jessica Sophie Porter
- Add format_string_expand and format_string_unexpand functions to Perl ([#1286](https://github.com/irssi/irssi/issues/1286 "add format_string_expand and format_string_unexpand methods to Perl"))
- Add ...->format_create_dest(...)->printformat("format", args...) and ...->printformat_module("module", "format", args...) methods to Perl ([#1284](https://github.com/irssi/irssi/issues/1284 "printformats on TextDest and other modules"))
  
  You can avoid any CORE::GLOBAL::caller hacks using the printformat_module method, especially sind that hack was not safe during signal emissions
- Add tracking of user accounts in the channel nicklist using WHOX on join ([#1250](https://github.com/irssi/irssi/issues/1250 "better account tracking"))
- Add auto-loading of the Perl and otr module from /SET autoload_modules ([#1295](https://github.com/irssi/irssi/issues/1295 "autoload modules from default setting"))
- Add /IGNORE ... NOHILIGHT to ignore some hilights ([#1260](https://github.com/irssi/irssi/issues/1260 "add /IGNORE ... NOHILIGHT to ignore some hilights"))
- Do not beep on hidden lines with /SET beep_msg_level ... -HIDDEN ([#1259](https://github.com/irssi/irssi/issues/1259 "do not beep on hidden lines with /set beep_msg_level ... -hidden"))
- Added /CS, /MS, /NS, and /OS aliases to the default config ([#1316](https://github.com/irssi/irssi/issues/1316 "Add aliases for ns, ms, os, cs shorthand commands supported by many servers to message services easily")). By Mathis Beer
- Allow -tls_ca{file,path} '' to unset an argument ([#730](https://github.com/irssi/irssi/issues/730 "-tls_capath and -tls_cafile imply -tls_verify, break -notls_verify and -notls"), [#1060](https://github.com/irssi/irssi/issues/1060 "disable tls when using -notls"), [an#30](https://github.com/ailin-nemui/irssi/issues/30 "Allow -tls_ca{file,path} '' to unset an argument"))
- Add a "server outgoing modify" signal to intercept outgoing messages ([#1148](https://github.com/irssi/irssi/issues/1148 "Add a ''server outgoing'' signal mirroring ''server incoming''"), [#1151](https://github.com/irssi/irssi/issues/1151 "Add a ''server outgoing'' signal mirroring ''server incoming''"), [an#15](https://github.com/ailin-nemui/irssi/issues/15 "Add a ''server outgoing modify'' signal to intercept outgoing messages"), [an#43](https://github.com/ailin-nemui/irssi/issues/43 "remove newline from ''server outgoing modify''")). Original by JustAnotherArchivist

### Fixes

- remove some hard-coded 510 byte assumptions ([#1086](https://github.com/irssi/irssi/issues/1086 "increase disconnect buffer and get rid of some magic 510 values"))
- Several fixes for error checks in SSL ([#944](https://github.com/irssi/irssi/issues/944 "Wrong Error Check position in function SSL_get_peer_certificate()"), [#1037](https://github.com/irssi/irssi/issues/1037 "Move NULL check for cert above pubkey"), [#943](https://github.com/irssi/irssi/issues/943 "Missing Error Check in function BIO_read()"), [#1036](https://github.com/irssi/irssi/issues/1036 "Check return value of BIO_read() in set_pubkey_info()")). Reported by Chi Li
- Wrong variable tested in mask_match ([#902](https://github.com/irssi/irssi/issues/902 "masks.c:71]: (style) Same expression on both sides of '&&'."), [#1035](https://github.com/irssi/irssi/issues/1035 "Add missing NULL check in mask_match()"))
- Fix bug where irssi-proxy with `?`-port would not reconnect ([#1041](https://github.com/irssi/irssi/issues/1041 "fix reconnect of multiplexed proxy"))
- Allow shrinking of /SET rawlog_lines ([#957](https://github.com/irssi/irssi/issues/957 "Improve rawlog performance"), [#1020](https://github.com/irssi/irssi/issues/1020 "allow rawlog-buffer to shrink again after lowering ''rawlog_lines''")). By Marcus "Teschi" Prinz
- Fix /WINDOW BALANCE warning ([#1054](https://github.com/irssi/irssi/issues/1054 "fe-text/mainwindows: fix /window balance warning"))
- fix overflow when first command history entry expires ([#1070](https://github.com/irssi/irssi/issues/1070 "fix small overflow"))
- begin modularising IRC module ([#1067](https://github.com/irssi/irssi/issues/1067 "modularise irc component"), [#1112](https://github.com/irssi/irssi/issues/1112 "Irssi::chatnets returns raw pointers instead of objects"), [#1113](https://github.com/irssi/irssi/issues/1113 "revert the change to perl-common that would stop it from creating ghost chatnets"))
- fix some memory leaks in /DCC RESUME and settings_add ([#1077](https://github.com/irssi/irssi/issues/1077 "Fix memory leaks")). By Zero King
- fix cut-off text with theme_indent module and /SET indent_always OFF ([#1078](https://github.com/irssi/irssi/issues/1078 "fix cut off text with theme-indent and /set indent_always off"))
- fix the cap_queue order ([#1095](https://github.com/irssi/irssi/issues/1095 "fix cap queue order"))
- add reference counted strings ([#1089](https://github.com/irssi/irssi/issues/1089 "implement reference counted strings"))
- Fix irc_op_public messages not triggering hilights ([#354](https://github.com/irssi/irssi/issues/354 "STATUSMSG interferes with hilights"), [#891](https://github.com/irssi/irssi/issues/891 "Hilights don't work when the message is sent to @#channel"), [#1129](https://github.com/irssi/irssi/issues/1129 "#354 Fix hilight behavior for STATUSMSG")). By Dan Collins
- Fix /IGNORE not setting the right level in irc_op_public messages ([#1280](https://github.com/irssi/irssi/issues/1280 "fix level uninitialised")). Credit to oss-fuzz
- Fix GTimeVal deprecation ([#1141](https://github.com/irssi/irssi/issues/1141 "Fix some glib deprecation warnings"), [#1144](https://github.com/irssi/irssi/issues/1144 " warning: ‘GTimeVal’ is deprecated: Use 'GDateTime' instead [-Wdeprecated-declarations]"), [#1145](https://github.com/irssi/irssi/issues/1145 "remove GTimeVal following glib 2.61.2 deprecation"), [#1350](https://github.com/irssi/irssi/issues/1350 "max_lag broken in 1.3"), [an#44](https://github.com/ailin-nemui/irssi/issues/44 "fix max_lag disconnect"))
  
  If multi-version compatibility is desired, module authors can find an example of backwards compatible code in cdidier/irssi-xmpp#53
- Fix /IGNORE ... MODES NO_ACT not working ([#1164](https://github.com/irssi/irssi/issues/1164 "fix /ignore ... MODES NO_ACT not working"))
- Deprecated -ssl* options are hidden from tab completion ([#1171](https://github.com/irssi/irssi/issues/1171 "hide the deprecated -ssl options from completion"))
- Make /SET actlist_sort a choice type ([#1198](https://github.com/irssi/irssi/issues/1198 "make actlist_sort a choice type now that we have it"))
- Fix crash from self-unloading script ([#1206](https://github.com/irssi/irssi/issues/1206 "Fix crash from self-unloading script")). By Thomas Stagner
- Fix crash during Perl signal emission ([#1233](https://github.com/irssi/irssi/issues/1233 "memory corruption in Perl stack during signal emission"), [#1234](https://github.com/irssi/irssi/issues/1234 "Copy Perl signal arguments prior to running callbacks"))
- Fix a case where empty lines or comments inside channels or servers in the config would confuse Irssi ([#1062](https://github.com/irssi/irssi/issues/1062 "Error on loading broken servers blocks in the config"), [#1242](https://github.com/irssi/irssi/issues/1242 "config_node_find: assertion 'is_node_list(node)' failed on empty line in servers block"), [#1243](https://github.com/irssi/irssi/issues/1243 "ignore comments and abort irssi on servers and channels config errors"))
- Fix reported freezing in DCC GET on slow disks ([#159](https://github.com/irssi/irssi/issues/159 "Freezing when receiving dcc"), [#1271](https://github.com/irssi/irssi/issues/1271 "Update dcc-get.c"))
- Fix message-tags parsing ([#1274](https://github.com/irssi/irssi/issues/1274 "skip parsing empty tags"), [#1275](https://github.com/irssi/irssi/issues/1275 "stop parsing on lone tag escape")). Credit to oss-fuzz
- Fail redirects when receiving numeric 263 (RPL_TRYAGAIN) in response to /WHO ([#1283](https://github.com/irssi/irssi/issues/1283 "fail redirects on EFNet/freenode 263"))
- Some updates to .gitignore ([#1302](https://github.com/irssi/irssi/issues/1302 "Ignore files generated by ./autogen.sh")). By Rene Kita
- Fix build on operating systems with X/Open Curses, version 2 ([#1305](https://github.com/irssi/irssi/issues/1305 "Fix compat with NetBSD libcurses by using tiparm() instead of tparm()"), [#1308](https://github.com/irssi/irssi/issues/1308 "Fix build on operating systems with X/Open Curses, version 2")). By Nia Alarie (Regression introduced with [#1290](https://github.com/irssi/irssi/issues/1290 "Add a check for term.h"), alternative fix for Irssi 1.2.3 no-term.h.patch)
- Fix otr module not using g_strndup, e.g. on Solaris 10 ([#1315](https://github.com/irssi/irssi/issues/1315 "Use g_strndup, strndup is not available on old platforms")). By Claes Nästén
- Fix cursor getting stuck for auto completions that changes case ([#1176](https://github.com/irssi/irssi/issues/1176 "cursor not advancing after auto-completion"), [#1322](https://github.com/irssi/irssi/issues/1322 "Fix cursor getting stuck for auto completions that changes case"), [an#8](https://github.com/ailin-nemui/irssi/issues/8 "Fix cursor getting stuck for auto completions that changes case")). By ffrogman
- Restore operation of tag/* in /SET activity_hide_targets ([#1337](https://github.com/irssi/irssi/issues/1337 "Allow tag/* in activity_hide_targets"), [an#11](https://github.com/ailin-nemui/irssi/issues/11 "Allow tag/* in activity_hide_targets")) nb. the ::all syntax was working in Irssi 1.1 and 1.2 (and continues to work)
- Fix /SERVER ADD -matrix -network my_matrix_network ([an#12](https://github.com/ailin-nemui/irssi/issues/12 "can do /server add -matrix -network my_matrix_network")). By Andrej Kacian
- Fix /SERVER ADD creating duplicated entries in the config file ([#1317](https://github.com/irssi/irssi/issues/1317 "Editing server ports broken / Config with 2 servers doesn't self-correct, only 1 server in /server list"), [an#22](https://github.com/ailin-nemui/irssi/issues/22 "Something with server add"), [an#41](https://github.com/ailin-nemui/irssi/issues/41 "fix /server modify port argument order"))
- Fix critical when SASL user is set and SASL password is empty ([#1325](https://github.com/irssi/irssi/issues/1325 "critical when SASL user is set and SASL password is empty"), [an#21](https://github.com/ailin-nemui/irssi/issues/21 "only enable sasl plain when username and password are set"))
- Misc fixes ([#1106](https://github.com/irssi/irssi/issues/1106 "increase abi for the recently commited changes"), [#1141](https://github.com/irssi/irssi/issues/1141 "Fix some glib deprecation warnings"), [#1272](https://github.com/irssi/irssi/issues/1272 "update deprecated GLib symbol"), [#1297](https://github.com/irssi/irssi/issues/1297 "missing strdup on netsplits w/o chan"), [an#35](https://github.com/ailin-nemui/irssi/issues/35 "duplicate issue in NEWS"))
- Fuzz fixes ([#1116](https://github.com/irssi/irssi/issues/1116 "fix warning in fe-fuzz/server-fuzz"), [#1117](https://github.com/irssi/irssi/issues/1117 "limit special-vars alignment memory to not exhaust fuzzer"), [#1119](https://github.com/irssi/irssi/issues/1119 "add some dummy objects to server-fuzz"), [#1125](https://github.com/irssi/irssi/issues/1125 "add new meson build option -Dfuzzer-link-language=cpp for oss-fuzz"), [#1126](https://github.com/irssi/irssi/issues/1126 "silence glib log output during fuzzing on oss-fuzz"), [an#20](https://github.com/ailin-nemui/irssi/issues/20 "use an internal build of openssl when fuzzer is enabled"))
- Build system fixes ([#1101](https://github.com/irssi/irssi/issues/1101 "fix autotools build"), [#1102](https://github.com/irssi/irssi/issues/1102 "fix wrong version in version-date when building git with merges of old commits on top"), [#1069](https://github.com/irssi/irssi/issues/1069 "Unnecessary -Wall"), [#1140](https://github.com/irssi/irssi/issues/1140 "meson.build: Remove unnecessary -Wall"), [#1181](https://github.com/irssi/irssi/issues/1181 "build fixes when using install-glib and on openbsd"), [#1253](https://github.com/irssi/irssi/issues/1253 "put proper versions in PACKAGE_VERSION"))
- Sync docs and scripts ([an#39](https://github.com/ailin-nemui/irssi/issues/39 "run syncdocs.sh and syncscripts.sh"))
- Text and Help updates
  - add -tls_* options to manual ([#1029](https://github.com/irssi/irssi/issues/1029 "Improve SSL Documentation"), [#1030](https://github.com/irssi/irssi/issues/1030 "Add tls_* options to manual")). By Jacob V. Rasmussen
  - missing targets in /MSG ([#1032](https://github.com/irssi/irssi/issues/1032 "Add special targets to help"))
  - wrong parameter in /ECHO ([#1024](https://github.com/irssi/irssi/issues/1024 "Remove unused parameter to /ECHO"))
  - Spelling in OTR ([#1047](https://github.com/irssi/irssi/issues/1047 "Syntax Issue")). By David Gall
  - Clarify statusbar priority ([#1049](https://github.com/irssi/irssi/issues/1049 "Clarify statusbar priorities")). By Marius Gedminas
  - Document get_irssi_dir in Perl ([#1051](https://github.com/irssi/irssi/issues/1051 "Document Irssi::get_irssi_dir()"), [#1052](https://github.com/irssi/irssi/issues/1052 "Document Irssi::get_irssi_dir()")). By Alex Shafer
  - typo in /HILIGHT help ([#1081](https://github.com/irssi/irssi/issues/1081 "hilight.in: fix typo the->to")). By DFrostByte
  - improved clarity of your_nick_owned ([#1138](https://github.com/irssi/irssi/issues/1138 "Improve clarity of nick in use message")). By Mike Quin
  - Update some URLs to https ([#1163](https://github.com/irssi/irssi/issues/1163 "update docs and sync scriptassist"))
  - Add documentation for escaping some characters ([#1329](https://github.com/irssi/irssi/issues/1329 "Documentation/help:  clarification for `sendcmd` arguments is needed"), [#1330](https://github.com/irssi/irssi/issues/1330 "Add documentation for  escaping some characters"), [an#9](https://github.com/ailin-nemui/irssi/issues/9 "Add documentation for  escaping some characters")). By Guntbert Reiter
  - Fix some typos ([#1336](https://github.com/irssi/irssi/issues/1336 "Fix minor typos in help text"), [an#10](https://github.com/ailin-nemui/irssi/issues/10 "Fix minor typos in help text")). By Francis Mteo
  - Document $abiversion and parse_special ([an#38](https://github.com/ailin-nemui/irssi/issues/38 "update docs")). By bw1
- Infrastructure updates:
  - Support for Github Actions ([#1039](https://github.com/irssi/irssi/issues/1039 "Add code to support Github Actions"), [#1103](https://github.com/irssi/irssi/issues/1103 "Migrate push workflow to yaml"), [#1160](https://github.com/irssi/irssi/issues/1160 "Use github actions to test PRs"), [#1212](https://github.com/irssi/irssi/issues/1212 "update github actions/checkout to new branch"), [#1231](https://github.com/irssi/irssi/issues/1231 "keep up with github-actions changes"), [#1252](https://github.com/irssi/irssi/issues/1252 "fix autotools build and package the meson.build files"), [#1261](https://github.com/irssi/irssi/issues/1261 "unfix breakage in python setuptools"), [an#40](https://github.com/ailin-nemui/irssi/issues/40 "update github actions ubuntu version to 18.04 and meson to <0.60.0"))
  - Run clang-format on pull requests ([#1172](https://github.com/irssi/irssi/issues/1172 "run clang-format as a pull request hook"), [#1173](https://github.com/irssi/irssi/issues/1173 "Fix clang-format checker on empty diff"), [#1184](https://github.com/irssi/irssi/issues/1184 "also check xs files in the clang-format github action"), [#1230](https://github.com/irssi/irssi/issues/1230 "fix clang-format-xs option parser by using getopt"), [#1247](https://github.com/irssi/irssi/issues/1247 "fix clang-format-xs formatting whole file"), [#1287](https://github.com/irssi/irssi/issues/1287 "update clang-format to clang-format-11, fixes enum bug"))
  - Run abidiff on pull requests ([#1179](https://github.com/irssi/irssi/issues/1179 "Check for abi compatibility using github actions"), [#1195](https://github.com/irssi/irssi/issues/1195 "also check XS abi in abi-diff github workflow"))
  - Test CI-Fuzz ([#1279](https://github.com/irssi/irssi/issues/1279 "Test CIFuzz offering"), [#1304](https://github.com/irssi/irssi/issues/1304 "fuzz test"), [an#17](https://github.com/ailin-nemui/irssi/issues/17 "Run CIFuzz docker manually"))
