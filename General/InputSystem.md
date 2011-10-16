# Irssi Keyboard Input

This file is concerned only with the `fe-text` version of irssi (that is, the
standard tty client), and investigates the inner workings of the binding,
dispatch and key handling code.

Main files:

* `keyboard` 
 * [`keyboard.c`](https://github.com/shabble/irssi/blob/master/src/fe-common/core/keyboard.c)
 * [`keyboard.h`](https://github.com/shabble/irssi/blob/master/src/fe-common/core/keyboard.h)
* `gui-readline`
 * [`gui-readline.c`](https://github.com/shabble/irssi/blob/master/src/fe-text/gui-readline.c)
 * [`gui-readline.h`](https://github.com/shabble/irssi/blob/master/src/fe-text/gui-readline.h)

Associated Signals:

* "`keyboard created`"
* "`keyboard destroyed`"
* "`key created`"
* "`key destroyed`"
* "`keyinfo created`"
* "`keyinfo destroyed`"
* "`key <keyname>`"
## High Level

## Lower level

