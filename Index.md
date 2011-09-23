# Irssi Documentation Index

## [[Ban|Ban]]
&nbsp;&nbsp;&nbsp;[[ATTRIBUTES|Ban#wiki-ATTRIBUTES]]<br />
&nbsp;&nbsp;&nbsp;[[METHODS|Ban#wiki-METHODS]]<br />
## [[Channel|Channel]]
&nbsp;&nbsp;&nbsp;[[ATTRIBUTES|Channel#wiki-ATTRIBUTES]]<br />
&nbsp;&nbsp;&nbsp;[[METHODS|Channel#wiki-METHODS]]<br />
&nbsp;&nbsp;&nbsp;[[destroy|Channel#wiki-destroy]]<br />
&nbsp;&nbsp;&nbsp;[[bans|Channel#wiki-bans]]<br />
&nbsp;&nbsp;&nbsp;[[ban_get_mask $nick, $ban_type|Channel#wiki-ban_get_mask_$nick,_$ban_type]]<br />
&nbsp;&nbsp;&nbsp;[[banlist_add $ban, $nick, $time|Channel#wiki-banlist_add_$ban,_$nick,_$time]]<br />
&nbsp;&nbsp;&nbsp;[[banlist_remove $ban|Channel#wiki-banlist_remove_$ban]]<br />
&nbsp;&nbsp;&nbsp;[[nick_insert $nick, $op, $voice, $send_massjoin|Channel#wiki-nick_insert_$nick,_$op,_$voice,_$send_massjoin]]<br />
&nbsp;&nbsp;&nbsp;[[nick_remove $nick|Channel#wiki-nick_remove_$nick]]<br />
&nbsp;&nbsp;&nbsp;[[nick_find $nick|Channel#wiki-nick_find_$nick]]<br />
&nbsp;&nbsp;&nbsp;[[nick_find_mask $mask|Channel#wiki-nick_find_mask_$mask]]<br />
&nbsp;&nbsp;&nbsp;[[nicks|Channel#wiki-nicks]]<br />
## [[Channel|Channel]]
&nbsp;&nbsp;&nbsp;[[ATTRIBUTES|Channel#wiki-ATTRIBUTES]]<br />
&nbsp;&nbsp;&nbsp;[[METHODS|Channel#wiki-METHODS]]<br />
## [[Chatnet|Chatnet]]
&nbsp;&nbsp;&nbsp;[[ATTRIBUTES|Chatnet#wiki-ATTRIBUTES]]<br />
&nbsp;&nbsp;&nbsp;[[METHODS|Chatnet#wiki-METHODS]]<br />
## [[Client|Client]]
&nbsp;&nbsp;&nbsp;[[ATTRIBUTES|Client#wiki-ATTRIBUTES]]<br />
## [[Command|Command]]
&nbsp;&nbsp;&nbsp;[[ATTRIBUTES|Command#wiki-ATTRIBUTES]]<br />
## [[Dcc|Dcc]]
&nbsp;&nbsp;&nbsp;[[ATTRIBUTES|Dcc#wiki-ATTRIBUTES]]<br />
&nbsp;&nbsp;&nbsp;[[Dcc-|Dcc#wiki-Dcc-]]<br />
&nbsp;&nbsp;&nbsp;[[Dcc::Chat-|Dcc#wiki-Dcc::Chat-]]<br />
&nbsp;&nbsp;&nbsp;[[Dcc::Get-|Dcc#wiki-Dcc::Get-]]<br />
&nbsp;&nbsp;&nbsp;[[Dcc::Send-|Dcc#wiki-Dcc::Send-]]<br />
&nbsp;&nbsp;&nbsp;[[METHODS|Dcc#wiki-METHODS]]<br />
&nbsp;&nbsp;&nbsp;[[destroy|Dcc#wiki-destroy]]<br />
&nbsp;&nbsp;&nbsp;[[chat_send $data|Dcc#wiki-chat_send_$data]]<br />
&nbsp;&nbsp;&nbsp;[[ctcp_message $target, $notice, $msg|Dcc#wiki-ctcp_message_$target,_$notice,_$msg]]<br />
&nbsp;&nbsp;&nbsp;[[close|Dcc#wiki-close]]<br />
&nbsp;&nbsp;&nbsp;[[init_rec|Dcc#wiki-init_rec]]<br />
&nbsp;&nbsp;&nbsp;[[reject|Dcc#wiki-reject]]<br />
## [[Formats|Formats]]
&nbsp;&nbsp;&nbsp;[[COLOURS|Formats#wiki-COLOURS]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Local Colours|Formats#wiki-Local_Colours]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Colourising Text in IRC Messages|Formats#wiki-Colourising_Text_in_IRC_Messages]]<br />
&nbsp;&nbsp;&nbsp;[[VARIABLE SYNTAX|Formats#wiki-VARIABLE_SYNTAX]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Some Examples:|Formats#wiki-Some_Examples:]]<br />
&nbsp;&nbsp;&nbsp;[[ALIAS AND FORMAT TEMPLATE ARGUMENTS|Formats#wiki-ALIAS_AND_FORMAT_TEMPLATE_ARGUMENTS]]<br />
&nbsp;&nbsp;&nbsp;[[EXPANDOS (SPECIAL VARIABLES)|Formats#wiki-EXPANDOS_(SPECIAL_VARIABLES)]]<br />
## [[Guide|Guide]]
&nbsp;&nbsp;&nbsp;[[DESCRIPTION|Guide#wiki-DESCRIPTION]]<br />
&nbsp;&nbsp;&nbsp;[[LOADING AND UNLOADING SCRIPTS|Guide#wiki-LOADING_AND_UNLOADING_SCRIPTS]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[File Locations|Guide#wiki-File_Locations]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Autorunning Scripts|Guide#wiki-Autorunning_Scripts]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Testing|Guide#wiki-Testing]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Loading|Guide#wiki-Loading]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Unloading|Guide#wiki-Unloading]]<br />
&nbsp;&nbsp;&nbsp;[[ANATOMY OF A SCRIPT|Guide#wiki-ANATOMY_OF_A_SCRIPT]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Preamble|Guide#wiki-Preamble]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Accessing Script Metadata From Outside Irssi|Guide#wiki-Accessing_Script_Metadata_From_Outside_Irssi]]<br />
&nbsp;&nbsp;&nbsp;[[COMMONLY SCRIPTED TASKS|Guide#wiki-COMMONLY_SCRIPTED_TASKS]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Modifying an input line before sending|Guide#wiki-Modifying_an_input_line_before_sending]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Responding to a public message|Guide#wiki-Responding_to_a_public_message]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Responding to a private message|Guide#wiki-Responding_to_a_private_message]]<br />
&nbsp;&nbsp;&nbsp;[[USEFUL THINGS|Guide#wiki-USEFUL_THINGS]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Fun With Window(item) Contents|Guide#wiki-Fun_With_Window(item)_Contents]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Inserting Lines|Guide#wiki-Inserting_Lines]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Removing Lines|Guide#wiki-Removing_Lines]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Dealing with Blocking IO|Guide#wiki-Dealing_with_Blocking_IO]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Getting the Response Value of a Remote Command|Guide#wiki-Getting_the_Response_Value_of_a_Remote_Command]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Getting the Response Value of a Local Command|Guide#wiki-Getting_the_Response_Value_of_a_Local_Command]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Making Parsing Easier|Guide#wiki-Making_Parsing_Easier]]<br />
&nbsp;&nbsp;&nbsp;[[COMMUNICATING WITH OTHER SCRIPTS|Guide#wiki-COMMUNICATING_WITH_OTHER_SCRIPTS]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Using Signals|Guide#wiki-Using_Signals]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Using Functions|Guide#wiki-Using_Functions]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Checking if a script is loaded|Guide#wiki-Checking_if_a_script_is_loaded]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Calling Functions in Other Scripts|Guide#wiki-Calling_Functions_in_Other_Scripts]]<br />
&nbsp;&nbsp;&nbsp;[[If In Doubt, Dump!|Guide#wiki-If_In_Doubt,_Dump!]]<br />
&nbsp;&nbsp;&nbsp;[[Making Scripts Look Native|Guide#wiki-Making_Scripts_Look_Native]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Provide Help|Guide#wiki-Provide_Help]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Use Tab Completion|Guide#wiki-Use_Tab_Completion]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Use Settings for Customisation|Guide#wiki-Use_Settings_for_Customisation]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Detecting Changes in Settings|Guide#wiki-Detecting_Changes_in_Settings]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Use Subcommands to Group Script Functionality|Guide#wiki-Use_Subcommands_to_Group_Script_Functionality]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Use Existing Formats for Consistency|Guide#wiki-Use_Existing_Formats_for_Consistency]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Creating a new Statusbar Item|Guide#wiki-Creating_a_new_Statusbar_Item]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Creating a new Expando|Guide#wiki-Creating_a_new_Expando]]<br />
&nbsp;&nbsp;&nbsp;[[THANKS|Guide#wiki-THANKS]]<br />
## [[IIrcServer|IIrcServer]]
&nbsp;&nbsp;&nbsp;[[ATTRIBUTES|IIrcServer#wiki-ATTRIBUTES]]<br />
&nbsp;&nbsp;&nbsp;[[METHODS|IIrcServer#wiki-METHODS]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Event Redirection|IIrcServer#wiki-Event_Redirection]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Netsplits|IIrcServer#wiki-Netsplits]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Misc|IIrcServer#wiki-Misc]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Sending Raw Data|IIrcServer#wiki-Sending_Raw_Data]]<br />
## [[IServer|IServer]]
&nbsp;&nbsp;&nbsp;[[ATTRIBUTES|IServer#wiki-ATTRIBUTES]]<br />
&nbsp;&nbsp;&nbsp;[[METHODS|IServer#wiki-METHODS]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[channels|IServer#wiki-channels]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[channels_join $channels, $automatic|IServer#wiki-channels_join_$channels,_$automatic]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[queries|IServer#wiki-queries]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[print $channel, $str, $level|IServer#wiki-print_$channel,_$str,_$level]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[command $string|IServer#wiki-command_$string]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Connect::connect|IServer#wiki-Connect::connect]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[disconnect|IServer#wiki-disconnect]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[isnickflag $flag|IServer#wiki-isnickflag_$flag]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[ischannel $data|IServer#wiki-ischannel_$data]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[get_nick_flags|IServer#wiki-get_nick_flags]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[send_message $target, $msg, $target_type|IServer#wiki-send_message_$target,_$msg,_$target_type]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[netsplit_find $nick, $address|IServer#wiki-netsplit_find_$nick,_$address]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[netsplit_find_channel $nick, $address, $channel|IServer#wiki-netsplit_find_channel_$nick,_$address,_$channel]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[dcc_ctcp_message $target, $notice, $msg|IServer#wiki-dcc_ctcp_message_$target,_$notice,_$msg]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[channel_find $channel|IServer#wiki-channel_find_$channel]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[ignore_check $nick, $host, $channel, $text, $level|IServer#wiki-ignore_check_$nick,_$host,_$channel,_$text,_$level]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[nicks_get_same $nick|IServer#wiki-nicks_get_same_$nick]]<br />
&nbsp;&nbsp;&nbsp;[[TODO:|IServer#wiki-TODO:]]<br />
## [[Ignore|Ignore]]
&nbsp;&nbsp;&nbsp;[[ATTRIBUTES|Ignore#wiki-ATTRIBUTES]]<br />
&nbsp;&nbsp;&nbsp;[[METHODS|Ignore#wiki-METHODS]]<br />
&nbsp;&nbsp;&nbsp;[[add_rec|Ignore#wiki-add_rec]]<br />
&nbsp;&nbsp;&nbsp;[[update_rec|Ignore#wiki-update_rec]]<br />
## [[Internals|Internals]]
&nbsp;&nbsp;&nbsp;[[Code Organisation|Internals#wiki-Code_Organisation]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Design Hierarchy|Internals#wiki-Design_Hierarchy]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Filesystem Layout|Internals#wiki-Filesystem_Layout]]<br />
&nbsp;&nbsp;&nbsp;[[Mainloop|Internals#wiki-Mainloop]]<br />
&nbsp;&nbsp;&nbsp;[[Signals, And Their Handling|Internals#wiki-Signals,_And_Their_Handling]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[A Simplified Description|Internals#wiki-A_Simplified_Description]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[The Gory Details|Internals#wiki-The_Gory_Details]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Adding Signals|Internals#wiki-Adding_Signals]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[notes|Internals#wiki-notes]]<br />
&nbsp;&nbsp;&nbsp;[[Curses and Terminals|Internals#wiki-Curses_and_Terminals]]<br />
&nbsp;&nbsp;&nbsp;[[Input Processing (keybindings, etc)|Internals#wiki-Input_Processing_(keybindings,_etc)]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Reading Keystrokes|Internals#wiki-Reading_Keystrokes]]<br />
&nbsp;&nbsp;&nbsp;[[INPUT HANDLING|Internals#wiki-INPUT_HANDLING]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[gui-readline.c|Internals#wiki-gui-readline.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[keyboard.h|Internals#wiki-keyboard.h]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[keyboard.c|Internals#wiki-keyboard.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Handling Key-Bindings.|Internals#wiki-Handling_Key-Bindings.]]<br />
&nbsp;&nbsp;&nbsp;[[History (inc. window level history)|Internals#wiki-History_(inc._window_level_history)]]<br />
&nbsp;&nbsp;&nbsp;[[Window Management|Internals#wiki-Window_Management]]<br />
&nbsp;&nbsp;&nbsp;[[Formats, Abstracts, and Themes|Internals#wiki-Formats,_Abstracts,_and_Themes]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Colors:|Internals#wiki-Colors:]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Formats.c|Internals#wiki-Formats.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[gui-printtext.c|Internals#wiki-gui-printtext.c]]<br />
&nbsp;&nbsp;&nbsp;[[Perl Scripting Support|Internals#wiki-Perl_Scripting_Support]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Message Levels|Internals#wiki-Message_Levels]]<br />
&nbsp;&nbsp;&nbsp;[[fe-text|Internals#wiki-fe-text]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[term-curses.c|Internals#wiki-term-curses.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[term.h|Internals#wiki-term.h]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[term-terminfo.c|Internals#wiki-term-terminfo.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[terminfo-core.c|Internals#wiki-terminfo-core.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[terminfo-core.h|Internals#wiki-terminfo-core.h]]<br />
&nbsp;&nbsp;&nbsp;[[Hacking on the Perl API|Internals#wiki-Hacking_on_the_Perl_API]]<br />
## [[Irc|Irc]]
&nbsp;&nbsp;&nbsp;[[TODO|Irc#wiki-TODO]]<br />
&nbsp;&nbsp;&nbsp;[[METHODS|Irc#wiki-METHODS]]<br />
&nbsp;&nbsp;&nbsp;[[Accessors|Irc#wiki-Accessors]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[dccs|Irc#wiki-dccs]]<br />
## [[Irssi|Irssi]]
&nbsp;&nbsp;&nbsp;[[DESCRIPTION|Irssi#wiki-DESCRIPTION]]<br />
&nbsp;&nbsp;&nbsp;[[EXPORTS|Irssi#wiki-EXPORTS]]<br />
&nbsp;&nbsp;&nbsp;[[METHODS|Irssi#wiki-METHODS]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Accessors|Irssi#wiki-Accessors]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[File-associated Accessors|Irssi#wiki-File-associated_Accessors]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Signals|Irssi#wiki-Signals]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Handling Signals|Irssi#wiki-Handling_Signals]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Controlling Signal Propagation|Irssi#wiki-Controlling_Signal_Propagation]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Registering New Signals|Irssi#wiki-Registering_New_Signals]]<br />
&nbsp;&nbsp;&nbsp;[[Commands|Irssi#wiki-Commands]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Registering Commands|Irssi#wiki-Registering_Commands]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Invoking Commands|Irssi#wiki-Invoking_Commands]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Parsing Command Arguments|Irssi#wiki-Parsing_Command_Arguments]]<br />
&nbsp;&nbsp;&nbsp;[[Settings|Irssi#wiki-Settings]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Creating New Settings|Irssi#wiki-Creating_New_Settings]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Retrieving Settings|Irssi#wiki-Retrieving_Settings]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Modifying Settings|Irssi#wiki-Modifying_Settings]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[IO and Process Management|Irssi#wiki-IO_and_Process_Management]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Message Levels|Irssi#wiki-Message_Levels]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Themes|Irssi#wiki-Themes]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Expandos|Irssi#wiki-Expandos]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Text GUI|Irssi#wiki-Text_GUI]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Getting the Input Field Contents|Irssi#wiki-Getting_the_Input_Field_Contents]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Channels|Irssi#wiki-Channels]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Ignores|Irssi#wiki-Ignores]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Logging|Irssi#wiki-Logging]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Raw Logging|Irssi#wiki-Raw_Logging]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Chat-Nets|Irssi#wiki-Chat-Nets]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Status Bars|Irssi#wiki-Status_Bars]]<br />
## [[Line|Line]]
&nbsp;&nbsp;&nbsp;[[ATTRIBUTES|Line#wiki-ATTRIBUTES]]<br />
&nbsp;&nbsp;&nbsp;[[METHODS|Line#wiki-METHODS]]<br />
&nbsp;&nbsp;&nbsp;[[get_text|Line#wiki-get_text]]<br />
&nbsp;&nbsp;&nbsp;[[next|Line#wiki-next]]<br />
&nbsp;&nbsp;&nbsp;[[prev|Line#wiki-prev]]<br />
## [[LineCache|LineCache]]
&nbsp;&nbsp;&nbsp;[[ATTRIBUTES|LineCache#wiki-ATTRIBUTES]]<br />
&nbsp;&nbsp;&nbsp;[[METHODS|LineCache#wiki-METHODS]]<br />
## [[LineInfo|LineInfo]]
&nbsp;&nbsp;&nbsp;[[ATTRIBUTES|LineInfo#wiki-ATTRIBUTES]]<br />
&nbsp;&nbsp;&nbsp;[[METHODS|LineInfo#wiki-METHODS]]<br />
## [[Log|Log]]
&nbsp;&nbsp;&nbsp;[[ATTRIBUTES|Log#wiki-ATTRIBUTES]]<br />
&nbsp;&nbsp;&nbsp;[[METHODS|Log#wiki-METHODS]]<br />
&nbsp;&nbsp;&nbsp;[[update|Log#wiki-update]]<br />
&nbsp;&nbsp;&nbsp;[[close|Log#wiki-close]]<br />
&nbsp;&nbsp;&nbsp;[[start_logging|Log#wiki-start_logging]]<br />
&nbsp;&nbsp;&nbsp;[[stop_logging|Log#wiki-stop_logging]]<br />
&nbsp;&nbsp;&nbsp;[[item_add $type, $name, $server|Log#wiki-item_add_$type,_$name,_$server]]<br />
&nbsp;&nbsp;&nbsp;[[item_destroy $item|Log#wiki-item_destroy_$item]]<br />
&nbsp;&nbsp;&nbsp;[[item_find $type, $item, $server|Log#wiki-item_find_$type,_$item,_$server]]<br />
&nbsp;&nbsp;&nbsp;[[write_rec|Log#wiki-write_rec]]<br />
## [[Logitem|Logitem]]
&nbsp;&nbsp;&nbsp;[[ATTRIBUTES|Logitem#wiki-ATTRIBUTES]]<br />
&nbsp;&nbsp;&nbsp;[[METHODS|Logitem#wiki-METHODS]]<br />
## [[MainWindow|MainWindow]]
&nbsp;&nbsp;&nbsp;[[ATTRIBUTES|MainWindow#wiki-ATTRIBUTES]]<br />
&nbsp;&nbsp;&nbsp;[[METHODS|MainWindow#wiki-METHODS]]<br />
## [[Module|Module]]
&nbsp;&nbsp;&nbsp;[[Writing your own Module|Module#wiki-Writing_your_own_Module]]<br />
## [[Nick|Nick]]
&nbsp;&nbsp;&nbsp;[[ATTRIBUTES|Nick#wiki-ATTRIBUTES]]<br />
&nbsp;&nbsp;&nbsp;[[METHODS|Nick#wiki-METHODS]]<br />
## [[Notifylist|Notifylist]]
&nbsp;&nbsp;&nbsp;[[ATTRIBUTES|Notifylist#wiki-ATTRIBUTES]]<br />
&nbsp;&nbsp;&nbsp;[[METHODS|Notifylist#wiki-METHODS]]<br />
&nbsp;&nbsp;&nbsp;[[ircnets_match $ircnet|Notifylist#wiki-ircnets_match_$ircnet]]<br />
## [[Process|Process]]
&nbsp;&nbsp;&nbsp;[[ATTRIBUTES|Process#wiki-ATTRIBUTES]]<br />
&nbsp;&nbsp;&nbsp;[[METHODS|Process#wiki-METHODS]]<br />
## [[Query|Query]]
&nbsp;&nbsp;&nbsp;[[ATTRIBUTES|Query#wiki-ATTRIBUTES]]<br />
&nbsp;&nbsp;&nbsp;[[METHODS|Query#wiki-METHODS]]<br />
## [[Rawlog|Rawlog]]
&nbsp;&nbsp;&nbsp;[[ATTRIBUTES|Rawlog#wiki-ATTRIBUTES]]<br />
&nbsp;&nbsp;&nbsp;[[METHODS|Rawlog#wiki-METHODS]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[destroy|Rawlog#wiki-destroy]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[get_lines|Rawlog#wiki-get_lines]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[open $filename|Rawlog#wiki-open_$filename]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[close|Rawlog#wiki-close]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[save $filename|Rawlog#wiki-save_$filename]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[input $str|Rawlog#wiki-input_$str]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[output $str|Rawlog#wiki-output_$str]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[redirect $str|Rawlog#wiki-redirect_$str]]<br />
## [[Reconnect|Reconnect]]
&nbsp;&nbsp;&nbsp;[[ATTRIBUTES|Reconnect#wiki-ATTRIBUTES]]<br />
## [[Script|Script]]
&nbsp;&nbsp;&nbsp;[[ATTRIBUTES|Script#wiki-ATTRIBUTES]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Sample Object Contents|Script#wiki-Sample_Object_Contents]]<br />
&nbsp;&nbsp;&nbsp;[[METHODS|Script#wiki-METHODS]]<br />
## [[Server|Server]]
## [[Signals|Signals]]
&nbsp;&nbsp;&nbsp;[[DESCRIPTION|Signals#wiki-DESCRIPTION]]<br />
&nbsp;&nbsp;&nbsp;[[GOALS|Signals#wiki-GOALS]]<br />
&nbsp;&nbsp;&nbsp;[[USING SIGNALS|Signals#wiki-USING_SIGNALS]]<br />
&nbsp;&nbsp;&nbsp;[[SIGNAL TYPES|Signals#wiki-SIGNAL_TYPES]]<br />
&nbsp;&nbsp;&nbsp;[[SIGNAL DEFINITIONS|Signals#wiki-SIGNAL_DEFINITIONS]]<br />
&nbsp;&nbsp;&nbsp;[[Core|Signals#wiki-Core]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[chat-protocols.c|Signals#wiki-chat-protocols.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[channels.c|Signals#wiki-channels.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[chatnets.c|Signals#wiki-chatnets.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[commands.c|Signals#wiki-commands.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[ignore.c|Signals#wiki-ignore.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[log.c|Signals#wiki-log.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[modules.c|Signals#wiki-modules.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[nicklist.c|Signals#wiki-nicklist.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[pidwait.c|Signals#wiki-pidwait.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[queries.c|Signals#wiki-queries.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[rawlog.c|Signals#wiki-rawlog.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[server.c|Signals#wiki-server.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[settings.c|Signals#wiki-settings.c]]<br />
&nbsp;&nbsp;&nbsp;[[IRC Core|Signals#wiki-IRC_Core]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[bans.c|Signals#wiki-bans.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[channels|Signals#wiki-channels]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[ctcp.c|Signals#wiki-ctcp.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[irc-log.c|Signals#wiki-irc-log.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[irc-nicklist.c|Signals#wiki-irc-nicklist.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[irc-servers.c|Signals#wiki-irc-servers.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[irc.c|Signals#wiki-irc.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[lag.c|Signals#wiki-lag.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[massjoin.c|Signals#wiki-massjoin.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[mode-lists.c|Signals#wiki-mode-lists.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[modes.c|Signals#wiki-modes.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[netsplit.c|Signals#wiki-netsplit.c]]<br />
&nbsp;&nbsp;&nbsp;[[IRC Modules|Signals#wiki-IRC_Modules]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[dcc*.c|Signals#wiki-dcc*.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[autoignore.c|Signals#wiki-autoignore.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[flood.c|Signals#wiki-flood.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[notifylist.c|Signals#wiki-notifylist.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[proxy/listen.c|Signals#wiki-proxy/listen.c]]<br />
&nbsp;&nbsp;&nbsp;[[Display (FE) Common|Signals#wiki-Display_(FE)_Common]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[completion.c|Signals#wiki-completion.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[fe-common-core.c|Signals#wiki-fe-common-core.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[fe-exec.c|Signals#wiki-fe-exec.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[fe-messages.c|Signals#wiki-fe-messages.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[keyboard.c|Signals#wiki-keyboard.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[printtext.c|Signals#wiki-printtext.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[themes.c|Signals#wiki-themes.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[window-activity.c|Signals#wiki-window-activity.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[window-items.c|Signals#wiki-window-items.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[windows.c|Signals#wiki-windows.c]]<br />
&nbsp;&nbsp;&nbsp;[[Display (FE) IRC|Signals#wiki-Display_(FE)_IRC]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[fe-events.c|Signals#wiki-fe-events.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[fe-irc-messages.c|Signals#wiki-fe-irc-messages.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[fe-modes.c|Signals#wiki-fe-modes.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[dcc/fe-dcc-chat-messages.c|Signals#wiki-dcc/fe-dcc-chat-messages.c]]<br />
&nbsp;&nbsp;&nbsp;[[Display (FE) Text|Signals#wiki-Display_(FE)_Text]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[gui-readline.c|Signals#wiki-gui-readline.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[gui-printtext.c|Signals#wiki-gui-printtext.c]]<br />
&nbsp;&nbsp;&nbsp;[[Perl Scripting|Signals#wiki-Perl_Scripting]]<br />
## [[StatusbarItem|StatusbarItem]]
&nbsp;&nbsp;&nbsp;[[ATTRIBUTES|StatusbarItem#wiki-ATTRIBUTES]]<br />
&nbsp;&nbsp;&nbsp;[[METHODS|StatusbarItem#wiki-METHODS]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[default_handler $item, $get_size_only, $str, $data, $escape_vars|StatusbarItem#wiki-default_handler_$item,_$get_size_only,_$str,_$data,_$escape_vars]]<br />
## [[TextBufferView|TextBufferView]]
&nbsp;&nbsp;&nbsp;[[ATTRIBUTES|TextBufferView#wiki-ATTRIBUTES]]<br />
&nbsp;&nbsp;&nbsp;[[METHODS|TextBufferView#wiki-METHODS]]<br />
## [[TextDest|TextDest]]
&nbsp;&nbsp;&nbsp;[[ATTRIBUTES|TextDest#wiki-ATTRIBUTES]]<br />
&nbsp;&nbsp;&nbsp;[[METHODS|TextDest#wiki-METHODS]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Irssi::UI::TextDest::print|TextDest#wiki-Irssi::UI::TextDest::print]]<br />
## [[TextUI|TextUI]]
## [[Textbuffer|Textbuffer]]
&nbsp;&nbsp;&nbsp;[[ATTRIBUTES|Textbuffer#wiki-ATTRIBUTES]]<br />
&nbsp;&nbsp;&nbsp;[[METHODS|Textbuffer#wiki-METHODS]]<br />
## [[Theme|Theme]]
&nbsp;&nbsp;&nbsp;[[format_expand $theme, $format, $flags|Theme#wiki-format_expand_$theme,_$format,_$flags]]<br />
&nbsp;&nbsp;&nbsp;[[get_format $theme, $module, $tag|Theme#wiki-get_format_$theme,_$module,_$tag]]<br />
&nbsp;&nbsp;&nbsp;[[Loading and Testing|Theme#wiki-Loading_and_Testing]]<br />
&nbsp;&nbsp;&nbsp;[[TEMPLATES|Theme#wiki-TEMPLATES]]<br />
&nbsp;&nbsp;&nbsp;[[COLOURS|Theme#wiki-COLOURS]]<br />
## [[UI|UI]]
&nbsp;&nbsp;&nbsp;[[ATTRIBUTES|UI#wiki-ATTRIBUTES]]<br />
&nbsp;&nbsp;&nbsp;[[METHODS|UI#wiki-METHODS]]<br />
## [[Window|Window]]
&nbsp;&nbsp;&nbsp;[[ATTRIBUTES|Window#wiki-ATTRIBUTES]]<br />
&nbsp;&nbsp;&nbsp;[[METHODS|Window#wiki-METHODS]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Printing and Formatting|Window#wiki-Printing_and_Formatting]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Window Management|Window#wiki-Window_Management]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Window Item Management|Window#wiki-Window_Item_Management]]<br />
## [[Windowitem|Windowitem]]
&nbsp;&nbsp;&nbsp;[[ATTRIBUTES|Windowitem#wiki-ATTRIBUTES]]<br />
&nbsp;&nbsp;&nbsp;[[METHODS|Windowitem#wiki-METHODS]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[print $str, $level|Windowitem#wiki-print_$str,_$level]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[printformat $level, $str, @args|Windowitem#wiki-printformat_$level,_$str,_@args]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[command $string|Windowitem#wiki-command_$string]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[set_active|Windowitem#wiki-set_active]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[change_server $server|Windowitem#wiki-change_server_$server]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[is_active|Windowitem#wiki-is_active]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[get_dcc $item|Windowitem#wiki-get_dcc_$item]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[window|Windowitem#wiki-window]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[window_create $automatic|Windowitem#wiki-window_create_$automatic]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[activity $data_level $hilight_colour|Windowitem#wiki-activity_$data_level_$hilight_colour]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[parse_special $str, $data, $flags|Windowitem#wiki-parse_special_$str,_$data,_$flags]]<br />
## [[complete_themes|complete_themes]]
&nbsp;&nbsp;&nbsp;[[Introduction|complete_themes#wiki-Introduction]]<br />
&nbsp;&nbsp;&nbsp;[[Misc|complete_themes#wiki-Misc]]<br />
&nbsp;&nbsp;&nbsp;[[Replacements|complete_themes#wiki-Replacements]]<br />
&nbsp;&nbsp;&nbsp;[[Abstracts|complete_themes#wiki-Abstracts]]<br />
&nbsp;&nbsp;&nbsp;[[Formats|complete_themes#wiki-Formats]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[fe-common/irc/dcc|complete_themes#wiki-fe-common/irc/dcc]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[fe-common/irc/notifylist|complete_themes#wiki-fe-common/irc/notifylist]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[fe-common/core|complete_themes#wiki-fe-common/core]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[fe-text|complete_themes#wiki-fe-text]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[fe-common/perl|complete_themes#wiki-fe-common/perl]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[fe-common/irc|complete_themes#wiki-fe-common/irc]]<br />
## [[headers|headers]]

