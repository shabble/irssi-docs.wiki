Download: https://anti.teamidiot.de/static/nei/irssi-1.3.0-pre8.tar.xz  
Signature: https://anti.teamidiot.de/static/nei/irssi-1.3.0-pre8.tar.xz.asc  
Binary test package for openSUSE/Debian 10/11/Fedora 34: https://software.opensuse.org/download.html?project=home:ailin_nemui:irssi-an&package=irssi-an

## Features for Irssi 1.3.0

There have been 570 commits since Irssi 1.2.0.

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

- /SET resolve_reverse_lookup setting was removed (<a href="https://github.com/irssi/irssi/issues/1135" title="Remove resolve_reverse_lookup setting">#1135</a>)
- Irssi will try to connect on IPv4 if IPv6 connection failed (<a href="https://github.com/irssi/irssi/issues/1146" title="Reconnect retry IPv4 on IPv6 failure ">#1146</a>). By Shivaram Lingamneni
- The display system now renders formats on the fly (<a href="https://github.com/irssi/irssi/issues/1079" title="reapply a theme to previous formats">#1079</a>, <a href="https://github.com/irssi/irssi/issues/1188" title="fix npe on no text from format_get_text_theme_charargs">#1188</a>, <a href="https://github.com/irssi/irssi/issues/1191" title="fix NULL assertion in format args">#1191</a>, <a href="https://github.com/irssi/irssi/issues/1192" title="add ''print format'' signal to perl">#1192</a>, <a href="https://github.com/irssi/irssi/issues/1204" title="fix extended bg colours">#1204</a>, <a href="https://github.com/irssi/irssi/issues/1205" title="properly restore the saved text dest">#1205</a>, <a href="https://github.com/irssi/irssi/issues/1209" title="fix missing wrapping of line in signals">#1209</a>, <a href="https://github.com/irssi/irssi/issues/1349" title="/lastlog -hilight does not find /hilight'ed lines">#1349</a>, <a href="https://github.com/irssi/irssi/issues/1355" title="Hilights span over subsequent lines">#1355</a>, <a href="https://github.com/ailin-nemui/irssi/issues/13" title="Add code to make hilight work with textbuffer changes">an#13</a>, <a href="https://github.com/ailin-nemui/irssi/issues/14" title="Allow access to ''gui render line text'' from Perl">an#14</a>, <a href="https://github.com/ailin-nemui/irssi/issues/28" title="/hilight -line extra space?">an#28</a>, <a href="https://github.com/ailin-nemui/irssi/issues/29" title="actually remember the hilight -color">an#29</a>, <a href="https://github.com/ailin-nemui/irssi/issues/36" title="correctly store updated message levels e.g. from /hilight">an#36</a>, <a href="https://github.com/ailin-nemui/irssi/issues/37" title="fix pedantic error in MSGLEVEL enum">an#37</a>, <a href="https://github.com/ailin-nemui/irssi/issues/49" title="fix stuck meta on dcc chat">an#49</a>)
  
  This major change will break scripts that try to modify printed text during "print text" signal (<a href="https://github.com/irssi/irssi/issues/1189" title="new scrollback_format code breaks ''print text'' modifiers">#1189</a>). They need to be ported to modify the text during "print format" instead. It also breaks the usage of using /FORMAT to add different colours to a line. Such usage needs to be ported to using $expando variables instead. Affected scripts include format_identify.pl, friends_peder.pl, nickcolor.pl, nm.pl, people.pl
  
  The "gui print text finished" and "gui print text after finished" signals gained a TEXT_DEST_REC *parameter in the process.
  
  A new "gui render line text" signal is available to change the rendering of a line
- made the $Z expando (time) dynamic (<a href="https://github.com/irssi/irssi/issues/1087" title="make the $Z time overridable">#1087</a>, <a href="https://github.com/irssi/irssi/issues/1207" title="day changed messages broken">#1207</a>, <a href="https://github.com/irssi/irssi/issues/1208" title="do not use localtime result after other functions">#1208</a>)
  
  This change breaks the usage of /SET timestamp_format to supply a custom displayed time stamp. Affected scripts include binary_time.pl
- /HILIGHT -priority now affects which hilight rule gets applied (<a href="https://github.com/irssi/irssi/issues/1228" title="hilight does not respect -priority arg">#1228</a>, <a href="https://github.com/irssi/irssi/issues/1232" title="Implement priority on the matched lines for /hilight">#1232</a>)
- The NAMES list is now hidden by default if there are more than 18 users on the channel (<a href="https://github.com/ailin-nemui/irssi/issues/7" title="add a limit to showing /NAMES on join">an#7</a>)
  
  To revert to the previous behaviour
  
  
      /SET show_names_on_join_limit -1
- -tls_verify is now enabled by default (<a href="https://github.com/irssi/irssi/issues/1170" title="use starttls / enable tls_verify">#1170</a>, <a href="https://github.com/ailin-nemui/irssi/issues/18" title="fix reading of old config ssl_verify key">an#18</a>, <a href="https://github.com/irssi/irssi/issues/1309" title="irssi uses tls on connect despite /server modify -notls">#1309</a>,
   <a href="https://github.com/ailin-nemui/irssi/issues/23" title="do not unconditionally enable tls on /connect -!">an#23</a>, <a href="https://github.com/irssi/irssi/issues/1343" title="starttls can't be disabled">#1343</a>, <a href="https://github.com/irssi/irssi/issues/1351" title="ad-hoc networks forget flag">#1351</a>)
  
  This may cause an ugly display of notls_verify in the output of /SERVER LIST, even on plain-text connection, on old configs. Kindly remove the "tls_verify = "no";" entries from your config file manually.
- Irssi will now attempt STARTTLS if advertised (<a href="https://github.com/irssi/irssi/issues/1170" title="use starttls / enable tls_verify">#1170</a>, <a href="https://github.com/irssi/irssi/issues/1312" title="slightly improve nocap detection">#1312</a>, <a href="https://github.com/ailin-nemui/irssi/issues/19" title="fix reading of starttls = ''no'' in config">an#19</a>)
  
  Use -disallow_starttls if you absolutely do not want this
  
  In order to check for a STARTTLS advertisement, Irssi will now wait for a response (even an error) to CAP LS 302. If your bouncer/server does not want to communicate before receiving USER/PASS at all, use -nocap to disable the CAP check.
- Channel sync requests (WHO, MODE) are now sent "later" than user commands. This should improve responsiveness to user commands in the autojoin phase (<a href="https://github.com/ailin-nemui/irssi/issues/26" title="send channel sync requests ''later'' in the command queue">an#26</a>, <a href="https://github.com/ailin-nemui/irssi/issues/32" title="queue disorder">an#32</a>, <a href="https://github.com/ailin-nemui/irssi/issues/33" title="fix queue bug">an#33</a>)
- Irssi is now using full paths in #include directives and consequently does not add all directories to the include path anymore (<a href="https://github.com/irssi/irssi/issues/1040" title="Use full paths to includes">#1040</a>)
- The Build System was ported to Meson (<a href="https://github.com/irssi/irssi/issues/1064" title="meson build support">#1064</a>, <a href="https://github.com/irssi/irssi/issues/1065" title="Misc Meson Fixes">#1065</a>, <a href="https://github.com/irssi/irssi/issues/1068" title="Improve Meson documentation">#1068</a>, <a href="https://github.com/irssi/irssi/issues/1071" title="carry rpath to working perl test">#1071</a>, <a href="https://github.com/irssi/irssi/issues/1072" title="Add ''automatically generated by configure'' comments to source">#1072</a>, <a href="https://github.com/irssi/irssi/issues/1073" title="manually maintain irc loader">#1073</a>, <a href="https://github.com/irssi/irssi/issues/1074" title="Link to Ninja site and use HTTPS for Meson site">#1074</a>, <a href="https://github.com/irssi/irssi/issues/1075" title="do not use ?: to stay compatible with meson 0.49">#1075</a>, <a href="https://github.com/irssi/irssi/issues/1084" title="fix build system debug config to include -fno-omit-frame-pointer">#1084</a>, <a href="https://github.com/irssi/irssi/issues/1085" title="fix glib version dependency in meson">#1085</a>, <a href="https://github.com/irssi/irssi/issues/1118" title="Add a new meson option : -Dstatic-dependency=yes to use static dependencies">#1118</a>, <a href="https://github.com/irssi/irssi/issues/1166" title="fix perl module build on openbsd">#1166</a>, <a href="https://github.com/irssi/irssi/issues/1223" title="Compiling fails with capsicum enabled on FreeBSD 12.1 and 13-CURRENT using meson">#1223</a>, <a href="https://github.com/irssi/irssi/issues/1224" title="Fix meson capsicum">#1224</a>, <a href="https://github.com/irssi/irssi/issues/1245" title="use cc.links in meson.build to fix regression of meson 0.56">#1245</a>, <a href="https://github.com/irssi/irssi/issues/1313" title="downgrade meson in github actions">#1313</a>, <a href="https://github.com/irssi/irssi/issues/1314" title="fix build with meson 0.58.0">#1314</a>, <a href="https://github.com/ailin-nemui/irssi/issues/31" title="add a PACKAGE_VERSION override for meson">an#31</a>)
- Scriptassist was changed to use a YAML database (<a href="https://github.com/irssi/irssi/issues/1163" title="update docs and sync scriptassist">#1163</a>)
  
  It will tell you when you need to update your setting
- /BIND shows all partial matches (<a href="https://github.com/irssi/irssi/issues/1155" title="rewrite how /bind searches for bindings when listing them">#1155</a>)
- Cleanup of unused functions (<a href="https://github.com/irssi/irssi/issues/1017" title="Remove unused functions">#1017</a>, <a href="https://github.com/irssi/irssi/issues/1132" title="Remove an unused function and deprecate another">#1132</a>, <a href="https://github.com/irssi/irssi/issues/1145" title="remove GTimeVal following glib 2.61.2 deprecation">#1145</a>, <a href="https://github.com/irssi/irssi/issues/1182" title="remove some old compat code">#1182</a>, <a href="https://github.com/irssi/irssi/issues/1246" title="correct wrong function prefixes">#1246</a>, <a href="https://github.com/irssi/irssi/issues/1264" title="correct two more wrong prefixes">#1264</a>)
  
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

(v1-3-0-an-additions)=
### Additions

- Add MSGLEVEL_HIDDEN to Perl (<a href="https://github.com/irssi/irssi/issues/1044" title="Make MSGLEVEL_HIDDEN accessible from scripts">#1044</a>)
- Add $view->set_hidden_level and $view->remove_lines_by_level to Perl (<a href="https://github.com/irssi/irssi/issues/1026" title="add access to set hidden_level from perl">#1026</a>)
- Add a /SET scrollback_max_age setting (<a href="https://github.com/irssi/irssi/issues/1022" title="Implement a method to delete messages older than given time in scroll…">#1022</a>). By Heikki Orsila
- Add /SET actlist_prefer_window_name (<a href="https://github.com/irssi/irssi/issues/1025" title="Add setting to choose between window name and visible name in actlist">#1025</a>)
- Add -window option to /CAT (<a href="https://github.com/irssi/irssi/issues/1023" title="Add -out parameter to /CAT">#1023</a>, <a href="https://github.com/irssi/irssi/issues/1159" title="Make sure witem exists in cmd_cat when using -window">#1159</a>)
- Add an option to list specific sections with
  
  
      /SET -section lookandfeel
  
  (<a href="https://github.com/irssi/irssi/issues/1048" title="Make it possible to list specific section with /set">#1048</a>)
- Add support for IRCv3 CAP LS 302 (<a href="https://github.com/irssi/irssi/issues/1091" title="enable irc cap ls 302">#1091</a>)
- Add a new "print noformat" signal that goes together with "print format" (<a href="https://github.com/irssi/irssi/issues/1088" title="add a new ''print noformat'' signal to be emitted on printtext">#1088</a>, <a href="https://github.com/irssi/irssi/issues/1192" title="add ''print format'' signal to perl">#1192</a>)
- Add support for IRCv3 extended-join. /SET show_extended_join to enable (<a href="https://github.com/irssi/irssi/issues/1097" title="use extended-join capability">#1097</a>, <a href="https://github.com/irssi/irssi/issues/1107" title="make extended account info visible and formattable">#1107</a>, <a href="https://github.com/irssi/irssi/issues/1124" title="fix crash in join due to incorrect free">#1124</a>)
  
  There are two new /FORMATs, join_extended and join_extended_account, that theme writers need to take into account if desired.
- Add support for IRCv3 setname (<a href="https://github.com/irssi/irssi/issues/1093" title="request the setname capability">#1093</a>, <a href="https://github.com/irssi/irssi/issues/1104" title="fix crash in setname">#1104</a>, <a href="https://github.com/irssi/irssi/issues/1254" title="undraft setname capability">#1254</a>, <a href="https://gitlab.com/irssi/irssi/issues/33">GL#33</a>)
- Add support for IRCv3 account-notify (<a href="https://github.com/irssi/irssi/issues/1100" title="refactor quit message into a separate function">#1100</a>, <a href="https://github.com/irssi/irssi/issues/1098" title="use account-notify capability">#1098</a>, <a href="https://gitlab.com/irssi/irssi/issues/33">GL#33</a>, <a href="https://github.com/irssi/irssi/issues/1105" title="fix crashes when nick is missing">#1105</a>, <a href="https://github.com/irssi/irssi/issues/1131" title="missing free in nicklist/account">#1131</a>). Credit to oss-fuzz /SET show_account_notify to enable
- Add support for IRCv3 invite-notify (<a href="https://github.com/irssi/irssi/issues/1094" title="show invites of other users when provided">#1094</a>)
- Add support for receiving IRCv3 message-tags (<a href="https://github.com/irssi/irssi/issues/576" title="Minimal message-tags handling - just skip the @ part">#576</a>, <a href="https://github.com/irssi/irssi/issues/1090" title="incoming irc message tags support">#1090</a>)
- Add support for sending IRCv3 message-tags (<a href="https://github.com/irssi/irssi/issues/1092" title="sending of tag messages and customisable maximum irc message length">#1092</a>, <a href="https://github.com/ailin-nemui/irssi/issues/34" title="remove oragono.io/maxline-2">an#34</a>)
- Enable the znc.in/self-message CAP by default (<a href="https://github.com/irssi/irssi/issues/1123" title="enable self-message support">#1123</a>)
- Add support for IRCv3 away-notify. /SET away_notify_public to enable (<a href="https://github.com/irssi/irssi/issues/1099" title="support cap away-notify">#1099</a>, <a href="https://gitlab.com/irssi/irssi/issues/33">GL#33</a>, <a href="https://github.com/irssi/irssi/issues/1105" title="fix crashes when nick is missing">#1105</a>)
- Add support for IRCv3 chghost (<a href="https://github.com/irssi/irssi/issues/1096" title="add chghost capability support">#1096</a>, <a href="https://gitlab.com/irssi/irssi/issues/33">GL#33</a>, <a href="https://github.com/irssi/irssi/issues/1105" title="fix crashes when nick is missing">#1105</a>)
  
  For servers with broken chghost implementation that fill the status window with host changed messages, one may add "quote cap req -chghost" to the -autosendcmd or, if the host change messages are entirely undesired, "/format -delete host_changed"
- Add support for IRCv3 server-time. /SET show_server_time to enable (<a href="https://github.com/irssi/irssi/issues/1108" title="implement server-time">#1108</a>)
- Add support for logging IRCv3 server-time. /SET log_server_time to disable (<a href="https://github.com/irssi/irssi/issues/1318" title="When connecting to ZNC show_server_time=on shows a different timestamp in client vs in logs">#1318</a>, <a href="https://github.com/ailin-nemui/irssi/issues/16" title="add a log_server_time setting">an#16</a>)
- Add IRCv3 features to signals.txt (<a href="https://github.com/irssi/irssi/issues/1111" title="add various new message events to signals.txt">#1111</a>)
  
  In particular, "message join" now takes 2 additional arguments, script and module authors must beware of this change.
- Show the unignore time in /IGNORE output (<a href="https://github.com/irssi/irssi/issues/1158" title="-time was missing in /ignore output and made it human-readable">#1158</a>, <a href="https://github.com/irssi/irssi/issues/1161" title="unignore_time can not be NULL, check for 0 instead">#1161</a>)
- Add /SET quit_on_hup to make the behaviour of SIGHUP configurable (<a href="https://github.com/irssi/irssi/issues/828" title="irssi fails to close when launched embedded in a terminal">#828</a>, <a href="https://github.com/irssi/irssi/issues/1169" title="Added option to quit in SIGHUP">#1169</a>). By Pinguin1234
- Support numeric 489 as ERR_SECUREONLYCHAN (<a href="https://github.com/irssi/irssi/issues/1193" title="Support numeric 489 as ERR_SECUREONLYCHAN">#1193</a>, <a href="https://github.com/irssi/irssi/issues/1196" title="Add better support for numeric 489 ERR_SECUREONLYCHAN along with a print format">#1196</a>). By Michael Hansen
- Improve support for building Irssi in Termux-Android with Meson (<a href="https://github.com/irssi/irssi/issues/1199" title="Add support for building in Termux-Android in meson">#1199</a>)
- Add usermode key to Irssi::Irc::Chatnet in Perl (<a href="https://github.com/irssi/irssi/issues/1288" title="add IRC_CHATNET_REC->usermode to perl chatnet hashes">#1288</a>). By Jessica Sophie Porter
- Add format_string_expand and format_string_unexpand functions to Perl (<a href="https://github.com/irssi/irssi/issues/1286" title="add format_string_expand and format_string_unexpand methods to Perl">#1286</a>)
- Add ...->format_create_dest(...)->printformat("format", args...) and ...->printformat_module("module", "format", args...) methods to Perl (<a href="https://github.com/irssi/irssi/issues/1284" title="printformats on TextDest and other modules">#1284</a>)
  
  You can avoid any CORE::GLOBAL::caller hacks using the printformat_module method, especially sind that hack was not safe during signal emissions
- Add tracking of user accounts in the channel nicklist using WHOX on join (<a href="https://github.com/irssi/irssi/issues/1250" title="better account tracking">#1250</a>)
- Add auto-loading of the Perl and otr module from /SET autoload_modules (<a href="https://github.com/irssi/irssi/issues/1295" title="autoload modules from default setting">#1295</a>)
- Add /IGNORE ... NOHILIGHT to ignore some hilights (<a href="https://github.com/irssi/irssi/issues/1260" title="add /IGNORE ... NOHILIGHT to ignore some hilights">#1260</a>)
- Do not beep on hidden lines with /SET beep_msg_level ... -HIDDEN (<a href="https://github.com/irssi/irssi/issues/1259" title="do not beep on hidden lines with /set beep_msg_level ... -hidden">#1259</a>)
- Added /CS, /MS, /NS, and /OS aliases to the default config (<a href="https://github.com/irssi/irssi/issues/1316" title="Add aliases for ns, ms, os, cs shorthand commands supported by many servers to message services easily">#1316</a>). By Mathis Beer
- Allow -tls_ca{file,path} '' to unset an argument (<a href="https://github.com/irssi/irssi/issues/730" title="-tls_capath and -tls_cafile imply -tls_verify, break -notls_verify and -notls">#730</a>, <a href="https://github.com/irssi/irssi/issues/1060" title="disable tls when using -notls">#1060</a>, <a href="https://github.com/ailin-nemui/irssi/issues/30" title="Allow -tls_ca{file,path} '' to unset an argument">an#30</a>)
- Add a "server outgoing modify" signal to intercept outgoing messages (<a href="https://github.com/irssi/irssi/issues/1148" title="Add a ''server outgoing'' signal mirroring ''server incoming''">#1148</a>, <a href="https://github.com/irssi/irssi/issues/1151" title="Add a ''server outgoing'' signal mirroring ''server incoming''">#1151</a>, <a href="https://github.com/ailin-nemui/irssi/issues/15" title="Add a ''server outgoing modify'' signal to intercept outgoing messages">an#15</a>, <a href="https://github.com/ailin-nemui/irssi/issues/43" title="remove newline from ''server outgoing modify''">an#43</a>). Original by JustAnotherArchivist

(v1-3-0-an-fixes)=
### Fixes

- remove some hard-coded 510 byte assumptions (<a href="https://github.com/irssi/irssi/issues/1086" title="increase disconnect buffer and get rid of some magic 510 values">#1086</a>)
- Several fixes for error checks in SSL (<a href="https://github.com/irssi/irssi/issues/944" title="Wrong Error Check position in function SSL_get_peer_certificate()">#944</a>, <a href="https://github.com/irssi/irssi/issues/1037" title="Move NULL check for cert above pubkey">#1037</a>, <a href="https://github.com/irssi/irssi/issues/943" title="Missing Error Check in function BIO_read()">#943</a>, <a href="https://github.com/irssi/irssi/issues/1036" title="Check return value of BIO_read() in set_pubkey_info()">#1036</a>). Reported by Chi Li
- Wrong variable tested in mask_match (<a href="https://github.com/irssi/irssi/issues/902" title="masks.c:71]: (style) Same expression on both sides of '&&'.">#902</a>, <a href="https://github.com/irssi/irssi/issues/1035" title="Add missing NULL check in mask_match()">#1035</a>)
- Fix bug where irssi-proxy with `?`-port would not reconnect (<a href="https://github.com/irssi/irssi/issues/1041" title="fix reconnect of multiplexed proxy">#1041</a>)
- Allow shrinking of /SET rawlog_lines (<a href="https://github.com/irssi/irssi/issues/957" title="Improve rawlog performance">#957</a>, <a href="https://github.com/irssi/irssi/issues/1020" title="allow rawlog-buffer to shrink again after lowering ''rawlog_lines''">#1020</a>). By Marcus "Teschi" Prinz
- Fix /WINDOW BALANCE warning (<a href="https://github.com/irssi/irssi/issues/1054" title="fe-text/mainwindows: fix /window balance warning">#1054</a>)
- fix overflow when first command history entry expires (<a href="https://github.com/irssi/irssi/issues/1070" title="fix small overflow">#1070</a>)
- begin modularising IRC module (<a href="https://github.com/irssi/irssi/issues/1067" title="modularise irc component">#1067</a>, <a href="https://github.com/irssi/irssi/issues/1112" title="Irssi::chatnets returns raw pointers instead of objects">#1112</a>, <a href="https://github.com/irssi/irssi/issues/1113" title="revert the change to perl-common that would stop it from creating ghost chatnets">#1113</a>)
- fix some memory leaks in /DCC RESUME and settings_add (<a href="https://github.com/irssi/irssi/issues/1077" title="Fix memory leaks">#1077</a>). By Zero King
- fix cut-off text with theme_indent module and /SET indent_always OFF (<a href="https://github.com/irssi/irssi/issues/1078" title="fix cut off text with theme-indent and /set indent_always off">#1078</a>)
- fix the cap_queue order (<a href="https://github.com/irssi/irssi/issues/1095" title="fix cap queue order">#1095</a>)
- add reference counted strings (<a href="https://github.com/irssi/irssi/issues/1089" title="implement reference counted strings">#1089</a>)
- Fix irc_op_public messages not triggering hilights (<a href="https://github.com/irssi/irssi/issues/354" title="STATUSMSG interferes with hilights">#354</a>, <a href="https://github.com/irssi/irssi/issues/891" title="Hilights don't work when the message is sent to @#channel">#891</a>, <a href="https://github.com/irssi/irssi/issues/1129" title="#354 Fix hilight behavior for STATUSMSG">#1129</a>). By Dan Collins
- Fix /IGNORE not setting the right level in irc_op_public messages (<a href="https://github.com/irssi/irssi/issues/1280" title="fix level uninitialised">#1280</a>). Credit to oss-fuzz
- Fix GTimeVal deprecation (<a href="https://github.com/irssi/irssi/issues/1141" title="Fix some glib deprecation warnings">#1141</a>, <a href="https://github.com/irssi/irssi/issues/1144" title=" warning: ‘GTimeVal’ is deprecated: Use 'GDateTime' instead [-Wdeprecated-declarations]">#1144</a>, <a href="https://github.com/irssi/irssi/issues/1145" title="remove GTimeVal following glib 2.61.2 deprecation">#1145</a>, <a href="https://github.com/irssi/irssi/issues/1350" title="max_lag broken in 1.3">#1350</a>, <a href="https://github.com/ailin-nemui/irssi/issues/44" title="fix max_lag disconnect">an#44</a>)
  
  If multi-version compatibility is desired, module authors can find an example of backwards compatible code in cdidier/irssi-xmpp#53
- Fix /IGNORE ... MODES NO_ACT not working (<a href="https://github.com/irssi/irssi/issues/1164" title="fix /ignore ... MODES NO_ACT not working">#1164</a>)
- Deprecated -ssl* options are hidden from tab completion (<a href="https://github.com/irssi/irssi/issues/1171" title="hide the deprecated -ssl options from completion">#1171</a>)
- Make /SET actlist_sort a choice type (<a href="https://github.com/irssi/irssi/issues/1198" title="make actlist_sort a choice type now that we have it">#1198</a>)
- Fix crash from self-unloading script (<a href="https://github.com/irssi/irssi/issues/1206" title="Fix crash from self-unloading script">#1206</a>). By Thomas Stagner
- Fix crash during Perl signal emission (<a href="https://github.com/irssi/irssi/issues/1233" title="memory corruption in Perl stack during signal emission">#1233</a>, <a href="https://github.com/irssi/irssi/issues/1234" title="Copy Perl signal arguments prior to running callbacks">#1234</a>)
- Fix a case where empty lines or comments inside channels or servers in the config would confuse Irssi (<a href="https://github.com/irssi/irssi/issues/1062" title="Error on loading broken servers blocks in the config">#1062</a>, <a href="https://github.com/irssi/irssi/issues/1242" title="config_node_find: assertion 'is_node_list(node)' failed on empty line in servers block">#1242</a>, <a href="https://github.com/irssi/irssi/issues/1243" title="ignore comments and abort irssi on servers and channels config errors">#1243</a>)
- Fix reported freezing in DCC GET on slow disks (<a href="https://github.com/irssi/irssi/issues/159" title="Freezing when receiving dcc">#159</a>, <a href="https://github.com/irssi/irssi/issues/1271" title="Update dcc-get.c">#1271</a>)
- Fix message-tags parsing (<a href="https://github.com/irssi/irssi/issues/1274" title="skip parsing empty tags">#1274</a>, <a href="https://github.com/irssi/irssi/issues/1275" title="stop parsing on lone tag escape">#1275</a>). Credit to oss-fuzz
- Fail redirects when receiving numeric 263 (RPL_TRYAGAIN) in response to /WHO (<a href="https://github.com/irssi/irssi/issues/1283" title="fail redirects on EFNet/freenode 263">#1283</a>)
- Some updates to .gitignore (<a href="https://github.com/irssi/irssi/issues/1302" title="Ignore files generated by ./autogen.sh">#1302</a>). By Rene Kita
- Fix build on operating systems with X/Open Curses, version 2 (<a href="https://github.com/irssi/irssi/issues/1305" title="Fix compat with NetBSD libcurses by using tiparm() instead of tparm()">#1305</a>, <a href="https://github.com/irssi/irssi/issues/1308" title="Fix build on operating systems with X/Open Curses, version 2">#1308</a>). By Nia Alarie (Regression introduced with <a href="https://github.com/irssi/irssi/issues/1290" title="Add a check for term.h">#1290</a>, alternative fix for Irssi 1.2.3 no-term.h.patch)
- Fix otr module not using g_strndup, e.g. on Solaris 10 (<a href="https://github.com/irssi/irssi/issues/1315" title="Use g_strndup, strndup is not available on old platforms">#1315</a>). By Claes Nästén
- Fix cursor getting stuck for auto completions that changes case (<a href="https://github.com/irssi/irssi/issues/1176" title="cursor not advancing after auto-completion">#1176</a>, <a href="https://github.com/irssi/irssi/issues/1322" title="Fix cursor getting stuck for auto completions that changes case">#1322</a>, <a href="https://github.com/ailin-nemui/irssi/issues/8" title="Fix cursor getting stuck for auto completions that changes case">an#8</a>). By ffrogman
- Restore operation of tag/* in /SET activity_hide_targets (<a href="https://github.com/irssi/irssi/issues/1337" title="Allow tag/* in activity_hide_targets">#1337</a>, <a href="https://github.com/ailin-nemui/irssi/issues/11" title="Allow tag/* in activity_hide_targets">an#11</a>) nb. the ::all syntax was working in Irssi 1.1 and 1.2 (and continues to work)
- Fix /SERVER ADD -matrix -network my_matrix_network (<a href="https://github.com/ailin-nemui/irssi/issues/12" title="can do /server add -matrix -network my_matrix_network">an#12</a>). By Andrej Kacian
- Fix /SERVER ADD creating duplicated entries in the config file (<a href="https://github.com/irssi/irssi/issues/1317" title="Editing server ports broken / Config with 2 servers doesn't self-correct, only 1 server in /server list">#1317</a>, <a href="https://github.com/ailin-nemui/irssi/issues/22" title="Something with server add">an#22</a>, <a href="https://github.com/ailin-nemui/irssi/issues/41" title="fix /server modify port argument order">an#41</a>)
- Fix critical when SASL user is set and SASL password is empty (<a href="https://github.com/irssi/irssi/issues/1325" title="critical when SASL user is set and SASL password is empty">#1325</a>, <a href="https://github.com/ailin-nemui/irssi/issues/21" title="only enable sasl plain when username and password are set">an#21</a>)
- Misc fixes (<a href="https://github.com/irssi/irssi/issues/1106" title="increase abi for the recently commited changes">#1106</a>, <a href="https://github.com/irssi/irssi/issues/1141" title="Fix some glib deprecation warnings">#1141</a>, <a href="https://github.com/irssi/irssi/issues/1272" title="update deprecated GLib symbol">#1272</a>, <a href="https://github.com/irssi/irssi/issues/1297" title="missing strdup on netsplits w/o chan">#1297</a>, <a href="https://github.com/ailin-nemui/irssi/issues/35" title="duplicate issue in NEWS">an#35</a>)
- Fuzz fixes (<a href="https://github.com/irssi/irssi/issues/1116" title="fix warning in fe-fuzz/server-fuzz">#1116</a>, <a href="https://github.com/irssi/irssi/issues/1117" title="limit special-vars alignment memory to not exhaust fuzzer">#1117</a>, <a href="https://github.com/irssi/irssi/issues/1119" title="add some dummy objects to server-fuzz">#1119</a>, <a href="https://github.com/irssi/irssi/issues/1125" title="add new meson build option -Dfuzzer-link-language=cpp for oss-fuzz">#1125</a>, <a href="https://github.com/irssi/irssi/issues/1126" title="silence glib log output during fuzzing on oss-fuzz">#1126</a>, <a href="https://github.com/ailin-nemui/irssi/issues/20" title="use an internal build of openssl when fuzzer is enabled">an#20</a>)
- Build system fixes (<a href="https://github.com/irssi/irssi/issues/1101" title="fix autotools build">#1101</a>, <a href="https://github.com/irssi/irssi/issues/1102" title="fix wrong version in version-date when building git with merges of old commits on top">#1102</a>, <a href="https://github.com/irssi/irssi/issues/1069" title="Unnecessary -Wall">#1069</a>, <a href="https://github.com/irssi/irssi/issues/1140" title="meson.build: Remove unnecessary -Wall">#1140</a>, <a href="https://github.com/irssi/irssi/issues/1181" title="build fixes when using install-glib and on openbsd">#1181</a>, <a href="https://github.com/irssi/irssi/issues/1253" title="put proper versions in PACKAGE_VERSION">#1253</a>)
- Sync docs and scripts (<a href="https://github.com/ailin-nemui/irssi/issues/39" title="run syncdocs.sh and syncscripts.sh">an#39</a>)
- Text and Help updates
  - add -tls_* options to manual (<a href="https://github.com/irssi/irssi/issues/1029" title="Improve SSL Documentation">#1029</a>, <a href="https://github.com/irssi/irssi/issues/1030" title="Add tls_* options to manual">#1030</a>). By Jacob V. Rasmussen
  - missing targets in /MSG (<a href="https://github.com/irssi/irssi/issues/1032" title="Add special targets to help">#1032</a>)
  - wrong parameter in /ECHO (<a href="https://github.com/irssi/irssi/issues/1024" title="Remove unused parameter to /ECHO">#1024</a>)
  - Spelling in OTR (<a href="https://github.com/irssi/irssi/issues/1047" title="Syntax Issue">#1047</a>). By David Gall
  - Clarify statusbar priority (<a href="https://github.com/irssi/irssi/issues/1049" title="Clarify statusbar priorities">#1049</a>). By Marius Gedminas
  - Document get_irssi_dir in Perl (<a href="https://github.com/irssi/irssi/issues/1051" title="Document Irssi::get_irssi_dir()">#1051</a>, <a href="https://github.com/irssi/irssi/issues/1052" title="Document Irssi::get_irssi_dir()">#1052</a>). By Alex Shafer
  - typo in /HILIGHT help (<a href="https://github.com/irssi/irssi/issues/1081" title="hilight.in: fix typo the->to">#1081</a>). By DFrostByte
  - improved clarity of your_nick_owned (<a href="https://github.com/irssi/irssi/issues/1138" title="Improve clarity of nick in use message">#1138</a>). By Mike Quin
  - Update some URLs to https (<a href="https://github.com/irssi/irssi/issues/1163" title="update docs and sync scriptassist">#1163</a>)
  - Add documentation for escaping some characters (<a href="https://github.com/irssi/irssi/issues/1329" title="Documentation/help:  clarification for `sendcmd` arguments is needed">#1329</a>, <a href="https://github.com/irssi/irssi/issues/1330" title="Add documentation for  escaping some characters">#1330</a>, <a href="https://github.com/ailin-nemui/irssi/issues/9" title="Add documentation for  escaping some characters">an#9</a>). By Guntbert Reiter
  - Fix some typos (<a href="https://github.com/irssi/irssi/issues/1336" title="Fix minor typos in help text">#1336</a>, <a href="https://github.com/ailin-nemui/irssi/issues/10" title="Fix minor typos in help text">an#10</a>). By Francis Mteo
  - Document $abiversion and parse_special (<a href="https://github.com/ailin-nemui/irssi/issues/38" title="update docs">an#38</a>). By bw1
- Infrastructure updates:
  - Support for Github Actions (<a href="https://github.com/irssi/irssi/issues/1039" title="Add code to support Github Actions">#1039</a>, <a href="https://github.com/irssi/irssi/issues/1103" title="Migrate push workflow to yaml">#1103</a>, <a href="https://github.com/irssi/irssi/issues/1160" title="Use github actions to test PRs">#1160</a>, <a href="https://github.com/irssi/irssi/issues/1212" title="update github actions/checkout to new branch">#1212</a>, <a href="https://github.com/irssi/irssi/issues/1231" title="keep up with github-actions changes">#1231</a>, <a href="https://github.com/irssi/irssi/issues/1252" title="fix autotools build and package the meson.build files">#1252</a>, <a href="https://github.com/irssi/irssi/issues/1261" title="unfix breakage in python setuptools">#1261</a>, <a href="https://github.com/ailin-nemui/irssi/issues/40" title="update github actions ubuntu version to 18.04 and meson to <0.60.0">an#40</a>)
  - Run clang-format on pull requests (<a href="https://github.com/irssi/irssi/issues/1172" title="run clang-format as a pull request hook">#1172</a>, <a href="https://github.com/irssi/irssi/issues/1173" title="Fix clang-format checker on empty diff">#1173</a>, <a href="https://github.com/irssi/irssi/issues/1184" title="also check xs files in the clang-format github action">#1184</a>, <a href="https://github.com/irssi/irssi/issues/1230" title="fix clang-format-xs option parser by using getopt">#1230</a>, <a href="https://github.com/irssi/irssi/issues/1247" title="fix clang-format-xs formatting whole file">#1247</a>, <a href="https://github.com/irssi/irssi/issues/1287" title="update clang-format to clang-format-11, fixes enum bug">#1287</a>)
  - Run abidiff on pull requests (<a href="https://github.com/irssi/irssi/issues/1179" title="Check for abi compatibility using github actions">#1179</a>, <a href="https://github.com/irssi/irssi/issues/1195" title="also check XS abi in abi-diff github workflow">#1195</a>)
  - Test CI-Fuzz (<a href="https://github.com/irssi/irssi/issues/1279" title="Test CIFuzz offering">#1279</a>, <a href="https://github.com/irssi/irssi/issues/1304" title="fuzz test">#1304</a>, <a href="https://github.com/ailin-nemui/irssi/issues/17" title="Run CIFuzz docker manually">an#17</a>)
