# Irssi Documentation Index

## [[Ban|Ban]]
   [[ATTRIBUTES|Ban#ATTRIBUTES]]<br />
   [[METHODS|Ban#METHODS]]<br />
## [[Channel|Channel]]
   [[ATTRIBUTES|Channel#ATTRIBUTES]]<br />
   [[METHODS|Channel#METHODS]]<br />
   [[channels_join(channels, automatic)|Channel#channels_join(channels,_automatic)]]<br />
   [[destroy|Channel#destroy]]<br />
   [[bans|Channel#bans]]<br />
   [[ban_get_mask $nick|Channel#ban_get_mask_$nick]]<br />
   [[banlist_add $ban, $nick, $time|Channel#banlist_add_$ban,_$nick,_$time]]<br />
   [[banlist_remove $ban|Channel#banlist_remove_$ban]]<br />
   [[nick_insert $nick, $op, $voice, $send_massjoin|Channel#nick_insert_$nick,_$op,_$voice,_$send_massjoin]]<br />
   [[nick_remove $nick|Channel#nick_remove_$nick]]<br />
   [[nick_find $nick|Channel#nick_find_$nick]]<br />
   [[nick_find_mask $mask|Channel#nick_find_mask_$mask]]<br />
   [[nicks|Channel#nicks]]<br />
## [[Channel|Channel]]
   [[ATTRIBUTES|Channel#ATTRIBUTES]]<br />
   [[METHODS|Channel#METHODS]]<br />
## [[Chatnet|Chatnet]]
   [[ATTRIBUTES|Chatnet#ATTRIBUTES]]<br />
   [[METHODS|Chatnet#METHODS]]<br />
## [[Client|Client]]
   [[ATTRIBUTES|Client#ATTRIBUTES]]<br />
## [[Command|Command]]
   [[ATTRIBUTES|Command#ATTRIBUTES]]<br />
## [[Dcc|Dcc]]
   [[ATTRIBUTES|Dcc#ATTRIBUTES]]<br />
   [[Dcc-|Dcc#Dcc-]]<br />
   [[Dcc::Chat-|Dcc#Dcc::Chat-]]<br />
   [[Dcc::Get-|Dcc#Dcc::Get-]]<br />
   [[Dcc::Send-|Dcc#Dcc::Send-]]<br />
   [[METHODS|Dcc#METHODS]]<br />
   [[destroy|Dcc#destroy]]<br />
   [[chat_send $data|Dcc#chat_send_$data]]<br />
   [[ctcp_message $target, $notice, $msg|Dcc#ctcp_message_$target,_$notice,_$msg]]<br />
   [[close|Dcc#close]]<br />
   [[init_rec|Dcc#init_rec]]<br />
   [[reject|Dcc#reject]]<br />
## [[Formats|Formats]]
   [[COLOURS|Formats#COLOURS]]<br />
   [[VARIABLE SYNTAX|Formats#VARIABLE_SYNTAX]]<br />
      [[Some Examples:|Formats#Some_Examples:]]<br />
   [[ALIAS AND FORMAT TEMPLATE ARGUMENTS|Formats#ALIAS_AND_FORMAT_TEMPLATE_ARGUMENTS]]<br />
   [[EXPANDOS (SPECIAL VARIABLES)|Formats#EXPANDOS_(SPECIAL_VARIABLES)]]<br />
## [[Guide|Guide]]
   [[DESCRIPTION|Guide#DESCRIPTION]]<br />
   [[LOADING AND UNLOADING SCRIPTS|Guide#LOADING_AND_UNLOADING_SCRIPTS]]<br />
      [[File Locations|Guide#File_Locations]]<br />
         [[Autorunning Scripts|Guide#Autorunning_Scripts]]<br />
      [[Testing|Guide#Testing]]<br />
      [[Loading|Guide#Loading]]<br />
      [[Unloading|Guide#Unloading]]<br />
   [[ANATOMY OF A SCRIPT|Guide#ANATOMY_OF_A_SCRIPT]]<br />
      [[Preamble|Guide#Preamble]]<br />
   [[COMMONLY SCRIPTED TASKS|Guide#COMMONLY_SCRIPTED_TASKS]]<br />
      [[Modifying an input line before sending|Guide#Modifying_an_input_line_before_sending]]<br />
      [[Responding to a public message|Guide#Responding_to_a_public_message]]<br />
      [[Responding to a private message|Guide#Responding_to_a_private_message]]<br />
   [[USEFUL THINGS|Guide#USEFUL_THINGS]]<br />
      [[Dealing with Blocking IO|Guide#Dealing_with_Blocking_IO]]<br />
   [[Getting the Response Value of a Remote Command|Guide#Getting_the_Response_Value_of_a_Remote_Command]]<br />
   [[Getting the Response Value of a Local Command|Guide#Getting_the_Response_Value_of_a_Local_Command]]<br />
   [[Sharing Code Between Scripts|Guide#Sharing_Code_Between_Scripts]]<br />
      [[Using Signals|Guide#Using_Signals]]<br />
      [[Using Functions|Guide#Using_Functions]]<br />
   [[If In Doubt, Dump!|Guide#If_In_Doubt,_Dump!]]<br />
   [[Making Scripts Look Native|Guide#Making_Scripts_Look_Native]]<br />
      [[Provide Help|Guide#Provide_Help]]<br />
      [[Use Tab Completion|Guide#Use_Tab_Completion]]<br />
      [[Use Settings for Customisation|Guide#Use_Settings_for_Customisation]]<br />
      [[Use Subcommands to Group Script Functionality|Guide#Use_Subcommands_to_Group_Script_Functionality]]<br />
      [[Use Existing Formats for Consistency|Guide#Use_Existing_Formats_for_Consistency]]<br />
      [[Creating a new Statusbar Item|Guide#Creating_a_new_Statusbar_Item]]<br />
   [[THANKS|Guide#THANKS]]<br />
## [[Ignore|Ignore]]
   [[ATTRIBUTES|Ignore#ATTRIBUTES]]<br />
   [[METHODS|Ignore#METHODS]]<br />
   [[add_rec|Ignore#add_rec]]<br />
   [[update_rec|Ignore#update_rec]]<br />
## [[Internals|Internals]]
   [[Code Organisation|Internals#Code_Organisation]]<br />
      [[Design Hierarchy|Internals#Design_Hierarchy]]<br />
      [[Filesystem Layout|Internals#Filesystem_Layout]]<br />
   [[Mainloop|Internals#Mainloop]]<br />
   [[Signals, And Their Handling|Internals#Signals,_And_Their_Handling]]<br />
      [[Adding Signals|Internals#Adding_Signals]]<br />
      [[notes|Internals#notes]]<br />
   [[Curses and Terminals|Internals#Curses_and_Terminals]]<br />
   [[Input Processing (keybindings, etc)|Internals#Input_Processing_(keybindings,_etc)]]<br />
   [[Window Management|Internals#Window_Management]]<br />
   [[Formats, Abstracts, and Themes|Internals#Formats,_Abstracts,_and_Themes]]<br />
   [[Perl Scripting Support|Internals#Perl_Scripting_Support]]<br />
      [[Message Levels|Internals#Message_Levels]]<br />
## [[Irc|Irc]]
   [[TODO|Irc#TODO]]<br />
   [[METHODS|Irc#METHODS]]<br />
   [[Accessors|Irc#Accessors]]<br />
      [[dccs|Irc#dccs]]<br />
## [[Irssi|Irssi]]
   [[DESCRIPTION|Irssi#DESCRIPTION]]<br />
   [[EXPORTS|Irssi#EXPORTS]]<br />
   [[METHODS|Irssi#METHODS]]<br />
      [[Accessors|Irssi#Accessors]]<br />
         [[active_win|Irssi#active_win]]<br />
         [[windows|Irssi#windows]]<br />
         [[window_find_closest $name, $level|Irssi#window_find_closest_$name,_$level]]<br />
         [[window_find_item $name|Irssi#window_find_item_$name]]<br />
         [[window_item_find $name|Irssi#window_item_find_$name]]<br />
         [[window_find_level $level|Irssi#window_find_level_$level]]<br />
         [[window_find_name $name|Irssi#window_find_name_$name]]<br />
         [[window_find_refnum $refnum|Irssi#window_find_refnum_$refnum]]<br />
         [[window_refnum_next $refnum, $wrap|Irssi#window_refnum_next_$refnum,_$wrap]]<br />
         [[window_refnum_prev $refnum, $wrap|Irssi#window_refnum_prev_$refnum,_$wrap]]<br />
         [[windows_refnum_last|Irssi#windows_refnum_last]]<br />
         [[active_server|Irssi#active_server]]<br />
         [[servers|Irssi#servers]]<br />
         [[server_find_tag $tag|Irssi#server_find_tag_$tag]]<br />
         [[server_find_chatnet $chatnet|Irssi#server_find_chatnet_$chatnet]]<br />
         [[reconnects|Irssi#reconnects]]<br />
         [[channels|Irssi#channels]]<br />
         [[queries|Irssi#queries]]<br />
         [[commands|Irssi#commands]]<br />
         [[logs|Irssi#logs]]<br />
         [[ignores|Irssi#ignores]]<br />
         [[get_gui|Irssi#get_gui]]<br />
      [[File-associated Accessors|Irssi#File-associated_Accessors]]<br />
         [[get_irssi_binary|Irssi#get_irssi_binary]]<br />
         [[get_irssi_config|Irssi#get_irssi_config]]<br />
         [[get_irssi_dir|Irssi#get_irssi_dir]]<br />
      [[Signals|Irssi#Signals]]<br />
         [[Handling Signals|Irssi#Handling_Signals]]<br />
      [[Controlling Signal Propagation|Irssi#Controlling_Signal_Propagation]]<br />
         [[signal_emit $sig_name, @params|Irssi#signal_emit_$sig_name,_@params]]<br />
         [[signal_continue @params|Irssi#signal_continue_@params]]<br />
         [[signal_stop|Irssi#signal_stop]]<br />
         [[signal_stop_by_name $sig_name|Irssi#signal_stop_by_name_$sig_name]]<br />
      [[Registering New Signals|Irssi#Registering_New_Signals]]<br />
         [[signal_register $hashref|Irssi#signal_register_$hashref]]<br />
   [[Commands|Irssi#Commands]]<br />
      [[Registering Commands|Irssi#Registering_Commands]]<br />
         [[command_bind $cmd, $func, $category|Irssi#command_bind_$cmd,_$func,_$category]]<br />
         [[command_runsub $cmd, $data, $server, $item|Irssi#command_runsub_$cmd,_$data,_$server,_$item]]<br />
         [[command_unbind $cmd, $func|Irssi#command_unbind_$cmd,_$func]]<br />
      [[Invoking Commands|Irssi#Invoking_Commands]]<br />
         [[command $string|Irssi#command_$string]]<br />
      [[Parsing Command Arguments|Irssi#Parsing_Command_Arguments]]<br />
         [[command_set_options $cmd, $data|Irssi#command_set_options_$cmd,_$data]]<br />
         [[command_parse_options $cmd, $data|Irssi#command_parse_options_$cmd,_$data]]<br />
      [[Creating New Settings|Irssi#Creating_New_Settings]]<br />
         [[settings_add_str $section, $key, $def|Irssi#settings_add_str_$section,_$key,_$def]]<br />
         [[settings_add_int $section, $key, $def|Irssi#settings_add_int_$section,_$key,_$def]]<br />
         [[settings_add_bool $section, $key, $def|Irssi#settings_add_bool_$section,_$key,_$def]]<br />
         [[settings_add_time $section, $key, $def|Irssi#settings_add_time_$section,_$key,_$def]]<br />
         [[settings_add_level $section, $key, $def|Irssi#settings_add_level_$section,_$key,_$def]]<br />
         [[settings_add_size $section, $key, $def|Irssi#settings_add_size_$section,_$key,_$def]]<br />
      [[Retrieving Settings|Irssi#Retrieving_Settings]]<br />
         [[settings_get_str $key|Irssi#settings_get_str_$key]]<br />
         [[settings_get_int $key|Irssi#settings_get_int_$key]]<br />
         [[settings_get_bool $key|Irssi#settings_get_bool_$key]]<br />
         [[settings_get_time $key|Irssi#settings_get_time_$key]]<br />
         [[settings_get_level $key|Irssi#settings_get_level_$key]]<br />
         [[settings_get_size $key|Irssi#settings_get_size_$key]]<br />
      [[Modifying Settings|Irssi#Modifying_Settings]]<br />
         [[settings_set_str $key, $value|Irssi#settings_set_str_$key,_$value]]<br />
         [[settings_set_int $key, $value|Irssi#settings_set_int_$key,_$value]]<br />
         [[settings_set_bool $key, $value|Irssi#settings_set_bool_$key,_$value]]<br />
         [[settings_set_time $key, $value|Irssi#settings_set_time_$key,_$value]]<br />
         [[settings_set_level $key, $value|Irssi#settings_set_level_$key,_$value]]<br />
         [[settings_set_size $key, $value|Irssi#settings_set_size_$key,_$value]]<br />
         [[settings_remove $key|Irssi#settings_remove_$key]]<br />
      [[IO and Process Management|Irssi#IO_and_Process_Management]]<br />
         [[timeout_add $msecs, $func, $data|Irssi#timeout_add_$msecs,_$func,_$data]]<br />
         [[timeout_add_once $msecs, $func, $data|Irssi#timeout_add_once_$msecs,_$func,_$data]]<br />
         [[timeout_remove $tag|Irssi#timeout_remove_$tag]]<br />
         [[input_add $source, $condition, $func, $data|Irssi#input_add_$source,_$condition,_$func,_$data]]<br />
         [[input_remove $tag|Irssi#input_remove_$tag]]<br />
         [[pidwait_add $pid|Irssi#pidwait_add_$pid]]<br />
         [[pidwait_remove $pid|Irssi#pidwait_remove_$pid]]<br />
      [[Message Levels|Irssi#Message_Levels]]<br />
         [[level2bits $level|Irssi#level2bits_$level]]<br />
         [[bits2level $bits|Irssi#bits2level_$bits]]<br />
         [[combine_level $level, $str|Irssi#combine_level_$level,_$str]]<br />
      [[Themes|Irssi#Themes]]<br />
         [[themes_reload|Irssi#themes_reload]]<br />
         [[current_theme|Irssi#current_theme]]<br />
         [[theme_register $format_list_ref|Irssi#theme_register_$format_list_ref]]<br />
         [[Printing|Irssi#Printing]]<br />
         [[parse_special $str, $data, $flags|Irssi#parse_special_$str,_$data,_$flags]]<br />
      [[Expandos|Irssi#Expandos]]<br />
         [[expando_create $name, $func, $update_flags|Irssi#expando_create_$name,_$func,_$update_flags]]<br />
         [[expando_destroy $name|Irssi#expando_destroy_$name]]<br />
      [[Text GUI|Irssi#Text_GUI]]<br />
         [[gui_input_get_pos|Irssi#gui_input_get_pos]]<br />
         [[gui_input_set $str|Irssi#gui_input_set_$str]]<br />
         [[gui_input_set_pos $pos|Irssi#gui_input_set_pos_$pos]]<br />
         [[Getting the Input Field Contents|Irssi#Getting_the_Input_Field_Contents]]<br />
         [[gui_printtext $x, $y, $str|Irssi#gui_printtext_$x,_$y,_$str]]<br />
      [[Channels|Irssi#Channels]]<br />
         [[channel_find $channel|Irssi#channel_find_$channel]]<br />
      [[Ignores|Irssi#Ignores]]<br />
         [[ignore_add_rec $ignore|Irssi#ignore_add_rec_$ignore]]<br />
         [[ignore_update_rec $ignore|Irssi#ignore_update_rec_$ignore]]<br />
         [[ignore_check $nick, $host, $channel, $text, $level|Irssi#ignore_check_$nick,_$host,_$channel,_$text,_$level]]<br />
      [[Logging|Irssi#Logging]]<br />
         [[log_create_rec $fname, $level|Irssi#log_create_rec_$fname,_$level]]<br />
         [[log_find $fname|Irssi#log_find_$fname]]<br />
      [[Raw Logging|Irssi#Raw_Logging]]<br />
         [[rawlog_create|Irssi#rawlog_create]]<br />
         [[rawlog_set_size $lines|Irssi#rawlog_set_size_$lines]]<br />
      [[Chat-Nets|Irssi#Chat-Nets]]<br />
         [[chatnet_find $name|Irssi#chatnet_find_$name]]<br />
      [[Status Bars|Irssi#Status_Bars]]<br />
         [[statusbar_item_register $name, $value, $func|Irssi#statusbar_item_register_$name,_$value,_$func]]<br />
         [[statusbar_item_unregister $name|Irssi#statusbar_item_unregister_$name]]<br />
         [[statusbar_items_redraw $name|Irssi#statusbar_items_redraw_$name]]<br />
         [[statusbars_recreate_items|Irssi#statusbars_recreate_items]]<br />
## [[Line|Line]]
   [[ATTRIBUTES|Line#ATTRIBUTES]]<br />
   [[METHODS|Line#METHODS]]<br />
   [[get_text|Line#get_text]]<br />
   [[next|Line#next]]<br />
   [[prev|Line#prev]]<br />
## [[LineCache|LineCache]]
   [[ATTRIBUTES|LineCache#ATTRIBUTES]]<br />
   [[METHODS|LineCache#METHODS]]<br />
## [[LineInfo|LineInfo]]
   [[ATTRIBUTES|LineInfo#ATTRIBUTES]]<br />
   [[METHODS|LineInfo#METHODS]]<br />
## [[Log|Log]]
   [[ATTRIBUTES|Log#ATTRIBUTES]]<br />
   [[METHODS|Log#METHODS]]<br />
   [[update|Log#update]]<br />
   [[close|Log#close]]<br />
   [[start_logging|Log#start_logging]]<br />
   [[stop_logging|Log#stop_logging]]<br />
   [[item_add $type, $name, $server|Log#item_add_$type,_$name,_$server]]<br />
   [[item_destroy $item|Log#item_destroy_$item]]<br />
   [[item_find $type, $item, $server|Log#item_find_$type,_$item,_$server]]<br />
   [[write_rec|Log#write_rec]]<br />
## [[Logitem|Logitem]]
   [[ATTRIBUTES|Logitem#ATTRIBUTES]]<br />
   [[METHODS|Logitem#METHODS]]<br />
## [[MainWindow|MainWindow]]
   [[ATTRIBUTES|MainWindow#ATTRIBUTES]]<br />
   [[METHODS|MainWindow#METHODS]]<br />
## [[Module|Module]]
   [[Writing your own Module|Module#Writing_your_own_Module]]<br />
## [[Nick|Nick]]
   [[ATTRIBUTES|Nick#ATTRIBUTES]]<br />
   [[METHODS|Nick#METHODS]]<br />
## [[Notifylist|Notifylist]]
   [[ATTRIBUTES|Notifylist#ATTRIBUTES]]<br />
   [[METHODS|Notifylist#METHODS]]<br />
   [[ircnets_match $ircnet|Notifylist#ircnets_match_$ircnet]]<br />
## [[Process|Process]]
   [[ATTRIBUTES|Process#ATTRIBUTES]]<br />
   [[METHODS|Process#METHODS]]<br />
## [[Query|Query]]
   [[ATTRIBUTES|Query#ATTRIBUTES]]<br />
   [[METHODS|Query#METHODS]]<br />
## [[Rawlog|Rawlog]]
   [[ATTRIBUTES|Rawlog#ATTRIBUTES]]<br />
   [[METHODS|Rawlog#METHODS]]<br />
      [[destroy|Rawlog#destroy]]<br />
      [[get_lines|Rawlog#get_lines]]<br />
      [[open $filename|Rawlog#open_$filename]]<br />
      [[close|Rawlog#close]]<br />
      [[save $filename|Rawlog#save_$filename]]<br />
      [[input $str|Rawlog#input_$str]]<br />
      [[output $str|Rawlog#output_$str]]<br />
      [[redirect $str|Rawlog#redirect_$str]]<br />
## [[Reconnect|Reconnect]]
   [[ATTRIBUTES|Reconnect#ATTRIBUTES]]<br />
## [[Script|Script]]
## [[Server|Server]]
   [[ATTRIBUTES|Server#ATTRIBUTES]]<br />
   [[METHODS|Server#METHODS]]<br />
## [[Server|Server]]
   [[ATTRIBUTES|Server#ATTRIBUTES]]<br />
   [[METHODS|Server#METHODS]]<br />
      [[channels|Server#channels]]<br />
      [[queries|Server#queries]]<br />
      [[print $channel, $str, [$level]|Server#print_$channel,_$str,_[$level]]]<br />
      [[command $string|Server#command_$string]]<br />
      [[Connect::connect|Server#Connect::connect]]<br />
      [[disconnect|Server#disconnect]]<br />
      [[isnickflag $flag|Server#isnickflag_$flag]]<br />
      [[ischannel $data|Server#ischannel_$data]]<br />
      [[get_nick_flags|Server#get_nick_flags]]<br />
      [[send_message $target, $msg, $target_type|Server#send_message_$target,_$msg,_$target_type]]<br />
      [[netsplit_find $nick, $address|Server#netsplit_find_$nick,_$address]]<br />
      [[netsplit_find_channel $nick, $address, $channel|Server#netsplit_find_channel_$nick,_$address,_$channel]]<br />
      [[dcc_ctcp_message $target, $notice, $msg|Server#dcc_ctcp_message_$target,_$notice,_$msg]]<br />
      [[channel_find $channel|Server#channel_find_$channel]]<br />
      [[ignore_check $nick, $host, $channel, $text, $level|Server#ignore_check_$nick,_$host,_$channel,_$text,_$level]]<br />
      [[nicks_get_same $nick|Server#nicks_get_same_$nick]]<br />
   [[TODO:|Server#TODO:]]<br />
## [[Server|Server]]
## [[Signals|Signals]]
   [[DESCRIPTION|Signals#DESCRIPTION]]<br />
   [[USING SIGNALS|Signals#USING_SIGNALS]]<br />
   [[SIGNAL DEFINITIONS|Signals#SIGNAL_DEFINITIONS]]<br />
   [[Core|Signals#Core]]<br />
      [[chat-protocols.c|Signals#chat-protocols.c]]<br />
      [[channels.c|Signals#channels.c]]<br />
      [[chatnets.c|Signals#chatnets.c]]<br />
      [[commands.c|Signals#commands.c]]<br />
      [[ignore.c|Signals#ignore.c]]<br />
      [[log.c|Signals#log.c]]<br />
      [[modules.c|Signals#modules.c]]<br />
      [[nicklist.c|Signals#nicklist.c]]<br />
      [[pidwait.c|Signals#pidwait.c]]<br />
      [[queries.c|Signals#queries.c]]<br />
      [[rawlog.c|Signals#rawlog.c]]<br />
      [[server.c|Signals#server.c]]<br />
      [[settings.c|Signals#settings.c]]<br />
   [[IRC Core|Signals#IRC_Core]]<br />
      [[bans.c|Signals#bans.c]]<br />
      [[channels|Signals#channels]]<br />
      [[ctcp.c|Signals#ctcp.c]]<br />
      [[irc-log.c|Signals#irc-log.c]]<br />
      [[irc-nicklist.c|Signals#irc-nicklist.c]]<br />
      [[irc-servers.c|Signals#irc-servers.c]]<br />
      [[irc.c|Signals#irc.c]]<br />
      [[lag.c|Signals#lag.c]]<br />
      [[massjoin.c|Signals#massjoin.c]]<br />
      [[mode-lists.c|Signals#mode-lists.c]]<br />
      [[modes.c|Signals#modes.c]]<br />
      [[netsplit.c|Signals#netsplit.c]]<br />
   [[IRC Modules|Signals#IRC_Modules]]<br />
      [[dcc*.c|Signals#dcc*.c]]<br />
      [[autoignore.c|Signals#autoignore.c]]<br />
      [[flood.c|Signals#flood.c]]<br />
      [[notifylist.c|Signals#notifylist.c]]<br />
      [[proxy/listen.c|Signals#proxy/listen.c]]<br />
   [[Display (FE) Common|Signals#Display_(FE)_Common]]<br />
      [[completion.c|Signals#completion.c]]<br />
      [[fe-common-core.c|Signals#fe-common-core.c]]<br />
      [[fe-exec.c|Signals#fe-exec.c]]<br />
      [[fe-messages.c|Signals#fe-messages.c]]<br />
      [[keyboard.c|Signals#keyboard.c]]<br />
      [[printtext.c|Signals#printtext.c]]<br />
      [[themes.c|Signals#themes.c]]<br />
      [[window-activity.c|Signals#window-activity.c]]<br />
      [[window-items.c|Signals#window-items.c]]<br />
      [[windows.c|Signals#windows.c]]<br />
   [[Display (FE) IRC|Signals#Display_(FE)_IRC]]<br />
      [[fe-events.c|Signals#fe-events.c]]<br />
      [[fe-irc-messages.c|Signals#fe-irc-messages.c]]<br />
      [[fe-modes.c|Signals#fe-modes.c]]<br />
      [[dcc/fe-dcc-chat-messages.c|Signals#dcc/fe-dcc-chat-messages.c]]<br />
   [[Display (FE) Text|Signals#Display_(FE)_Text]]<br />
      [[gui-readline.c|Signals#gui-readline.c]]<br />
      [[gui-printtext.c|Signals#gui-printtext.c]]<br />
   [[Perl Scripting|Signals#Perl_Scripting]]<br />
## [[StatusbarItem|StatusbarItem]]
   [[ATTRIBUTES|StatusbarItem#ATTRIBUTES]]<br />
   [[METHODS|StatusbarItem#METHODS]]<br />
      [[default_handler $item, $get_size_only, $str, $data, $escape_vars|StatusbarItem#default_handler_$item,_$get_size_only,_$str,_$data,_$escape_vars]]<br />
## [[TextBufferView|TextBufferView]]
   [[ATTRIBUTES|TextBufferView#ATTRIBUTES]]<br />
   [[METHODS|TextBufferView#METHODS]]<br />
## [[TextDest|TextDest]]
   [[ATTRIBUTES|TextDest#ATTRIBUTES]]<br />
   [[METHODS|TextDest#METHODS]]<br />
      [[Irssi::UI::TextDest::print|TextDest#Irssi::UI::TextDest::print]]<br />
## [[TextUI|TextUI]]
## [[Textbuffer|Textbuffer]]
   [[ATTRIBUTES|Textbuffer#ATTRIBUTES]]<br />
   [[METHODS|Textbuffer#METHODS]]<br />
## [[Theme|Theme]]
   [[format_expand $theme, $format, $flags|Theme#format_expand_$theme,_$format,_$flags]]<br />
   [[get_format $theme, $module, $tag|Theme#get_format_$theme,_$module,_$tag]]<br />
   [[Loading and Testing|Theme#Loading_and_Testing]]<br />
   [[TEMPLATES|Theme#TEMPLATES]]<br />
   [[COLOURS|Theme#COLOURS]]<br />
## [[ThemeWriting|ThemeWriting]]
   [[Misc|ThemeWriting#Misc]]<br />
   [[Replacements|ThemeWriting#Replacements]]<br />
   [[Abstracts|ThemeWriting#Abstracts]]<br />
   [[Formats|ThemeWriting#Formats]]<br />
      [[fe-common/irc/dcc|ThemeWriting#fe-common/irc/dcc]]<br />
      [[fe-common/irc/notifylist|ThemeWriting#fe-common/irc/notifylist]]<br />
      [[fe-common/core|ThemeWriting#fe-common/core]]<br />
      [[fe-text|ThemeWriting#fe-text]]<br />
      [[fe-common/perl|ThemeWriting#fe-common/perl]]<br />
      [[fe-common/irc|ThemeWriting#fe-common/irc]]<br />
## [[UI|UI]]
   [[ATTRIBUTES|UI#ATTRIBUTES]]<br />
   [[METHODS|UI#METHODS]]<br />
## [[Window|Window]]
   [[ATTRIBUTES|Window#ATTRIBUTES]]<br />
   [[METHODS|Window#METHODS]]<br />
      [[Printing and Formatting|Window#Printing_and_Formatting]]<br />
         [[print $str, [$level]|Window#print_$str,_[$level]]]<br />
         [[format_get_text $module, $server, $target, $format_num, @rest|Window#format_get_text_$module,_$server,_$target,_$format_num,_@rest]]<br />
         [[gui_printtext_after $prev, $level, $str|Window#gui_printtext_after_$prev,_$level,_$str]]<br />
         [[last_line_insert|Window#last_line_insert]]<br />
         [[print_after $prev, $level, $str|Window#print_after_$prev,_$level,_$str]]<br />
         [[printformat $level, $format, @rest|Window#printformat_$level,_$format,_@rest]]<br />
      [[Window Management|Window#Window_Management]]<br />
         [[command $cmd|Window#command_$cmd]]<br />
         [[destroy|Window#destroy]]<br />
         [[set_active|Window#set_active]]<br />
         [[set_history $name|Window#set_history_$name]]<br />
         [[get_history_lines|Window#get_history_lines]]<br />
         [[change_server $server|Window#change_server_$server]]<br />
         [[set_refnum $refnum|Window#set_refnum_$refnum]]<br />
         [[set_name $name|Window#set_name_$name]]<br />
         [[set_level $level|Window#set_level_$level]]<br />
         [[activity $data_level, $hilight_color|Window#activity_$data_level,_$hilight_color]]<br />
         [[view|Window#view]]<br />
      [[Window Item Management|Window#Window_Item_Management]]<br />
         [[items|Window#items]]<br />
         [[item_add $item, $automatic|Window#item_add_$item,_$automatic]]<br />
         [[item_remove $item|Window#item_remove_$item]]<br />
         [[item_destroy $item|Window#item_destroy_$item]]<br />
         [[item_prev|Window#item_prev]]<br />
         [[item_next|Window#item_next]]<br />
         [[get_active_name|Window#get_active_name]]<br />
         [[item_find $server, $name|Window#item_find_$server,_$name]]<br />
## [[Windowitem|Windowitem]]
   [[ATTRIBUTES|Windowitem#ATTRIBUTES]]<br />
   [[METHODS|Windowitem#METHODS]]<br />
      [[print $str, $level|Windowitem#print_$str,_$level]]<br />
      [[printformat $level, $str, @args|Windowitem#printformat_$level,_$str,_@args]]<br />
      [[command $string|Windowitem#command_$string]]<br />
      [[set_active|Windowitem#set_active]]<br />
      [[change_server $server|Windowitem#change_server_$server]]<br />
      [[is_active|Windowitem#is_active]]<br />
      [[get_dcc $item|Windowitem#get_dcc_$item]]<br />
      [[window|Windowitem#window]]<br />
      [[window_create $automatic|Windowitem#window_create_$automatic]]<br />
      [[activity $data_level $hilight_colour|Windowitem#activity_$data_level_$hilight_colour]]<br />
      [[parse_special $str, $data, $flags|Windowitem#parse_special_$str,_$data,_$flags]]<br />
## [[complete_themes|complete_themes]]
   [[Introduction|complete_themes#Introduction]]<br />
   [[Misc|complete_themes#Misc]]<br />
   [[Replacements|complete_themes#Replacements]]<br />
   [[Abstracts|complete_themes#Abstracts]]<br />
   [[Formats|complete_themes#Formats]]<br />
      [[fe-common/irc/dcc|complete_themes#fe-common/irc/dcc]]<br />
      [[fe-common/irc/notifylist|complete_themes#fe-common/irc/notifylist]]<br />
      [[fe-common/core|complete_themes#fe-common/core]]<br />
      [[fe-text|complete_themes#fe-text]]<br />
      [[fe-common/perl|complete_themes#fe-common/perl]]<br />
      [[fe-common/irc|complete_themes#fe-common/irc]]<br />


# END OF INDEX
