# Irssi Documentation Index

## [[Ban|Ban]]
&nbsp;&nbsp;&nbsp;[[ATTRIBUTES|Ban#ATTRIBUTES]]<br />
&nbsp;&nbsp;&nbsp;[[METHODS|Ban#METHODS]]<br />
## [[Channel|Channel]]
&nbsp;&nbsp;&nbsp;[[ATTRIBUTES|Channel#ATTRIBUTES]]<br />
&nbsp;&nbsp;&nbsp;[[METHODS|Channel#METHODS]]<br />
&nbsp;&nbsp;&nbsp;[[destroy|Channel#destroy]]<br />
&nbsp;&nbsp;&nbsp;[[bans|Channel#bans]]<br />
&nbsp;&nbsp;&nbsp;[[ban_get_mask $nick, $ban_type|Channel#ban_get_mask_$nick,_$ban_type]]<br />
&nbsp;&nbsp;&nbsp;[[banlist_add $ban, $nick, $time|Channel#banlist_add_$ban,_$nick,_$time]]<br />
&nbsp;&nbsp;&nbsp;[[banlist_remove $ban|Channel#banlist_remove_$ban]]<br />
&nbsp;&nbsp;&nbsp;[[nick_insert $nick, $op, $voice, $send_massjoin|Channel#nick_insert_$nick,_$op,_$voice,_$send_massjoin]]<br />
&nbsp;&nbsp;&nbsp;[[nick_remove $nick|Channel#nick_remove_$nick]]<br />
&nbsp;&nbsp;&nbsp;[[nick_find $nick|Channel#nick_find_$nick]]<br />
&nbsp;&nbsp;&nbsp;[[nick_find_mask $mask|Channel#nick_find_mask_$mask]]<br />
&nbsp;&nbsp;&nbsp;[[nicks|Channel#nicks]]<br />
## [[Channel|Channel]]
&nbsp;&nbsp;&nbsp;[[ATTRIBUTES|Channel#ATTRIBUTES]]<br />
&nbsp;&nbsp;&nbsp;[[METHODS|Channel#METHODS]]<br />
## [[Chatnet|Chatnet]]
&nbsp;&nbsp;&nbsp;[[ATTRIBUTES|Chatnet#ATTRIBUTES]]<br />
&nbsp;&nbsp;&nbsp;[[METHODS|Chatnet#METHODS]]<br />
## [[Client|Client]]
&nbsp;&nbsp;&nbsp;[[ATTRIBUTES|Client#ATTRIBUTES]]<br />
## [[Command|Command]]
&nbsp;&nbsp;&nbsp;[[ATTRIBUTES|Command#ATTRIBUTES]]<br />
## [[Dcc|Dcc]]
&nbsp;&nbsp;&nbsp;[[ATTRIBUTES|Dcc#ATTRIBUTES]]<br />
&nbsp;&nbsp;&nbsp;[[Dcc-|Dcc#Dcc-]]<br />
&nbsp;&nbsp;&nbsp;[[Dcc::Chat-|Dcc#Dcc::Chat-]]<br />
&nbsp;&nbsp;&nbsp;[[Dcc::Get-|Dcc#Dcc::Get-]]<br />
&nbsp;&nbsp;&nbsp;[[Dcc::Send-|Dcc#Dcc::Send-]]<br />
&nbsp;&nbsp;&nbsp;[[METHODS|Dcc#METHODS]]<br />
&nbsp;&nbsp;&nbsp;[[destroy|Dcc#destroy]]<br />
&nbsp;&nbsp;&nbsp;[[chat_send $data|Dcc#chat_send_$data]]<br />
&nbsp;&nbsp;&nbsp;[[ctcp_message $target, $notice, $msg|Dcc#ctcp_message_$target,_$notice,_$msg]]<br />
&nbsp;&nbsp;&nbsp;[[close|Dcc#close]]<br />
&nbsp;&nbsp;&nbsp;[[init_rec|Dcc#init_rec]]<br />
&nbsp;&nbsp;&nbsp;[[reject|Dcc#reject]]<br />
## [[Formats|Formats]]
&nbsp;&nbsp;&nbsp;[[COLOURS|Formats#COLOURS]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Local Colours|Formats#Local_Colours]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Colourising Text in IRC Messages|Formats#Colourising_Text_in_IRC_Messages]]<br />
&nbsp;&nbsp;&nbsp;[[VARIABLE SYNTAX|Formats#VARIABLE_SYNTAX]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Some Examples:|Formats#Some_Examples:]]<br />
&nbsp;&nbsp;&nbsp;[[ALIAS AND FORMAT TEMPLATE ARGUMENTS|Formats#ALIAS_AND_FORMAT_TEMPLATE_ARGUMENTS]]<br />
&nbsp;&nbsp;&nbsp;[[EXPANDOS (SPECIAL VARIABLES)|Formats#EXPANDOS_(SPECIAL_VARIABLES)]]<br />
## [[Guide|Guide]]
&nbsp;&nbsp;&nbsp;[[DESCRIPTION|Guide#DESCRIPTION]]<br />
&nbsp;&nbsp;&nbsp;[[LOADING AND UNLOADING SCRIPTS|Guide#LOADING_AND_UNLOADING_SCRIPTS]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[File Locations|Guide#File_Locations]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Autorunning Scripts|Guide#Autorunning_Scripts]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Testing|Guide#Testing]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Loading|Guide#Loading]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Unloading|Guide#Unloading]]<br />
&nbsp;&nbsp;&nbsp;[[ANATOMY OF A SCRIPT|Guide#ANATOMY_OF_A_SCRIPT]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Preamble|Guide#Preamble]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Accessing Script Metadata From Outside Irssi|Guide#Accessing_Script_Metadata_From_Outside_Irssi]]<br />
&nbsp;&nbsp;&nbsp;[[COMMONLY SCRIPTED TASKS|Guide#COMMONLY_SCRIPTED_TASKS]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Modifying an input line before sending|Guide#Modifying_an_input_line_before_sending]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Responding to a public message|Guide#Responding_to_a_public_message]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Responding to a private message|Guide#Responding_to_a_private_message]]<br />
&nbsp;&nbsp;&nbsp;[[USEFUL THINGS|Guide#USEFUL_THINGS]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Dealing with Blocking IO|Guide#Dealing_with_Blocking_IO]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Getting the Response Value of a Remote Command|Guide#Getting_the_Response_Value_of_a_Remote_Command]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Getting the Response Value of a Local Command|Guide#Getting_the_Response_Value_of_a_Local_Command]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Making Parsing Easier|Guide#Making_Parsing_Easier]]<br />
&nbsp;&nbsp;&nbsp;[[COMMUNICATING WITH OTHER SCRIPTS|Guide#COMMUNICATING_WITH_OTHER_SCRIPTS]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Using Signals|Guide#Using_Signals]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Using Functions|Guide#Using_Functions]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Checking if a script is loaded|Guide#Checking_if_a_script_is_loaded]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Calling Functions in Other Scripts|Guide#Calling_Functions_in_Other_Scripts]]<br />
&nbsp;&nbsp;&nbsp;[[If In Doubt, Dump!|Guide#If_In_Doubt,_Dump!]]<br />
&nbsp;&nbsp;&nbsp;[[Making Scripts Look Native|Guide#Making_Scripts_Look_Native]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Provide Help|Guide#Provide_Help]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Use Tab Completion|Guide#Use_Tab_Completion]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Use Settings for Customisation|Guide#Use_Settings_for_Customisation]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Detecting Changes in Settings|Guide#Detecting_Changes_in_Settings]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Use Subcommands to Group Script Functionality|Guide#Use_Subcommands_to_Group_Script_Functionality]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Use Existing Formats for Consistency|Guide#Use_Existing_Formats_for_Consistency]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Creating a new Statusbar Item|Guide#Creating_a_new_Statusbar_Item]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Creating a new Expando|Guide#Creating_a_new_Expando]]<br />
&nbsp;&nbsp;&nbsp;[[THANKS|Guide#THANKS]]<br />
## [[IIrcServer|IIrcServer]]
&nbsp;&nbsp;&nbsp;[[ATTRIBUTES|IIrcServer#ATTRIBUTES]]<br />
&nbsp;&nbsp;&nbsp;[[METHODS|IIrcServer#METHODS]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Event Redirection|IIrcServer#Event_Redirection]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Netsplits|IIrcServer#Netsplits]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Misc|IIrcServer#Misc]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Sending Raw Data|IIrcServer#Sending_Raw_Data]]<br />
## [[IServer|IServer]]
&nbsp;&nbsp;&nbsp;[[ATTRIBUTES|IServer#ATTRIBUTES]]<br />
&nbsp;&nbsp;&nbsp;[[METHODS|IServer#METHODS]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[channels|IServer#channels]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[channels_join $channels, $automatic|IServer#channels_join_$channels,_$automatic]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[queries|IServer#queries]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[print $channel, $str, $level|IServer#print_$channel,_$str,_$level]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[command $string|IServer#command_$string]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Connect::connect|IServer#Connect::connect]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[disconnect|IServer#disconnect]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[isnickflag $flag|IServer#isnickflag_$flag]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[ischannel $data|IServer#ischannel_$data]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[get_nick_flags|IServer#get_nick_flags]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[send_message $target, $msg, $target_type|IServer#send_message_$target,_$msg,_$target_type]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[netsplit_find $nick, $address|IServer#netsplit_find_$nick,_$address]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[netsplit_find_channel $nick, $address, $channel|IServer#netsplit_find_channel_$nick,_$address,_$channel]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[dcc_ctcp_message $target, $notice, $msg|IServer#dcc_ctcp_message_$target,_$notice,_$msg]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[channel_find $channel|IServer#channel_find_$channel]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[ignore_check $nick, $host, $channel, $text, $level|IServer#ignore_check_$nick,_$host,_$channel,_$text,_$level]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[nicks_get_same $nick|IServer#nicks_get_same_$nick]]<br />
&nbsp;&nbsp;&nbsp;[[TODO:|IServer#TODO:]]<br />
## [[Ignore|Ignore]]
&nbsp;&nbsp;&nbsp;[[ATTRIBUTES|Ignore#ATTRIBUTES]]<br />
&nbsp;&nbsp;&nbsp;[[METHODS|Ignore#METHODS]]<br />
&nbsp;&nbsp;&nbsp;[[add_rec|Ignore#add_rec]]<br />
&nbsp;&nbsp;&nbsp;[[update_rec|Ignore#update_rec]]<br />
## [[Internals|Internals]]
&nbsp;&nbsp;&nbsp;[[Code Organisation|Internals#Code_Organisation]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Design Hierarchy|Internals#Design_Hierarchy]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Filesystem Layout|Internals#Filesystem_Layout]]<br />
&nbsp;&nbsp;&nbsp;[[Mainloop|Internals#Mainloop]]<br />
&nbsp;&nbsp;&nbsp;[[Signals, And Their Handling|Internals#Signals,_And_Their_Handling]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[A Simplified Description|Internals#A_Simplified_Description]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[The Gory Details|Internals#The_Gory_Details]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Adding Signals|Internals#Adding_Signals]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[notes|Internals#notes]]<br />
&nbsp;&nbsp;&nbsp;[[Curses and Terminals|Internals#Curses_and_Terminals]]<br />
&nbsp;&nbsp;&nbsp;[[Input Processing (keybindings, etc)|Internals#Input_Processing_(keybindings,_etc)]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Reading Keystrokes|Internals#Reading_Keystrokes]]<br />
&nbsp;&nbsp;&nbsp;[[INPUT HANDLING|Internals#INPUT_HANDLING]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[gui-readline.c|Internals#gui-readline.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[keyboard.h|Internals#keyboard.h]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[keyboard.c|Internals#keyboard.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Handling Key-Bindings.|Internals#Handling_Key-Bindings.]]<br />
&nbsp;&nbsp;&nbsp;[[History (inc. window level history)|Internals#History_(inc._window_level_history)]]<br />
&nbsp;&nbsp;&nbsp;[[Window Management|Internals#Window_Management]]<br />
&nbsp;&nbsp;&nbsp;[[Formats, Abstracts, and Themes|Internals#Formats,_Abstracts,_and_Themes]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Colors:|Internals#Colors:]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Formats.c|Internals#Formats.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[gui-printtext.c|Internals#gui-printtext.c]]<br />
&nbsp;&nbsp;&nbsp;[[Perl Scripting Support|Internals#Perl_Scripting_Support]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Message Levels|Internals#Message_Levels]]<br />
&nbsp;&nbsp;&nbsp;[[fe-text|Internals#fe-text]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[term-curses.c|Internals#term-curses.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[term.h|Internals#term.h]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[term-terminfo.c|Internals#term-terminfo.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[terminfo-core.c|Internals#terminfo-core.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[terminfo-core.h|Internals#terminfo-core.h]]<br />
&nbsp;&nbsp;&nbsp;[[Hacking on the Perl API|Internals#Hacking_on_the_Perl_API]]<br />
## [[Irc|Irc]]
&nbsp;&nbsp;&nbsp;[[TODO|Irc#TODO]]<br />
&nbsp;&nbsp;&nbsp;[[METHODS|Irc#METHODS]]<br />
&nbsp;&nbsp;&nbsp;[[Accessors|Irc#Accessors]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[dccs|Irc#dccs]]<br />
## [[Irssi|Irssi]]
&nbsp;&nbsp;&nbsp;[[DESCRIPTION|Irssi#DESCRIPTION]]<br />
&nbsp;&nbsp;&nbsp;[[EXPORTS|Irssi#EXPORTS]]<br />
&nbsp;&nbsp;&nbsp;[[METHODS|Irssi#METHODS]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Accessors|Irssi#Accessors]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[File-associated Accessors|Irssi#File-associated_Accessors]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Signals|Irssi#Signals]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Handling Signals|Irssi#Handling_Signals]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Controlling Signal Propagation|Irssi#Controlling_Signal_Propagation]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Registering New Signals|Irssi#Registering_New_Signals]]<br />
&nbsp;&nbsp;&nbsp;[[Commands|Irssi#Commands]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Registering Commands|Irssi#Registering_Commands]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Invoking Commands|Irssi#Invoking_Commands]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Parsing Command Arguments|Irssi#Parsing_Command_Arguments]]<br />
&nbsp;&nbsp;&nbsp;[[Settings|Irssi#Settings]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Creating New Settings|Irssi#Creating_New_Settings]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Retrieving Settings|Irssi#Retrieving_Settings]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Modifying Settings|Irssi#Modifying_Settings]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[IO and Process Management|Irssi#IO_and_Process_Management]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Message Levels|Irssi#Message_Levels]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Themes|Irssi#Themes]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Expandos|Irssi#Expandos]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Text GUI|Irssi#Text_GUI]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Getting the Input Field Contents|Irssi#Getting_the_Input_Field_Contents]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Channels|Irssi#Channels]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Ignores|Irssi#Ignores]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Logging|Irssi#Logging]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Raw Logging|Irssi#Raw_Logging]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Chat-Nets|Irssi#Chat-Nets]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Status Bars|Irssi#Status_Bars]]<br />
## [[Line|Line]]
&nbsp;&nbsp;&nbsp;[[ATTRIBUTES|Line#ATTRIBUTES]]<br />
&nbsp;&nbsp;&nbsp;[[METHODS|Line#METHODS]]<br />
&nbsp;&nbsp;&nbsp;[[get_text|Line#get_text]]<br />
&nbsp;&nbsp;&nbsp;[[next|Line#next]]<br />
&nbsp;&nbsp;&nbsp;[[prev|Line#prev]]<br />
## [[LineCache|LineCache]]
&nbsp;&nbsp;&nbsp;[[ATTRIBUTES|LineCache#ATTRIBUTES]]<br />
&nbsp;&nbsp;&nbsp;[[METHODS|LineCache#METHODS]]<br />
## [[LineInfo|LineInfo]]
&nbsp;&nbsp;&nbsp;[[ATTRIBUTES|LineInfo#ATTRIBUTES]]<br />
&nbsp;&nbsp;&nbsp;[[METHODS|LineInfo#METHODS]]<br />
## [[Log|Log]]
&nbsp;&nbsp;&nbsp;[[ATTRIBUTES|Log#ATTRIBUTES]]<br />
&nbsp;&nbsp;&nbsp;[[METHODS|Log#METHODS]]<br />
&nbsp;&nbsp;&nbsp;[[update|Log#update]]<br />
&nbsp;&nbsp;&nbsp;[[close|Log#close]]<br />
&nbsp;&nbsp;&nbsp;[[start_logging|Log#start_logging]]<br />
&nbsp;&nbsp;&nbsp;[[stop_logging|Log#stop_logging]]<br />
&nbsp;&nbsp;&nbsp;[[item_add $type, $name, $server|Log#item_add_$type,_$name,_$server]]<br />
&nbsp;&nbsp;&nbsp;[[item_destroy $item|Log#item_destroy_$item]]<br />
&nbsp;&nbsp;&nbsp;[[item_find $type, $item, $server|Log#item_find_$type,_$item,_$server]]<br />
&nbsp;&nbsp;&nbsp;[[write_rec|Log#write_rec]]<br />
## [[Logitem|Logitem]]
&nbsp;&nbsp;&nbsp;[[ATTRIBUTES|Logitem#ATTRIBUTES]]<br />
&nbsp;&nbsp;&nbsp;[[METHODS|Logitem#METHODS]]<br />
## [[MainWindow|MainWindow]]
&nbsp;&nbsp;&nbsp;[[ATTRIBUTES|MainWindow#ATTRIBUTES]]<br />
&nbsp;&nbsp;&nbsp;[[METHODS|MainWindow#METHODS]]<br />
## [[Module|Module]]
&nbsp;&nbsp;&nbsp;[[Writing your own Module|Module#Writing_your_own_Module]]<br />
## [[Nick|Nick]]
&nbsp;&nbsp;&nbsp;[[ATTRIBUTES|Nick#ATTRIBUTES]]<br />
&nbsp;&nbsp;&nbsp;[[METHODS|Nick#METHODS]]<br />
## [[Notifylist|Notifylist]]
&nbsp;&nbsp;&nbsp;[[ATTRIBUTES|Notifylist#ATTRIBUTES]]<br />
&nbsp;&nbsp;&nbsp;[[METHODS|Notifylist#METHODS]]<br />
&nbsp;&nbsp;&nbsp;[[ircnets_match $ircnet|Notifylist#ircnets_match_$ircnet]]<br />
## [[Process|Process]]
&nbsp;&nbsp;&nbsp;[[ATTRIBUTES|Process#ATTRIBUTES]]<br />
&nbsp;&nbsp;&nbsp;[[METHODS|Process#METHODS]]<br />
## [[Query|Query]]
&nbsp;&nbsp;&nbsp;[[ATTRIBUTES|Query#ATTRIBUTES]]<br />
&nbsp;&nbsp;&nbsp;[[METHODS|Query#METHODS]]<br />
## [[Rawlog|Rawlog]]
&nbsp;&nbsp;&nbsp;[[ATTRIBUTES|Rawlog#ATTRIBUTES]]<br />
&nbsp;&nbsp;&nbsp;[[METHODS|Rawlog#METHODS]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[destroy|Rawlog#destroy]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[get_lines|Rawlog#get_lines]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[open $filename|Rawlog#open_$filename]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[close|Rawlog#close]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[save $filename|Rawlog#save_$filename]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[input $str|Rawlog#input_$str]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[output $str|Rawlog#output_$str]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[redirect $str|Rawlog#redirect_$str]]<br />
## [[Reconnect|Reconnect]]
&nbsp;&nbsp;&nbsp;[[ATTRIBUTES|Reconnect#ATTRIBUTES]]<br />
## [[Script|Script]]
&nbsp;&nbsp;&nbsp;[[ATTRIBUTES|Script#ATTRIBUTES]]<br />
&nbsp;&nbsp;&nbsp;[[METHODS|Script#METHODS]]<br />
## [[Server|Server]]
## [[Signals|Signals]]
&nbsp;&nbsp;&nbsp;[[DESCRIPTION|Signals#DESCRIPTION]]<br />
&nbsp;&nbsp;&nbsp;[[GOALS|Signals#GOALS]]<br />
&nbsp;&nbsp;&nbsp;[[USING SIGNALS|Signals#USING_SIGNALS]]<br />
&nbsp;&nbsp;&nbsp;[[SIGNAL TYPES|Signals#SIGNAL_TYPES]]<br />
&nbsp;&nbsp;&nbsp;[[SIGNAL DEFINITIONS|Signals#SIGNAL_DEFINITIONS]]<br />
&nbsp;&nbsp;&nbsp;[[Core|Signals#Core]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[chat-protocols.c|Signals#chat-protocols.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[channels.c|Signals#channels.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[chatnets.c|Signals#chatnets.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[commands.c|Signals#commands.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[ignore.c|Signals#ignore.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[log.c|Signals#log.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[modules.c|Signals#modules.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[nicklist.c|Signals#nicklist.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[pidwait.c|Signals#pidwait.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[queries.c|Signals#queries.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[rawlog.c|Signals#rawlog.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[server.c|Signals#server.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[settings.c|Signals#settings.c]]<br />
&nbsp;&nbsp;&nbsp;[[IRC Core|Signals#IRC_Core]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[bans.c|Signals#bans.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[channels|Signals#channels]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[ctcp.c|Signals#ctcp.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[irc-log.c|Signals#irc-log.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[irc-nicklist.c|Signals#irc-nicklist.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[irc-servers.c|Signals#irc-servers.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[irc.c|Signals#irc.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[lag.c|Signals#lag.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[massjoin.c|Signals#massjoin.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[mode-lists.c|Signals#mode-lists.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[modes.c|Signals#modes.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[netsplit.c|Signals#netsplit.c]]<br />
&nbsp;&nbsp;&nbsp;[[IRC Modules|Signals#IRC_Modules]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[dcc*.c|Signals#dcc*.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[autoignore.c|Signals#autoignore.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[flood.c|Signals#flood.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[notifylist.c|Signals#notifylist.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[proxy/listen.c|Signals#proxy/listen.c]]<br />
&nbsp;&nbsp;&nbsp;[[Display (FE) Common|Signals#Display_(FE)_Common]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[completion.c|Signals#completion.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[fe-common-core.c|Signals#fe-common-core.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[fe-exec.c|Signals#fe-exec.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[fe-messages.c|Signals#fe-messages.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[keyboard.c|Signals#keyboard.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[printtext.c|Signals#printtext.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[themes.c|Signals#themes.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[window-activity.c|Signals#window-activity.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[window-items.c|Signals#window-items.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[windows.c|Signals#windows.c]]<br />
&nbsp;&nbsp;&nbsp;[[Display (FE) IRC|Signals#Display_(FE)_IRC]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[fe-events.c|Signals#fe-events.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[fe-irc-messages.c|Signals#fe-irc-messages.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[fe-modes.c|Signals#fe-modes.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[dcc/fe-dcc-chat-messages.c|Signals#dcc/fe-dcc-chat-messages.c]]<br />
&nbsp;&nbsp;&nbsp;[[Display (FE) Text|Signals#Display_(FE)_Text]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[gui-readline.c|Signals#gui-readline.c]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[gui-printtext.c|Signals#gui-printtext.c]]<br />
&nbsp;&nbsp;&nbsp;[[Perl Scripting|Signals#Perl_Scripting]]<br />
## [[StatusbarItem|StatusbarItem]]
&nbsp;&nbsp;&nbsp;[[ATTRIBUTES|StatusbarItem#ATTRIBUTES]]<br />
&nbsp;&nbsp;&nbsp;[[METHODS|StatusbarItem#METHODS]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[default_handler $item, $get_size_only, $str, $data, $escape_vars|StatusbarItem#default_handler_$item,_$get_size_only,_$str,_$data,_$escape_vars]]<br />
## [[TextBufferView|TextBufferView]]
&nbsp;&nbsp;&nbsp;[[ATTRIBUTES|TextBufferView#ATTRIBUTES]]<br />
&nbsp;&nbsp;&nbsp;[[METHODS|TextBufferView#METHODS]]<br />
## [[TextDest|TextDest]]
&nbsp;&nbsp;&nbsp;[[ATTRIBUTES|TextDest#ATTRIBUTES]]<br />
&nbsp;&nbsp;&nbsp;[[METHODS|TextDest#METHODS]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Irssi::UI::TextDest::print|TextDest#Irssi::UI::TextDest::print]]<br />
## [[TextUI|TextUI]]
## [[Textbuffer|Textbuffer]]
&nbsp;&nbsp;&nbsp;[[ATTRIBUTES|Textbuffer#ATTRIBUTES]]<br />
&nbsp;&nbsp;&nbsp;[[METHODS|Textbuffer#METHODS]]<br />
## [[Theme|Theme]]
&nbsp;&nbsp;&nbsp;[[format_expand $theme, $format, $flags|Theme#format_expand_$theme,_$format,_$flags]]<br />
&nbsp;&nbsp;&nbsp;[[get_format $theme, $module, $tag|Theme#get_format_$theme,_$module,_$tag]]<br />
&nbsp;&nbsp;&nbsp;[[Loading and Testing|Theme#Loading_and_Testing]]<br />
&nbsp;&nbsp;&nbsp;[[TEMPLATES|Theme#TEMPLATES]]<br />
&nbsp;&nbsp;&nbsp;[[COLOURS|Theme#COLOURS]]<br />
## [[UI|UI]]
&nbsp;&nbsp;&nbsp;[[ATTRIBUTES|UI#ATTRIBUTES]]<br />
&nbsp;&nbsp;&nbsp;[[METHODS|UI#METHODS]]<br />
## [[Window|Window]]
&nbsp;&nbsp;&nbsp;[[ATTRIBUTES|Window#ATTRIBUTES]]<br />
&nbsp;&nbsp;&nbsp;[[METHODS|Window#METHODS]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Printing and Formatting|Window#Printing_and_Formatting]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Window Management|Window#Window_Management]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[Window Item Management|Window#Window_Item_Management]]<br />
## [[Windowitem|Windowitem]]
&nbsp;&nbsp;&nbsp;[[ATTRIBUTES|Windowitem#ATTRIBUTES]]<br />
&nbsp;&nbsp;&nbsp;[[METHODS|Windowitem#METHODS]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[print $str, $level|Windowitem#print_$str,_$level]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[printformat $level, $str, @args|Windowitem#printformat_$level,_$str,_@args]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[command $string|Windowitem#command_$string]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[set_active|Windowitem#set_active]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[change_server $server|Windowitem#change_server_$server]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[is_active|Windowitem#is_active]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[get_dcc $item|Windowitem#get_dcc_$item]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[window|Windowitem#window]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[window_create $automatic|Windowitem#window_create_$automatic]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[activity $data_level $hilight_colour|Windowitem#activity_$data_level_$hilight_colour]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[parse_special $str, $data, $flags|Windowitem#parse_special_$str,_$data,_$flags]]<br />
## [[complete_themes|complete_themes]]
&nbsp;&nbsp;&nbsp;[[Introduction|complete_themes#Introduction]]<br />
&nbsp;&nbsp;&nbsp;[[Misc|complete_themes#Misc]]<br />
&nbsp;&nbsp;&nbsp;[[Replacements|complete_themes#Replacements]]<br />
&nbsp;&nbsp;&nbsp;[[Abstracts|complete_themes#Abstracts]]<br />
&nbsp;&nbsp;&nbsp;[[Formats|complete_themes#Formats]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[fe-common/irc/dcc|complete_themes#fe-common/irc/dcc]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[fe-common/irc/notifylist|complete_themes#fe-common/irc/notifylist]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[fe-common/core|complete_themes#fe-common/core]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[fe-text|complete_themes#fe-text]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[fe-common/perl|complete_themes#fe-common/perl]]<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[[fe-common/irc|complete_themes#fe-common/irc]]<br />
## [[headers|headers]]

