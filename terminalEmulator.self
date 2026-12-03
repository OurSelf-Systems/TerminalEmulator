 '0.2.0'
 '
Copyright 2022 Russell Allen
LICENSE file for license information.
'
["preFileIn" self] value


 '-- Module body'

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'modules' -> () From: ( | {
         'ModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         terminalEmulator = bootstrap define: bootstrap stub -> 'globals' -> 'modules' -> 'terminalEmulator' -> () ToBe: bootstrap addSlotsTo: (
             bootstrap remove: 'copyright' From:
             bootstrap remove: 'directory' From:
             bootstrap remove: 'fileInTimeString' From:
             bootstrap remove: 'myComment' From:
             bootstrap remove: 'postFileIn' From:
             bootstrap remove: 'revision' From:
             bootstrap remove: 'subpartNames' From:
             bootstrap remove: 'tree' From:
             globals modules init copy ) From: bootstrap setObjectAnnotationOf: bootstrap stub -> 'globals' -> 'modules' -> 'terminalEmulator' -> () From: ( |
             {} = 'ModuleInfo: Creator: globals modules terminalEmulator.

CopyDowns:
globals modules init. copy 
SlotsToOmit: copyright directory fileInTimeString myComment postFileIn revision subpartNames tree.

\x7fIsComplete: '.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'modules' -> 'terminalEmulator' -> () From: ( | {
         'Category: state\x7fModuleInfo: Module: terminalEmulator InitialContents: InitializeToExpression: (\'
Copyright 2022 Russell Allen
LICENSE file for license information.
\')\x7fVisibility: public'
        
         copyright <- '
Copyright 2022 Russell Allen
LICENSE file for license information.
'.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'modules' -> 'terminalEmulator' -> () From: ( | {
         'ModuleInfo: Module: terminalEmulator InitialContents: FollowSlot\x7fVisibility: public'
        
         directory <- ''.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'modules' -> 'terminalEmulator' -> () From: ( | {
         'ModuleInfo: Module: terminalEmulator InitialContents: InitializeToExpression: (_CurrentTimeString)\x7fVisibility: public'
        
         fileInTimeString <- _CurrentTimeString.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'modules' -> 'terminalEmulator' -> () From: ( | {
         'ModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         myComment <- ''.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'modules' -> 'terminalEmulator' -> () From: ( | {
         'ModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         postFileIn = ( |
            | 
            worldMorph addBackgroundMenuContributor: terminalEmulator terminalMorph.
            resend.postFileIn).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'modules' -> 'terminalEmulator' -> () From: ( | {
         'ModuleInfo: Module: terminalEmulator InitialContents: InitializeToExpression: (\'0.2.0\')\x7fVisibility: public'
        
         revision <- '0.2.0'.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'modules' -> 'terminalEmulator' -> () From: ( | {
         'ModuleInfo: Module: terminalEmulator InitialContents: FollowSlot\x7fVisibility: private'
        
         subpartNames <- ''.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'modules' -> 'terminalEmulator' -> () From: ( | {
         'ModuleInfo: Module: terminalEmulator InitialContents: InitializeToExpression: (\'terminalEmulator\')'
        
         tree <- 'terminalEmulator'.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> () From: ( | {
         'Category: applications\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         terminalEmulator = bootstrap setObjectAnnotationOf: bootstrap stub -> 'globals' -> 'terminalEmulator' -> () From: ( |
             {} = 'Comment: I give access to the local terminalEmulator
server (assuming one is running).\x7fModuleInfo: Creator: globals terminalEmulator.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> () From: ( | {
         'ModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         buffer = bootstrap setObjectAnnotationOf: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'buffer' -> () From: ( |
             {} = 'Comment: Buffer for Terminal\x7fModuleInfo: Creator: globals terminalEmulator buffer.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'buffer' -> () From: ( | {
         'Category: rows\x7fComment: Add an existing row and its attributes at the bottom, made to fit the buffer width.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         addFitted: row Attrs: a = ( |
            |
            rawContents addLast: (row size = rawWidth ifTrue: [row] False: [fit: row]).
            rawAttrs addLast: (a size = rawWidth ifTrue: [a] False: [fitAttrs: a]).
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'buffer' -> () From: ( | {
         'Category: rows\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         addRow = ( |
            |
            rawContents addLast: blankRow.
            rawAttrs addLast: blankAttrs.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'buffer' -> () From: ( | {
         'Category: strings\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         asString = ( |
            | rawContents joinUsing: '\n').
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'buffer' -> () From: ( | {
         'Category: accessing\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         at: pt Put: char IfOutside: blk = ( |
            |
            (isOutside: pt) ifTrue: [^ blk value].
            (rawContents at: pt y) at: pt x Put: char.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'buffer' -> () From: ( | {
         'Category: rows\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         attrsAt: y = ( |
            | rawAttrs at: y).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'buffer' -> () From: ( | {
         'Category: rows\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         blankAttrs = ( |
            | vector copySize: rawWidth FillingWith: fillAttr).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'buffer' -> () From: ( | {
         'Category: rows\x7fComment: A new row of spaces. Rows are mutable strings, all of the buffer width, and are changed in place.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         blankRow = ( |
            | mutableString copySize: rawWidth FillingWith: ' ').
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'buffer' -> () From: ( | {
         'Category: accessing\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         charAt: pt IfOutside: blk = ( |
            |
            (isOutside: pt) ifTrue: [^ blk value].
            (rawContents at: pt y) at: pt x).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'buffer' -> () From: ( | {
         'ModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         copy = ( |
            |
            ((clone rawContents: sequence copyRemoveAll) rawAttrs: sequence copyRemoveAll) trimmed: 0).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'buffer' -> () From: ( | {
         'Category: rows\x7fComment: The attribute given to the cells of new blank rows.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         fillAttr <- 0.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'buffer' -> () From: ( | {
         'Category: rows\x7fComment: A copy of row padded or cut to the buffer width.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         fit: row = ( |
             r.
            |
            r: blankRow.
            0 to: (row size min: rawWidth) - 1 Do: [|:x| r at: x Put: (row at: x)].
            r).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'buffer' -> () From: ( | {
         'Category: rows\x7fComment: A copy of an attribute row padded or cut to the buffer width.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         fitAttrs: row = ( |
             r.
            |
            r: blankAttrs.
            0 to: (row size min: rawWidth) - 1 Do: [|:x| r at: x Put: (row at: x)].
            r).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'buffer' -> () From: ( | {
         'Category: size\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         height = ( |
            | rawContents size).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'buffer' -> () From: ( | {
         'Category: size\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         height: h = ( |
            |
            [height < h] whileTrue: [addRow].
            [height > h] whileTrue: [rawContents removeLast. rawAttrs removeLast].
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'buffer' -> () From: ( | {
         'Category: size\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         isOutside: pt = ( |
            |
            (pt x < 0) || [(pt y < 0) || [(pt x >= width) || [pt y >= height]]]).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'buffer' -> () From: ( | {
         'ModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         namespace* = bootstrap stub -> 'globals' -> 'terminalEmulator' -> ().
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'buffer' -> () From: ( | {
         'ModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         parent* = bootstrap stub -> 'traits' -> 'clonable' -> ().
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'buffer' -> () From: ( | {
         'Category: rows\x7fComment: The attributes of each row: a vector, as wide as the row, of packed colour and style numbers (see session packAttr).\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         rawAttrs <- sequence copyRemoveAll.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'buffer' -> () From: ( | {
         'Category: internal state\x7fModuleInfo: Module: terminalEmulator InitialContents: InitializeToExpression: (sequence copyRemoveAll.)'
        
         rawContents <- sequence copyRemoveAll.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'buffer' -> () From: ( | {
         'Category: size\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         rawWidth <- 0.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'buffer' -> () From: ( | {
         'Category: rows\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         removeLast: n = ( |
            | n do: [rawContents removeLast. rawAttrs removeLast]. self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'buffer' -> () From: ( | {
         'Category: rows\x7fComment: Remove n rows starting at row i.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         removeRows: n At: i = ( |
             kept.
             keptAttrs.
            |
            n <= 0 ifTrue: [^ self].
            kept: sequence copyRemoveAll.
            keptAttrs: sequence copyRemoveAll.
            rawContents do: [|:row. :y| ((y < i) || [y >= (i + n)]) ifTrue: [
              kept addLast: row.
              keptAttrs addLast: (rawAttrs at: y)]].
            rawContents: kept.
            rawAttrs: keptAttrs.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'buffer' -> () From: ( | {
         'Category: rows\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         rowAt: y = ( |
            | rawContents at: y).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'buffer' -> () From: ( | {
         'Category: rows\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         rowAt: y Put: row Attrs: a = ( |
            |
            rawContents at: y Put: row.
            rawAttrs at: y Put: a.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'buffer' -> () From: ( | {
         'Category: rows\x7fComment: Rows t to b-1 move down one\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         scrollDownFrom: t To: b = ( |
            |
            b downTo: t + 1 Do: [|:y|
              rawContents at: y Put: (rawContents at: y - 1).
              rawAttrs at: y Put: (rawAttrs at: y - 1)].
            rawContents at: t Put: blankRow.
            rawAttrs at: t Put: blankAttrs.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'buffer' -> () From: ( | {
         'Category: rows\x7fComment: Rows t+1 to b move up one\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         scrollUpFrom: t To: b = ( |
            |
            t to: b - 1 Do: [|:y|
              rawContents at: y Put: (rawContents at: y + 1).
              rawAttrs at: y Put: (rawAttrs at: y + 1)].
            rawContents at: b Put: blankRow.
            rawAttrs at: b Put: blankAttrs.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'buffer' -> () From: ( | {
         'Category: size\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         size = ( |
            | 
            width @ height).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'buffer' -> () From: ( | {
         'Category: size\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         size: pt = ( |
            |
            width: pt x. height: pt y. self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'buffer' -> () From: ( | {
         'Category: rows\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         trimTop: l = ( |
            |
            l do: [rawContents removeFirst. rawAttrs removeFirst].
            trimmed: trimmed + l.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'buffer' -> () From: ( | {
         'Category: rows\x7fComment: How many rows have been dropped from the top so far. A row keeps the same number, this count plus its index, for as long as it is in the buffer.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         trimmed <- 0.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'buffer' -> () From: ( | {
         'Category: strings\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         viewStringFrom: top = ( |
             t.
            | 
            t: (top max: 0) min: rawContents size.
            (rawContents copyFrom: t UpTo: rawContents size) joinUsing: '\n').
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'buffer' -> () From: ( | {
         'Category: size\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         width = ( |
            | rawWidth).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'buffer' -> () From: ( | {
         'Category: size\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         width: w = ( |
            |
            w = rawWidth ifTrue: [^ self].
            rawWidth: w.
            0 to: height - 1 Do: [|:y|
              rawContents at: y Put: (fit: (rawContents at: y)).
              rawAttrs at: y Put: (fitAttrs: (rawAttrs at: y))].
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> () From: ( | {
         'Category: prototypes\x7fComment: Turns key presses in a terminal into the bytes its session sends to the shell.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         keyHandler = bootstrap setObjectAnnotationOf: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'keyHandler' -> () From: ( |
             {} = 'ModuleInfo: Creator: globals terminalEmulator keyHandler.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'keyHandler' -> () From: ( | {
         'Category: keys\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         acceptTextChanges: evt = ( |
            | session insertEnter. self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'keyHandler' -> () From: ( | {
         'Category: keys\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         backspace = ( |
            | session insertBackspace. self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'keyHandler' -> () From: ( | {
         'Category: keys\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         backward_char = ( |
            | session insertLeftArrow. self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'keyHandler' -> () From: ( | {
         'Category: keys\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         beginning_of_line = ( |
            | session insertHome. self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'keyHandler' -> () From: ( | {
         'Category: keys\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         cancelTextChanges: evt = ( |
            | session insertEscape. self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'keyHandler' -> () From: ( | {
         'Category: keys\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         copy_cmd = ( |
            | morph copySelection. self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'keyHandler' -> () From: ( | {
         'Category: keys\x7fComment: Nothing can be cut from a terminal, so cut copies.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         cut_cmd = ( |
            | morph copySelection. self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'keyHandler' -> () From: ( | {
         'Category: keys\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         deleteForward = ( |
            | session insertDelete. self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'keyHandler' -> () From: ( | {
         'Category: keys\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         end_of_line = ( |
            | session insertEnd. self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'keyHandler' -> () From: ( | {
         'Category: keys\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         forward_char = ( |
            | session insertRightArrow. self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'keyHandler' -> () From: ( | {
         'Category: keys\x7fComment: Alt with a key sends ESC and then the key, which is what shells and editors take as meta.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         handlePressWithAltDown: combo IfCannot: b = ( |
             k.
            |
            k: combo nonmodifierKeyCap.
            k isPrintable ifTrue: [session insertEscape. session insertPrintableChar: k character. ^ self].
            handlePressWithNoModifiers: combo IfCannot: b).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'keyHandler' -> () From: ( | {
         'Category: keys\x7fComment: Control with a letter sends that control character.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         handlePressWithControlDown: combo IfCannot: b = ( |
             k.
            |
            k: combo nonmodifierKeyCap.
            k isArrow ifTrue: [^ handleSmallArrowPress: combo IfCannot: b].
            k isPrintable ifTrue: [session insertControl: k character. ^ self].
            handlePressWithNoModifiers: combo IfCannot: b).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'keyHandler' -> () From: ( | {
         'Category: keys\x7fComment: Page up and page down go to the shell\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         handlePressWithNoModifiers: combo IfCannot: b = ( |
             k.
            |
            k: combo nonmodifierKeyCap.
            keyCaps oddballs pageUp = k ifTrue: [
              combo shiftIsDown ifTrue: [morph pageBack] False: [session insertPageUp].
              ^ self].
            keyCaps oddballs pageDown = k ifTrue: [
              combo shiftIsDown ifTrue: [morph pageForward] False: [session insertPageDown].
              ^ self].
            resend.handlePressWithNoModifiers: combo IfCannot: b).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'keyHandler' -> () From: ( | {
         'Category: keys\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         insert_char: c = ( |
            | session insertPrintableChar: c. self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'keyHandler' -> () From: ( | {
         'Comment: The ui2 key dispatch: it sorts each press by its modifiers and sends one of the messages below.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         keys* = bootstrap stub -> 'traits' -> 'abstractUI2Event' -> 'editorKeyCapComboHandler' -> ().
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'keyHandler' -> () From: ( | {
         'Comment: The morph the keys were typed into.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         morph.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'keyHandler' -> () From: ( | {
         'Category: keys\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         next_line = ( |
            | session insertDownArrow. self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'keyHandler' -> () From: ( | {
         'ModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         parent* = bootstrap stub -> 'traits' -> 'clonable' -> ().
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'keyHandler' -> () From: ( | {
         'Category: keys\x7fComment: Paste goes to the shell as if typed.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         paste_cmd = ( |
             s.
            |
            morph isInWorld ifFalse: [^ self].
            s: (ui2_textBuffer contentsForWorld: morph world) asString copyMutable.
            s mapBy: [|:c| '\n' = c ifTrue: ['\r'] False: [c]].
            session insertString: s.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'keyHandler' -> () From: ( | {
         'Category: keys\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         previous_line = ( |
            | session insertUpArrow. self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'keyHandler' -> () From: ( | {
         'ModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         session.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'keyHandler' -> () From: ( | {
         'Category: keys\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         split_line = ( |
            | session insertEnter. self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'keyHandler' -> () From: ( | {
         'Category: keys\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         tab = ( |
            | session insertTab. self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> () From: ( | {
         'ModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         morphLabel = bootstrap define: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'morphLabel' -> () ToBe: bootstrap addSlotsTo: (
             bootstrap remove: 'parent' From:
             bootstrap remove: 'prototype' From:
             globals rowMorph copyRemoveAllMorphs ) From: bootstrap setObjectAnnotationOf: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'morphLabel' -> () From: ( |
             {} = 'ModuleInfo: Creator: globals terminalEmulator morphLabel.

CopyDowns:
globals rowMorph. copyRemoveAllMorphs 
SlotsToOmit: parent prototype.

\x7fIsComplete: '.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'morphLabel' -> () From: ( | {
         'ModuleInfo: Module: terminalEmulator InitialContents: FollowSlot\x7fVisibility: private'
        
         parent* = bootstrap setObjectAnnotationOf: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'morphLabel' -> 'parent' -> () From: ( |
             {} = 'ModuleInfo: Creator: globals terminalEmulator morphLabel parent.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'morphLabel' -> 'parent' -> () From: ( | {
         'ModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         closeButtonOn: m = ( |
             b.
            | 
            b: ui2Button copy.
            b label: 'X'.
            b target: m.
            b scriptBlock: [target animatedDelete].
            b).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'morphLabel' -> 'parent' -> () From: ( | {
         'Category: building\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         copyOn: ownerMorph = ( |
             lbl.
             m.
            |
            m: resend.copy.
            m color: paint named: 'outlinerGray'.
            m borderWidth: 6.
            lbl: labelMorph copy label: 'Terminal'.
            m addMorphLast: lbl.
            ownerMorph titleMorph: lbl.
            m addMorphLast: spacer.
            m addMorphLast: closeButtonOn: ownerMorph.
            m beFlexible.
            m).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'morphLabel' -> 'parent' -> () From: ( | {
         'ModuleInfo: Module: terminalEmulator InitialContents: FollowSlot\x7fVisibility: public'
        
         morphTypeName = 'terminalEmulator morphLabel'.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'morphLabel' -> 'parent' -> () From: ( | {
         'ModuleInfo: Module: terminalEmulator InitialContents: FollowSlot\x7fVisibility: public'
        
         parent* = bootstrap stub -> 'traits' -> 'rowMorph' -> ().
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'morphLabel' -> 'parent' -> () From: ( | {
         'ModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         spacer = ( |
            | 
            transparentSpacerMorph copyV: 6).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'morphLabel' -> () From: ( | {
         'Category: filing out\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot\x7fVisibility: public'
        
         prototype = ( |
            | terminalEmulator morphLabel).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> () From: ( | {
         'ModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         preferences = bootstrap setObjectAnnotationOf: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'preferences' -> () From: ( |
             {} = 'ModuleInfo: Creator: globals terminalEmulator preferences.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'preferences' -> () From: ( | {
         'Category: appearance\x7fComment: The colour behind text that has no background colour of its own.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         background <- paint named: 'white'.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'preferences' -> () From: ( | {
         'Category: appearance\x7fComment: A fixed-width font for the terminal.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         fontName <- 'courier'.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'preferences' -> () From: ( | {
         'Category: appearance\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         fontSize <- 12.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'preferences' -> () From: ( | {
         'Category: appearance\x7fComment: The colour of text that has no colour of its own.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         foreground <- paint named: 'black'.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'preferences' -> () From: ( | {
         'ModuleInfo: Module: terminalEmulator InitialContents: InitializeToExpression: (\'/usr/bin/env bash -i -\')'
        
         preferredShellInvocation <- '/usr/bin/env bash -i -'.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'preferences' -> () From: ( | {
         'ModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         ptyBroker <- '/Users/russellallen/GitHub/TerminalEmulator/ptybroker.py'.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'preferences' -> () From: ( | {
         'Category: preferences\x7fComment: The TERM the shell is given. The emulator covers what xterm and vt100 programs ask for, apart from colour and other text attributes, which are ignored.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         termType <- 'xterm'.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> () From: ( | {
         'Category: prototypes\x7fComment: The triangle below a terminal scroll bar that is dragged to resize the terminal.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         resizeCornerMorph = bootstrap define: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'resizeCornerMorph' -> () ToBe: bootstrap addSlotsTo: (
             bootstrap remove: 'parent' From:
             bootstrap remove: 'prototype' From:
             globals morph copyRemoveAllMorphs ) From: bootstrap setObjectAnnotationOf: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'resizeCornerMorph' -> () From: ( |
             {} = 'ModuleInfo: Creator: globals terminalEmulator resizeCornerMorph.

CopyDowns:
globals morph. copyRemoveAllMorphs
SlotsToOmit: parent prototype.

\x7fIsComplete: '.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'resizeCornerMorph' -> () From: ( | {
         'ModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         parent* = bootstrap setObjectAnnotationOf: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'resizeCornerMorph' -> 'parent' -> () From: ( |
             {} = 'ModuleInfo: Creator: globals terminalEmulator resizeCornerMorph parent.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'resizeCornerMorph' -> 'parent' -> () From: ( | {
         'Category: drawing\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         baseDrawOn: aCanvas = ( |
             b.
            |
            b: baseBounds.
            aCanvas fillPolygon: (((b left + 1) @ (b bottom - 1)) & ((b right - 1) @ (b bottom - 1)) & ((b right - 1) @ (b top + 1))) asVector
                          Color: (paint named: 'gray').
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'resizeCornerMorph' -> 'parent' -> () From: ( | {
         'Category: copying\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         copyTarget: t = ( |
             m.
            |
            m: copy.
            m target: t.
            m beRigid.
            m setWidth: 12 Height: 12.
            m).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'resizeCornerMorph' -> 'parent' -> () From: ( | {
         'Category: events\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         leftMouseDown: evt = ( |
            |
            target ifNotNil: [target startResizeFrom: evt].
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'resizeCornerMorph' -> 'parent' -> () From: ( | {
         'Category: events\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         mapReferencesUsing: dict = ( |
            |
            dict if: target IsPresentDo: [|:n| target: n].
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'resizeCornerMorph' -> 'parent' -> () From: ( | {
         'ModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         morphTypeName = 'terminalEmulator resizeCornerMorph'.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'resizeCornerMorph' -> 'parent' -> () From: ( | {
         'ModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         parent* = bootstrap stub -> 'traits' -> 'morph' -> ().
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'resizeCornerMorph' -> () From: ( | {
         'Category: filing out\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         prototype = ( |
            | terminalEmulator resizeCornerMorph).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'resizeCornerMorph' -> () From: ( | {
         'Comment: The screenMorph I resize.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         target.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> () From: ( | {
         'Category: prototypes\x7fComment: Draws a session as a grid of character cells, with colours, styles and a block cursor, and passes typing to it. My size comes from the size of the grid.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         screenMorph = bootstrap define: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> () ToBe: bootstrap addSlotsTo: (
             bootstrap remove: 'parent' From:
             bootstrap remove: 'prototype' From:
             globals morph copyRemoveAllMorphs ) From: bootstrap setObjectAnnotationOf: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> () From: ( |
             {} = 'ModuleInfo: Creator: globals terminalEmulator screenMorph.

CopyDowns:
globals morph. copyRemoveAllMorphs
SlotsToOmit: parent prototype.

\x7fIsComplete: '.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> () From: ( | {
         'Category: metrics\x7fComment: Distance from the top of a cell to the baseline of its text.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         cellAscent <- 11.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> () From: ( | {
         'Category: metrics\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         cellHeight <- 15.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> () From: ( | {
         'Category: metrics\x7fComment: Width of a character cell, a whole number of pixels. Every character is drawn at its own cell so columns always line up.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         cellWidth <- 7.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> () From: ( | {
         'Category: mouse state\x7fComment: What a mouse drag is doing: 0 nothing, 1 selecting text, 2 resizing.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         dragMode <- 0.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> () From: ( | {
         'Category: terminal state\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         isConnected <- bootstrap stub -> 'globals' -> 'false' -> ().
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> () From: ( | {
         'Category: terminal state\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         keyHandler.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> () From: ( | {
         'ModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         parent* = bootstrap setObjectAnnotationOf: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> 'parent' -> () From: ( |
             {} = 'ModuleInfo: Creator: globals terminalEmulator screenMorph parent.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> 'parent' -> () From: ( | {
         'Category: size\x7fComment: Column @ row number of the cell under a point given relative to my top left corner.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         absCellAt: pt = ( |
             p.
            |
            p: cellAt: pt.
            p x @ (p y + shown topRow)).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> 'parent' -> () From: ( | {
         'Category: drawing\x7fComment: Only the rows inside the area being redrawn are drawn.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         baseDrawOn: aCanvas = ( |
             c.
             st.
             y0 <- 0.
             y1.
            |
            aCanvas fillRectangle: baseBounds Color: terminalEmulator preferences background.
            st: shown.
            st ifNil: [^ self].
            c: aCanvas copyOffset: position.
            y1: st rows size - 1.
            aCanvas redrawBox ifNil: [] IfNotNil: [|:box|
              y0: ((((box top    - c offset y) - margin) / cellHeight) floor asInteger) max: 0.
              y1: ((((box bottom - c offset y) - margin) / cellHeight) floor asInteger) min: y1].
            aCanvas withClip: baseBounds Do: [
              y0 to: y1 Do: [|:y| drawRow: (st rows at: y) Attrs: (st attrs at: y) Y: y On: c].
              drawSelectionOf: st On: c.
              drawCursorOf: st On: c].
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> 'parent' -> () From: ( | {
         'Category: colours\x7fComment: Red, green, blue (0 to 255) of the 8 normal and 8 bright colours.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         basicColours = ( |
            |
            (  0 &   0 &   0  &  205 &   0 &   0  &    0 & 205 &   0  &  205 & 205 &   0  &
               0 &   0 & 238  &  205 &   0 & 205  &    0 & 205 & 205  &  229 & 229 & 229  &
             127 & 127 & 127  &  255 &   0 &   0  &    0 & 255 &   0  &  255 & 255 &   0  &
              92 &  92 & 255  &  255 &   0 & 255  &    0 & 255 & 255  &  255 & 255 & 255) asVector).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> 'parent' -> () From: ( | {
         'Category: metrics\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         boldFontSpec = ( |
            |
            fontSpec copyName: terminalEmulator preferences fontName
                         Size: terminalEmulator preferences fontSize
                        Style: 'bold').
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> 'parent' -> () From: ( | {
         'Category: colours\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         buildPalette = ( |
             b.
             p.
            |
            p: vector copySize: 256.
            b: basicColours.
            0 to: 15 Do: [|:i|
              p at: i Put: (paintRed: (b at: i * 3) Green: (b at: (i * 3) + 1) Blue: (b at: (i * 3) + 2))].
            0 to: 215 Do: [|:i|
              p at: 16 + i Put: (paintRed: (cubeLevel: i / 36) Green: (cubeLevel: (i / 6) % 6) Blue: (cubeLevel: i % 6))].
            0 to: 23 Do: [|:i. v|
              v: 8 + (i * 10).
              p at: 232 + i Put: (paintRed: v Green: v Blue: v)].
            p).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> 'parent' -> () From: ( | {
         'Category: scrolling\x7fComment: Make the column that goes beside me: my scroll bar, a sliderMorph that shows where the view is in the history and can be dragged, with the resize corner below it.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         buildScrollBar = ( |
             col.
             f.
             s.
            |
            s: sliderMorph copyTransparent.
            s sliderColor: paint named: 'gray'.
            s maxValue: 1.0.
            s myValue: 0.0.
            s sliderProportionalLength: 1.0.
            s target: self.
            s selector: 'scrollTo:'.
            slider: s.
            f: frameMorph copyTransparent.
            f borderWidth: 2.
            f frameStyle: frameMorph flatStyle.
            f beShrinkWrapHorizontally.
            f beFlexibleVertically.
            f addMorphLast: s.
            col: columnMorph copy color: paint named: 'transparent'.
            col borderWidth: 0.
            col addMorphLast: f.
            col addMorphLast: (terminalEmulator resizeCornerMorph copyTarget: self).
            col beShrinkWrapHorizontally.
            col beFlexibleVertically.
            col).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> 'parent' -> () From: ( | {
         'Category: colours\x7fComment: The 256 paints of the xterm palette, built when first needed and shared by all terminals.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         cachedPalette.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> 'parent' -> () From: ( | {
         'Category: size\x7fComment: The cell under a point given relative to my top left corner.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         cellAt: pt = ( |
             g.
            |
            g: gridSize.
            ((((pt x - margin) max: 0) / cellWidth) min: g x - 1) @
            ((((pt y - margin) max: 0) / cellHeight) min: g y - 1)).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> 'parent' -> () From: ( | {
         'Category: selection\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         clearSelection = ( |
            | selEnd: nil. changed. self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> 'parent' -> () From: ( | {
         'Category: connecting\x7fComment: Start showing the session. Call once I am in a world.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         connect = ( |
            |
            isConnected ifFalse: [
              setMetrics.
              startGettingStepped.
              isConnected: true].
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> 'parent' -> () From: ( | {
         'Category: copying\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         copyOnNewSessionForShell: preferredShell = ( |
            |
            copyOnSession: (terminalEmulator session copyConnectedOnShell: preferredShell)).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> 'parent' -> () From: ( | {
         'Category: copying\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         copyOnSession: s = ( |
             m.
            |
            m: copy.
            m session: s.
            s publish.
            m shown: s publicState.
            m keyHandler: ((terminalEmulator keyHandler copy session: s) morph: m).
            m isConnected: false.
            m color: terminalEmulator preferences background.
            m beRigid.
            m fitToGrid.
            m).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> 'parent' -> () From: ( | {
         'Category: selection\x7fComment: Put the selected text on the clipboard.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         copySelection = ( |
            |
            isInWorld && [hasSelection] ifTrue: [
              ui2_textBuffer setContentsTo: selectedText ForWorld: world].
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> 'parent' -> () From: ( | {
         'Category: colours\x7fComment: One of the six levels of the colour cube.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         cubeLevel: n = ( |
            |
            0 = n ifTrue: [0] False: [55 + (n * 40)]).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> 'parent' -> () From: ( | {
         'Category: drawing\x7fComment: Ask for a redraw of just the rows that differ between two views, or of everything when too much differs to tell.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         damageFrom: old To: st = ( |
             curMoved.
             n.
             nc.
             oc.
             runStart.
            |
            old ifNil: [^ changed].
            n: st rows size.
            (n != old rows size) || [(st rows at: 0) size != (old rows at: 0) size] ifTrue: [^ changed].
            (st topRow != old topRow) && [hasSelection] ifTrue: [^ changed].
            oc: old cursorPosition y + old viewOffset.
            nc: st cursorPosition y + st viewOffset.
            curMoved: (old cursorPosition != st cursorPosition) || [(old cursorVisible != st cursorVisible) || [oc != nc]].
            0 to: n - 1 Do: [|:y. d|
              d: ((st rows at: y) != (old rows at: y)) || [(st attrs at: y) != (old attrs at: y)].
              d: d || [curMoved && [(y = oc) || [y = nc]]].
              d ifTrue: [runStart ifNil: [runStart: y]]
                 False: [runStart ifNotNil: [damageRows: runStart To: y - 1. runStart: nil]]].
            runStart ifNotNil: [damageRows: runStart To: n - 1].
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> 'parent' -> () From: ( | {
         'Category: drawing\x7fComment: Ask for rows y0 to y1 to be redrawn.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         damageRows: y0 To: y1 = ( |
            |
            isInWorld ifFalse: [^ self].
            damagedLeft: 0
                  Right: bounds size x
                    Top: (margin + (y0 * cellHeight)) - 1
                 Bottom: (margin + ((y1 + 1) * cellHeight)) + 1
                   From: self.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> 'parent' -> () From: ( | {
         'Category: connecting\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         disconnect = ( |
            |
            (isConnected && [isInWorld]) ifTrue: [stopGettingStepped].
            session disconnect.
            isConnected: false.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> 'parent' -> () From: ( | {
         'Category: drawing\x7fComment: A solid block when I have the keyboard, an outline when I do not, nothing when the program has hidden the cursor, the shell has gone, or the view is scrolled past it.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         drawCursorOf: st On: c = ( |
             p.
             r.
             y.
            |
            st cursorVisible ifFalse: [^ self].
            session ended ifTrue: [^ self].
            p: st cursorPosition.
            y: p y + st viewOffset.
            (y < st rows size) && [p x < (st rows at: y) size] ifFalse: [^ self].
            r: ((margin + (p x * cellWidth)) @ (margin + (y * cellHeight))) ## (cellWidth @ cellHeight).
            hasFocus ifFalse: [^ c rectangle: r Color: terminalEmulator preferences foreground].
            c fillRectangle: r Color: terminalEmulator preferences foreground.
            drawText: (st rows at: y) From: p x To: p x + 1 Y: y
                FontSpec: textFontSpec
                Color: terminalEmulator preferences background On: c.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> 'parent' -> () From: ( | {
         'Category: drawing\x7fComment: Draw a row as runs of cells that share an attribute.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         drawRow: row Attrs: a Y: y On: c = ( |
             cur.
             start <- 0.
             w.
            |
            w: row size min: a size.
            0 = w ifTrue: [^ self].
            cur: a at: 0.
            1 to: w Do: [|:x|
              (x = w) || [(a at: x) != cur] ifTrue: [
                drawRun: row From: start To: x Attr: cur Y: y On: c.
                start: x.
                x < w ifTrue: [cur: a at: x]]].
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> 'parent' -> () From: ( | {
         'Category: drawing\x7fComment: Draw cells x0 up to x1 of a row, which all have attribute a.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         drawRun: row From: x0 To: x1 Attr: a Y: y On: c = ( |
             bgN.
             bgP.
             fgP.
             fl.
             left.
             t.
             top.
             w.
            |
            fl: a / 262144.
            bgN: (a / 512) % 512.
            fgP: foregroundPaint: a % 512 Flags: fl.
            0 = bgN ifFalse: [bgP: palette at: bgN - 1].
            0 != (fl && 4) ifTrue: [
              "reverse video"
              t: fgP.
              fgP: (bgP ifNil: [terminalEmulator preferences background] IfNotNil: [bgP]).
              bgP: t].
            left: margin + (x0 * cellWidth).
            top:  margin + (y * cellHeight).
            w: (x1 - x0) * cellWidth.
            bgP ifNotNil: [c fillRectangle: ((left @ top) ## (w @ cellHeight)) Color: bgP].
            drawText: row From: x0 To: x1 Y: y
                FontSpec: (0 != (fl && 1) ifTrue: [boldFontSpec] False: [textFontSpec])
                Color: fgP On: c.
            0 != (fl && 2) ifTrue: [
              c fillRectangle: ((left @ ((top + cellAscent) + 1)) ## (w @ 1)) Color: fgP].
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> 'parent' -> () From: ( | {
         'Category: drawing\x7fComment: Selected text is shown with the default colours swapped.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         drawSelectionOf: st On: c = ( |
            |
            selectedRowsOf: st Do: [|:y. :x0. :x1|
              c fillRectangle: (((margin + (x0 * cellWidth)) @ (margin + (y * cellHeight))) ## (((x1 - x0) * cellWidth) @ cellHeight))
                        Color: terminalEmulator preferences foreground.
              drawText: (st rows at: y) From: x0 To: x1 Y: y
                  FontSpec: textFontSpec
                  Color: terminalEmulator preferences background On: c].
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> 'parent' -> () From: ( | {
         'Category: drawing\x7fComment: Draw the characters of cells x0 up to x1 of a row, each in its own cell.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         drawText: row From: x0 To: x1 Y: y FontSpec: f Color: p On: c = ( |
             base.
            |
            base: (margin + (y * cellHeight)) + cellAscent.
            x0 to: x1 - 1 Do: [|:x. ch|
              ch: row at: x.
              ' ' = ch ifFalse: [
                c text: ch At: (margin + (x * cellWidth)) @ base FontSpec: f Color: p]].
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> 'parent' -> () From: ( | {
         'Category: size\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         fitToGrid = ( |
             n.
            |
            n: naturalSize.
            setWidth: n x Height: n y.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> 'parent' -> () From: ( | {
         'Category: colours\x7fComment: The paint for a foreground number from a cell attribute. Bold text in one of the 8 normal colours is shown bright.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         foregroundPaint: f Flags: fl = ( |
            |
            0 = f ifTrue: [^ terminalEmulator preferences foreground].
            (f <= 8) && [0 != (fl && 1)] ifTrue: [^ palette at: f + 7].
            palette at: f - 1).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> 'parent' -> () From: ( | {
         'Category: size\x7fComment: The largest grid, of at least 20 @ 4, that fits in a pixel size.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         gridFor: sz = ( |
            |
            (((sz x - (2 * margin)) / cellWidth) max: 20) @
            (((sz y - (2 * margin)) / cellHeight) max: 4)).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> 'parent' -> () From: ( | {
         'Category: size\x7fComment: Columns @ rows of the session.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         gridSize = ( |
            | session rawContents width @ session rawContentsView).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> 'parent' -> () From: ( | {
         'Category: size\x7fComment: Change the terminal to g columns @ rows, tell the shell, and take the size that shows exactly that.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         gridSize: g = ( |
            |
            session stateLock protect: [
              session viewRow: nil.
              session resize: g.
              session publish].
            shown: session publicState.
            fitToGrid.
            changed.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> 'parent' -> () From: ( | {
         'Category: events\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         hasFocus = ( |
            |
            isInWorld && [world hands anySatisfy: [|:h| h isAKeyboardSubscriber: self]]).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> 'parent' -> () From: ( | {
         'Category: selection\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         hasSelection = ( |
            | selAnchor isNotNil && [selEnd isNotNil]).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> 'parent' -> () From: ( | {
         'Category: selection\x7fComment: Does cell p come no later than cell q, reading left to right and top to bottom?\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         is: p Before: q = ( |
            | (p y < q y) || [(p y = q y) && [p x <= q x]]).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> 'parent' -> () From: ( | {
         'Category: events\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         keyDown: evt = ( |
            |
            (evt sourceHand isAKeyboardSubscriber: self) ifFalse: [^ dropThroughMarker].
            evt sendMessageToHandleKeyboardEventTo: keyHandler.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> 'parent' -> () From: ( | {
         'Category: events\x7fComment: Select the word under the mouse.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         leftDoubleClick: evt = ( |
             p.
             row.
             x0.
             x1.
            |
            dragMode: 0.
            p: cellAt: evt cursorPoint - globalPosition.
            p y < shown rows size ifFalse: [^ self].
            row: shown rows at: p y.
            (p x < row size) && [' ' != (row at: p x)] ifFalse: [^ self].
            x0: p x.
            [(x0 > 0) && [' ' != (row at: x0 - 1)]] whileTrue: [x0: x0 - 1].
            x1: p x.
            [(x1 < (row size - 1)) && [' ' != (row at: x1 + 1)]] whileTrue: [x1: x1 + 1].
            selAnchor: x0 @ (p y + shown topRow).
            selEnd: x1 @ (p y + shown topRow).
            selSnapshot: selectedText.
            changed.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> 'parent' -> () From: ( | {
         'Category: events\x7fComment: A press gives me the keyboard and starts a selection.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         leftMouseDown: evt = ( |
            |
            evt sourceHand subscribeKeyboardExclusive: self.
            dragMode: 1.
            selAnchor: absCellAt: evt cursorPoint - globalPosition.
            selEnd: nil.
            evt sourceHand subscribeUntilAllUp: self.
            changed.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> 'parent' -> () From: ( | {
         'Category: events\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         leftMouseUp: evt = ( |
            |
            1 = dragMode ifTrue: [selSnapshot: selectedText].
            dragMode: 0.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> 'parent' -> () From: ( | {
         'Category: metrics\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         margin = 3.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> 'parent' -> () From: ( | {
         'Category: events\x7fComment: The middle button menu.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         middleMouseDown: evt = ( |
             m.
            |
            m: ui2Menu copy.
            hasSelection ifTrue: [
              m addButtonTarget: self ScriptBlock: [target copySelection] Label: 'Copy'].
            m addButtonTarget: self ScriptBlock: [target keyHandler paste_cmd] Label: 'Paste'.
            m popUp: evt.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> 'parent' -> () From: ( | {
         'ModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         morphTypeName = 'terminalEmulator screenMorph'.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> 'parent' -> () From: ( | {
         'Category: events\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         mouseMove: evt = ( |
             p.
            |
            1 = dragMode ifTrue: [
              p: absCellAt: evt cursorPoint - globalPosition.
              selEnd isNotNil || [p != selAnchor] ifTrue: [selEnd: p. changed].
              ^ self].
            2 = dragMode ifTrue: [
              p: gridFor: (evt cursorPoint - resizeGrabOffset) - globalPosition.
              p = gridSize ifFalse: [changed. gridSize: p].
              ^ self].
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> 'parent' -> () From: ( | {
         'Category: size\x7fComment: My size in pixels for the current grid.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         naturalSize = ( |
             g.
            |
            g: gridSize.
            ((g x * cellWidth) + (2 * margin)) @ ((g y * cellHeight) + (2 * margin))).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> 'parent' -> () From: ( | {
         'Category: scrolling\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         pageBack = ( |
            | scrollBy: (gridSize y - 1) max: 1).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> 'parent' -> () From: ( | {
         'Category: scrolling\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         pageForward = ( |
            | scrollBy: ((gridSize y - 1) max: 1) negate).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> 'parent' -> () From: ( | {
         'Category: colours\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         paintRed: r Green: g Blue: b = ( |
            |
            paint copyRed: r asFloat / 255.0 Green: g asFloat / 255.0 Blue: b asFloat / 255.0).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> 'parent' -> () From: ( | {
         'Category: colours\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         palette = ( |
            |
            cachedPalette ifNil: [cachedPalette: buildPalette].
            cachedPalette).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> 'parent' -> () From: ( | {
         'ModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         parent* = bootstrap stub -> 'traits' -> 'morph' -> ().
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> 'parent' -> () From: ( | {
         'Category: size\x7fComment: Grow or shrink by about d pixels, to a whole number of cells.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         resizeBy: d = ( |
            |
            gridSize: (gridFor: bounds size + d)).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> 'parent' -> () From: ( | {
         'Category: size\x7fComment: The Resize item of the morph menu: drag my corner to a point.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         resizePoint: p = ( |
            |
            gridSize: (gridFor: p - globalBounds origin)).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> 'parent' -> () From: ( | {
         'Category: scrolling\x7fComment: Scroll n rows back into history, or forward if n is negative.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         scrollBy: n = ( |
            | session scrollViewBy: n. self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> 'parent' -> () From: ( | {
         'Category: scrolling\x7fComment: Sent by the scroll bar: 1.0 is the oldest history and 0.0 the screen.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         scrollTo: v = ( |
             st.
            |
            st: session publicState.
            scrollBy: (v * st historySize) asInteger - st viewOffset).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> 'parent' -> () From: ( | {
         'Category: selection\x7fComment: The first selected cell.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         selFirst = ( |
            | (is: selAnchor Before: selEnd) ifTrue: [selAnchor] False: [selEnd]).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> 'parent' -> () From: ( | {
         'Category: selection\x7fComment: The last selected cell.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         selLast = ( |
            | (is: selAnchor Before: selEnd) ifTrue: [selEnd] False: [selAnchor]).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> 'parent' -> () From: ( | {
         'Category: selection\x7fComment: Call the block with each selected row that is in view (its place on the screen, not its number) and the range of columns, x0 up to x1, selected in it.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         selectedRowsOf: st Do: blk = ( |
             a.
             b.
            |
            hasSelection ifFalse: [^ self].
            a: selFirst.
            b: selLast.
            (a y max: st topRow) to: (b y min: (st topRow + st rows size) - 1) Do: [|:n. row. x0. x1. y|
              y: n - st topRow.
              row: st rows at: y.
              x0: (n = a y ifTrue: [a x] False: [0]).
              x1: (n = b y ifTrue: [b x + 1] False: [row size]) min: row size.
              x0 < x1 ifTrue: [blk value: y With: x0 With: x1]].
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> 'parent' -> () From: ( | {
         'Category: selection\x7fComment: The selected text, whether or not it is in view. Rows lose their trailing blanks and are joined with newlines.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         selectedText = ( |
             a.
             b.
             first <- bootstrap stub -> 'globals' -> 'true' -> ().
             r <- ''.
            |
            hasSelection ifFalse: [^ ''].
            a: selFirst.
            b: selLast.
            a y to: b y Do: [|:n. row. x0. x1. k|
              row: session rowTextAtRow: n.
              row ifNotNil: [
                x0: (n = a y ifTrue: [a x] False: [0]) min: row size.
                x1: (n = b y ifTrue: [b x + 1] False: [row size]) min: row size.
                k: x1.
                [(k > x0) && [' ' = (row at: k - 1)]] whileTrue: [k: k - 1].
                first ifFalse: [r: r, '\n'].
                first: false.
                r: r, (row copyFrom: x0 UpTo: k)]].
            r).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> 'parent' -> () From: ( | {
         'Category: metrics\x7fComment: Measure the font. This needs an open window, so it waits until I am in a world.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         setMetrics = ( |
             fs.
            |
            isInWorld ifFalse: [^ self].
            fs: world anyOpenWindowCanvas structForFontSpec: textFontSpec.
            cellWidth: ((((fs textWidth: 'mmmmmmmmmm') asFloat / 10) + 0.5) floor asInteger) max: 1.
            cellAscent: fs ascent ceil asInteger.
            cellHeight: (cellAscent + fs descent ceil asInteger) + 1.
            fitToGrid).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> 'parent' -> () From: ( | {
         'Category: events\x7fComment: Sent by the resize corner when it is pressed: follow the mouse, resizing in whole cells, until the button comes up.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         startResizeFrom: evt = ( |
            |
            evt sourceHand subscribeKeyboardExclusive: self.
            dragMode: 2.
            resizeGrabOffset: evt cursorPoint - globalBounds bottomRight.
            evt sourceHand subscribeUntilAllUp: self.
            changed.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> 'parent' -> () From: ( | {
         'Category: connecting\x7fComment: When the session has published a new view, redraw the rows that differ from what is showing.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         step = ( |
             old.
             st.
            |
            st: session publicState.
            (st _Eq: shown) ifTrue: [^ self].
            old: shown.
            shown: st.
            updateSliderFor: st.
            titleTarget ifNotNil: [
              st title isEmpty not && [st title != titleTarget label] ifTrue: [titleTarget label: st title]].
            (0 = dragMode) && [hasSelection && [selectedText != selSnapshot]] ifTrue: [
              selEnd: nil.
              ^ changed].
            damageFrom: old To: st).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> 'parent' -> () From: ( | {
         'Category: metrics\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         textFontSpec = ( |
            |
            fontSpec copyName: terminalEmulator preferences fontName
                         Size: terminalEmulator preferences fontSize
                        Style: '').
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> 'parent' -> () From: ( | {
         'Category: scrolling\x7fComment: Set the scroll bar from a published view.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         updateSliderFor: st = ( |
             len.
             v.
            |
            slider ifNil: [^ self].
            v: (0 = st historySize ifTrue: [0.0] False: [st viewOffset asFloat / st historySize]).
            len: st rows size asFloat / (st rows size + st historySize).
            (v = slider myValue) && [len = slider sliderProportionalLength] ifTrue: [^ self].
            slider myValue: v.
            slider sliderProportionalLength: len.
            slider changed.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> 'parent' -> () From: ( | {
         'Category: scrolling\x7fComment: The mouse wheel scrolls through history.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         wheelMovedInY: evt = ( |
             d.
            |
            d: evt wheelDelta.
            0 = d ifTrue: [^ self].
            scrollBy: (d > 0 ifTrue: [(d ceil asInteger) max: 1] False: [(d floor asInteger) min: -1]).
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> () From: ( | {
         'Category: filing out\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         prototype = ( |
            | terminalEmulator screenMorph).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> () From: ( | {
         'Category: mouse state\x7fComment: During a resize drag, where the mouse was pressed relative to my bottom right corner.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         resizeGrabOffset <- (0)@(0).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> () From: ( | {
         'Category: mouse state\x7fComment: Column @ row number of the cell where the selection was started, or nil. Row numbers are those of the session, so a selection stays on its text as it scrolls.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         selAnchor.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> () From: ( | {
         'Category: mouse state\x7fComment: Column @ row number of the cell the selection was dragged to, or nil when nothing is selected.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         selEnd.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> () From: ( | {
         'Category: mouse state\x7fComment: The selected text as it was when the selection was made. The selection is dropped if the text under it changes.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         selSnapshot <- ''.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> () From: ( | {
         'Category: terminal state\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         session.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> () From: ( | {
         'Category: terminal state\x7fComment: The published state of the session that is currently drawn.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         shown.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> () From: ( | {
         'Category: terminal state\x7fComment: The sliderMorph that is my scroll bar, or nil.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         slider.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'screenMorph' -> () From: ( | {
         'Category: terminal state\x7fComment: A labelMorph to show the title the program sets, or nil.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         titleTarget.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> () From: ( | {
         'Category: prototypes\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         session = bootstrap setObjectAnnotationOf: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> () From: ( |
             {} = 'ModuleInfo: Creator: globals terminalEmulator session.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> () From: ( | {
         'Category: prototypes\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         shellConnection = bootstrap setObjectAnnotationOf: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'shellConnection' -> () From: ( |
             {} = 'ModuleInfo: Creator: globals terminalEmulator shellConnection.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> () From: ( | {
         'Category: modes\x7fComment: The rows of the main screen while the alternate screen is showing.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         altSaved.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> () From: ( | {
         'Category: modes\x7fComment: The main screen attribute rows while the alternate screen is showing.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         altSavedAttrs.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> () From: ( | {
         'Category: modes\x7fComment: The main screen cursor while the alternate screen is showing.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         altSavedCursor.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> () From: ( | {
         'Category: modes\x7fComment: True while the alternate screen (used by full-screen programs) is showing.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         altScreen <- bootstrap stub -> 'globals' -> 'false' -> ().
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> () From: ( | {
         'Category: modes\x7fComment: DECCKM - arrow keys send ESC O x rather than ESC [ x\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         appCursorKeys <- bootstrap stub -> 'globals' -> 'false' -> ().
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> () From: ( | {
         'Category: attributes\x7fComment: fg, bg and flags packed into one number, as stored for each cell.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         attr <- 0.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> () From: ( | {
         'Category: modes\x7fComment: DECAWM - printing past the last column wraps to the next row\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         autoWrap <- bootstrap stub -> 'globals' -> 'true' -> ().
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> () From: ( | {
         'Category: attributes\x7fComment: Background colour of printed and erased cells: 0 for the default, otherwise a 256-colour palette index plus one.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         bg <- 0.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> () From: ( | {
         'Category: parser state\x7fComment: Which character set an ESC ( or ESC ) sequence is choosing.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         charsetTarget <- 0.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> () From: ( | {
         'Category: internal state\x7fModuleInfo: Module: terminalEmulator InitialContents: InitializeToExpression: (terminalEmulator shellConnection)'
        
         connection <- bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'shellConnection' -> ().
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> () From: ( | {
         'Category: parser state\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         csiCurrent.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> () From: ( | {
         'Category: parser state\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         csiInter <- ''.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> () From: ( | {
         'Category: parser state\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         csiParams <- sequence copyRemoveAll.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> () From: ( | {
         'Category: parser state\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         csiPrefix <- ''.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> () From: ( | {
         'Category: modes\x7fComment: DECTCEM - false while the program has hidden the cursor\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         cursorVisible <- bootstrap stub -> 'globals' -> 'true' -> ().
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> () From: ( | {
         'Category: internal state\x7fComment: Cursor column, 0 based.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         cx <- 0.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> () From: ( | {
         'Category: internal state\x7fComment: Cursor row within the screen, 0 based. The screen is the last rawContentsView rows of the buffer\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         cy <- 0.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> () From: ( | {
         'Category: internal state\x7fComment: True when the screen has changed since it was last published.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         dirty <- bootstrap stub -> 'globals' -> 'true' -> ().
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> () From: ( | {
         'Category: internal state\x7fComment: True once the shell has exited.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         ended <- bootstrap stub -> 'globals' -> 'false' -> ().
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> () From: ( | {
         'Category: attributes\x7fComment: Foreground colour of printed text: 0 for the default, otherwise a 256-colour palette index plus one.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         fg <- 0.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> () From: ( | {
         'Category: attributes\x7fComment: Style bits: 1 bold, 2 underline, 4 reverse video.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         flags <- 0.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> () From: ( | {
         'Category: modes\x7fComment: True when G0 is the DEC line drawing set.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         g0Graphics <- bootstrap stub -> 'globals' -> 'false' -> ().
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> () From: ( | {
         'Category: modes\x7fComment: True when G1 is the DEC line drawing set.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         g1Graphics <- bootstrap stub -> 'globals' -> 'false' -> ().
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> () From: ( | {
         'Category: modes\x7fComment: IRM - printed characters push the rest of the row right\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         insertMode <- bootstrap stub -> 'globals' -> 'false' -> ().
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> () From: ( | {
         'Category: internal state\x7fComment: The last character printed, for REP.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         lastPrinted <- ' '.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> () From: ( | {
         'Category: modes\x7fComment: DECOM - cursor rows are counted from the top of the scrolling region\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         originMode <- bootstrap stub -> 'globals' -> 'false' -> ().
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> () From: ( | {
         'Category: parser state\x7fComment: The text of the OSC string being read.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         oscText <- ''.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> () From: ( | {
         'ModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         parent* = bootstrap setObjectAnnotationOf: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( |
             {} = 'ModuleInfo: Creator: globals terminalEmulator session parent.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: attributes\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         applySGR: p = ( |
            |
            0 = p ifTrue: [fg: 0. bg: 0. flags: 0. ^ self].
            1 = p ifTrue: [flags: flags || 1. ^ self].
            4 = p ifTrue: [flags: flags || 2. ^ self].
            7 = p ifTrue: [flags: flags || 4. ^ self].
            (22 = p) || [21 = p] ifTrue: [flags: flags && 6. ^ self].
            24 = p ifTrue: [flags: flags && 5. ^ self].
            27 = p ifTrue: [flags: flags && 3. ^ self].
            (p >= 30) && [p <= 37] ifTrue: [fg: p - 29. ^ self].
            39 = p ifTrue: [fg: 0. ^ self].
            (p >= 40) && [p <= 47] ifTrue: [bg: p - 39. ^ self].
            49 = p ifTrue: [bg: 0. ^ self].
            (p >= 90) && [p <= 97] ifTrue: [fg: p - 81. ^ self].
            (p >= 100) && [p <= 107] ifTrue: [bg: p - 91. ^ self].
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: characters\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         asciiFor: cp = ( |
            |
            cp < 16rA0 ifTrue: [^ '?'].
            cp <= 16rFF ifTrue: [^ latinTable at: cp - 16rA0].
            (cp >= 16r2500) && [cp <= 16r257F] ifTrue: [^ boxTable at: cp - 16r2500].
            (cp >= 16r2580) && [cp <= 16r259F] ifTrue: [^ '#'].
            (cp >= 16r2010) && [cp <= 16r2015] ifTrue: [^ '-'].
            (cp >= 16r2018) && [cp <= 16r201B] ifTrue: [^ '\''].
            (cp >= 16r201C) && [cp <= 16r201F] ifTrue: [^ '"'].
            (16r2022 = cp) || [(16r2219 = cp) || [(16r25CF = cp) || [(16r25A0 = cp) || [16r25AA = cp]]]] ifTrue: [^ '*'].
            16r2026 = cp ifTrue: [^ '.'].
            16r2212 = cp ifTrue: [^ '-'].
            16r2190 = cp ifTrue: [^ '<'].
            16r2191 = cp ifTrue: [^ '^'].
            16r2192 = cp ifTrue: [^ '>'].
            16r2193 = cp ifTrue: [^ 'v'].
            '?').
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: attributes\x7fComment: Recompute the packed attribute after fg, bg or flags changed. Erased cells and new rows take the background alone.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         attributesChanged = ( |
            |
            attr: packFg: fg Bg: bg Flags: flags.
            rawContents fillAttr: eraseAttr.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: parsing\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         beginCsi = ( |
            |
            csiPrefix: ''.
            csiInter: ''.
            csiParams: sequence copyRemoveAll.
            csiCurrent: nil.
            parseState: 2.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: parsing\x7fComment: The first byte of a UTF-8 character.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         beginUtf8: b = ( |
            |
            (b >= 16rC2) && [b <= 16rDF] ifTrue: [utf8Need: 1. utf8Code: b && 31. ^ self].
            (b >= 16rE0) && [b <= 16rEF] ifTrue: [utf8Need: 2. utf8Code: b && 15. ^ self].
            (b >= 16rF0) && [b <= 16rF4] ifTrue: [utf8Need: 3. utf8Code: b && 7. ^ self].
            renderPrintable: '?').
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: attributes\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         bgOf: a = ( |
            | (a / 512) % 512).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: characters\x7fComment: Stand-ins for the box drawing characters 16r2500 to 16r257F\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         boxTable = '--||--||--||++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++--||-|++++++++++++++++++++++++++++++++++-|-|-|-|-|-|'.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: copying\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         copyConnectedOnShell: preferredShell = ( |
             c.
            |
            c: copy.
            c initializeSize: initialSize.
            c connection: shellConnection copy openOnShell: preferredShell.
            c publish.
            c startUpdateLoop.
            c).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: parsing\x7fComment: Act on a complete CSI sequence. Anything not recognised is dropped.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         csiDispatch: c = ( |
            |
            csiInter isEmpty ifFalse: [
              ('!' = csiInter) && [('p' = c) && [csiPrefix isEmpty]] ifTrue: [^ softReset].
              ^ self].
            csiPrefix isEmpty ifFalse: [^ csiPrivateDispatch: c].
            'm' = c ifTrue: [^ renderSGR].
            ('H' = c) || ['f' = c] ifTrue: [^ renderCursorPosition: (p1: 1) @ (p1: 0)].
            'K' = c ifTrue: [^ renderEraseInLine: (p0: 0)].
            'J' = c ifTrue: [^ renderEraseInDisplay: (p0: 0)].
            'A' = c ifTrue: [^ renderCursorUp: (p1: 0)].
            ('B' = c) || ['e' = c] ifTrue: [^ renderCursorDown: (p1: 0)].
            ('C' = c) || ['a' = c] ifTrue: [^ renderCursorForward: (p1: 0)].
            'D' = c ifTrue: [^ renderCursorBack: (p1: 0)].
            ('G' = c) || ['`' = c] ifTrue: [^ renderHorizontalPosition: (p1: 0)].
            'd' = c ifTrue: [^ renderVerticalPosition: (p1: 0)].
            'P' = c ifTrue: [^ renderDeleteCharacters: (p1: 0)].
            '@' = c ifTrue: [^ renderInsertCharacters: (p1: 0)].
            'X' = c ifTrue: [^ renderEraseCharacters: (p1: 0)].
            'L' = c ifTrue: [^ renderInsertLines: (p1: 0)].
            'M' = c ifTrue: [^ renderDeleteLines: (p1: 0)].
            'S' = c ifTrue: [^ scrollUp: (p1: 0)].
            'T' = c ifTrue: [^ scrollDown: (p1: 0)].
            'E' = c ifTrue: [renderCursorDown: (p1: 0). ^ renderCarriageReturn].
            'F' = c ifTrue: [renderCursorUp: (p1: 0). ^ renderCarriageReturn].
            'I' = c ifTrue: [^ renderTabForward: (p1: 0)].
            'Z' = c ifTrue: [^ renderTabBack: (p1: 0)].
            'b' = c ifTrue: [^ renderRepeat: (p1: 0)].
            'r' = c ifTrue: [^ setScrollRegionTop: (p1: 0) Bottom: (0 = (p0: 1) ifTrue: [rawContentsView] False: [p0: 1])].
            's' = c ifTrue: [^ saveCursor].
            'u' = c ifTrue: [^ restoreCursor].
            'h' = c ifTrue: [csiParams do: [|:p| setMode: (p ifNil: [0] IfNotNil: [p]) To: true]. ^ self].
            'l' = c ifTrue: [csiParams do: [|:p| setMode: (p ifNil: [0] IfNotNil: [p]) To: false]. ^ self].
            'n' = c ifTrue: [^ deviceStatus: (p0: 0)].
            'c' = c ifTrue: [0 = (p0: 0) ifTrue: [deviceAttributes]. ^ self].
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: parsing\x7fComment: CSI sequences with a private marker such as ? or >.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         csiPrivateDispatch: c = ( |
            |
            '>' = csiPrefix ifTrue: [
              ('c' = c) && [0 = (p0: 0)] ifTrue: [reply: '\x1b[>0;95;0c'].
              ^ self].
            '?' = csiPrefix ifFalse: [^ self].
            'h' = c ifTrue: [csiParams do: [|:p| setPrivateMode: (p ifNil: [0] IfNotNil: [p]) To: true]. ^ self].
            'l' = c ifTrue: [csiParams do: [|:p| setPrivateMode: (p ifNil: [0] IfNotNil: [p]) To: false]. ^ self].
            ('n' = c) && [6 = (p0: 0)] ifTrue: [
              ^ reply: '\x1b[?', ((cy - originRow) + 1) printString, ';', (cx + 1) printString, 'R'].
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: cursor\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         cursorHome = ( |
            |
            cursorX: 0 Y: 0).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: cursor\x7fComment: Cursor position in buffer coordinates.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         cursorPosition = ( |
            | cx @ (screenTop + cy)).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: cursor\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         cursorPosition: p = ( |
            |
            cursorX: p x Y: p y - screenTop).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: cursor\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         cursorPositionInView: pt = ( |
            |
            cursorX: pt x Y: pt y).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: cursor\x7fComment: Move the cursor to a screen position, clamped to the screen.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         cursorX: x Y: y = ( |
            |
            pendingWrap: false.
            cx: ((x min: rawContents width - 1) max: 0).
            cy: ((y min: rawContentsView - 1) max: 0).
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: replies\x7fComment: DA - say what kind of terminal this is: a VT100 with advanced video\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         deviceAttributes = ( |
            |
            reply: '\x1b[?1;2c').
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: replies\x7fComment: DSR - report status (5) or the cursor position (6)\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         deviceStatus: n = ( |
            |
            5 = n ifTrue: [^ reply: '\x1b[0n'].
            6 = n ifTrue: [^ reply: '\x1b[', ((cy - originRow) + 1) printString, ';', (cx + 1) printString, 'R'].
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: copying\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         disconnect = ( |
            | 
             connection close. 
            updateLoop
              ifNil: []
              IfNotNil: [updateLoop abortIfLive].
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: parsing\x7fComment: An OSC string is complete. OSC 0 and OSC 2 set the window title.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         endString = ( |
             t.
            |
            t: oscText.
            t ifNil: [^ self].
            oscText: nil.
            (('0;' isPrefixOf: t) || ['2;' isPrefixOf: t]) ifTrue: [
              title: (t copyFrom: 2 UpTo: t size).
              dirty: true].
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: modes\x7fComment: Show a blank alternate screen, keeping the main screen rows to put back later. Nothing on the alternate screen goes to history.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         enterAltScreen = ( |
             top.
            |
            altScreen ifTrue: [^ self].
            top: screenTop.
            altSaved: vector copySize: rawContentsView.
            altSavedAttrs: vector copySize: rawContentsView.
            0 to: rawContentsView - 1 Do: [|:y|
              altSaved at: y Put: (rawContents rowAt: top + y).
              altSavedAttrs at: y Put: (rawContents attrsAt: top + y).
              rawContents rowAt: top + y Put: rawContents blankRow Attrs: rawContents blankAttrs].
            altScreen: true.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: attributes\x7fComment: The attribute of an erased cell: the current background, nothing else.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         eraseAttr = ( |
            | bg * 512).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: rendering\x7fComment: Blank columns x0 to x1 inclusive of screen row y, in the current background colour.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         eraseRow: y From: x0 To: x1 = ( |
             a.
             e.
             row.
            |
            row: screenRow: y.
            a: screenAttrs: y.
            e: eraseAttr.
            x0 to: x1 Do: [|:x| row at: x Put: ' '. a at: x Put: e].
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: rendering\x7fComment: Blank screen rows y0 to y1 inclusive.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         eraseRows: y0 To: y1 = ( |
            |
            y0 to: y1 Do: [|:y| eraseRow: y From: 0 To: rawContents width - 1].
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: attributes\x7fComment: The 38 and 48 forms: 5\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         extendedColour: which At: i = ( |
             c.
             mode.
             next.
            |
            mode: p0: i.
            5 = mode ifTrue: [c: (p0: i + 1) min: 255. next: i + 2].
            2 = mode ifTrue: [c: paletteIndexRed: (p0: i + 1) Green: (p0: i + 2) Blue: (p0: i + 3). next: i + 4].
            c ifNil: [^ i + 1].
            38 = which ifTrue: [fg: c + 1] False: [bg: c + 1].
            next).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: attributes\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         fgOf: a = ( |
            | a % 512).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: attributes\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         flagsOf: a = ( |
            | a / 262144).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: modes\x7fComment: RIS - back to the state of a new terminal\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         fullReset = ( |
            |
            leaveAltScreen.
            resetModes.
            resetScrollRegion.
            savedCursor: nil.
            eraseRows: 0 To: rawContentsView - 1.
            cursorX: 0 Y: 0).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: characters\x7fComment: The ASCII stand-in for a character of the DEC line drawing set.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         graphicsChar: c = ( |
             b.
            |
            b: c asByte.
            b < 95 ifTrue: [^ c].
            graphicsTable at: b - 95).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: characters\x7fComment: Stand-ins for the DEC line drawing characters _ to ~\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         graphicsTable = ' *#    o+  +++++---__++++|<>*!L*'.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: update loop\x7fComment: The body of the background process. The short sleep lets the rest of the world run during a flood of output.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         handleLoop = ( |
            |
            [ended] whileFalse: [
              updateBuffer.
              process this sleep: 2].
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: rendering\x7fComment: IND - move down a row, scrolling at the bottom of the scrolling region\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         index = ( |
            |
            pendingWrap: false.
            cy = scrollBottom ifTrue: [^ scrollUp: 1].
            cy < (rawContentsView - 1) ifTrue: [cy: cy + 1].
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: preferences\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         initialSize = (80)@(25).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: copying\x7fComment: Start again with an empty screen of the given size.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         initializeSize: aSize = ( |
            |
            stateLock: lock copy.
            rawContents: buffer copy.
            rawContents size: aSize.
            rawContentsView: aSize y.
            cx: 0. cy: 0.
            parseState: 0.
            altScreen: false.
            altSaved: nil.
            altSavedAttrs: nil.
            altSavedCursor: nil.
            savedCursor: nil.
            savedAttr: 0.
            viewRow: nil.
            title: ''.
            ended: false.
            dirty: true.
            resetModes.
            resetScrollRegion.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: inserting\x7fComment: The backspace key sends DEL, the erase character of a normal tty.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         insertBackspace = ( |
            | insertKey: '\x7f').
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: inserting\x7fComment: Send the control character for a letter, so c sends ETX.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         insertControl: c = ( |
            |
            '?' = c ifTrue: [^ insertKey: '\x7f'].
            insertKey: (c asByte && 31) asCharacter asString).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: inserting\x7fComment: Send an arrow or other cursor key, in the form the program has asked for.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         insertCursorKey: letter = ( |
            |
            insertKey: (appCursorKeys ifTrue: ['\x1bO'] False: ['\x1b[']), letter).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: inserting\x7fComment: The forward delete key.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         insertDelete = ( |
            | insertKey: '\x1b[3~').
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: inserting\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         insertDownArrow = ( |
            | insertCursorKey: 'B').
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: inserting\x7fComment: ^C\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         insertETX = ( |
            | insertKey: '\x03'. self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: inserting\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         insertEnd = ( |
            | insertCursorKey: 'F').
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: inserting\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         insertEnter = ( |
            | insertKey: '\r'. self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: inserting\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         insertEscape = ( |
            | insertKey: '\x1b'. self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: inserting\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         insertHome = ( |
            | insertCursorKey: 'H').
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: inserting\x7fComment: Send to the shell. Typing brings the view back to the screen.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         insertKey: k = ( |
            |
            scrollViewToBottom.
            connection write: k IfFail: [].
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: inserting\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         insertLeftArrow = ( |
            | insertCursorKey: 'D').
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: inserting\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         insertPageDown = ( |
            | insertKey: '\x1b[6~').
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: inserting\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         insertPageUp = ( |
            | insertKey: '\x1b[5~').
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: inserting\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         insertPrintableChar: k = ( |
            | 
            insertKey: k. self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: inserting\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         insertRightArrow = ( |
            | insertCursorKey: 'C').
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: inserting\x7fComment: Send text as if typed, in one write.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         insertString: s = ( |
            |
            s isEmpty ifTrue: [^ self].
            insertKey: s).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: inserting\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         insertTab = ( |
            | 
            insertKey: '\t'. self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: inserting\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         insertUpArrow = ( |
            | insertCursorKey: 'A').
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: characters\x7fComment: True for East Asian wide characters and emoji, which fill two cells.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         isWide: cp = ( |
            |
            cp < 16r1100 ifTrue: [^ false].
            ((cp >= 16r1100) && [cp <= 16r115F]) ||
            [((cp >= 16r2E80) && [cp <= 16rA4CF]) ||
            [((cp >= 16rAC00) && [cp <= 16rD7A3]) ||
            [((cp >= 16rF900) && [cp <= 16rFAFF]) ||
            [((cp >= 16rFE30) && [cp <= 16rFE4F]) ||
            [((cp >= 16rFF00) && [cp <= 16rFF60]) ||
            [((cp >= 16rFFE0) && [cp <= 16rFFE6]) ||
            [((cp >= 16r1F300) && [cp <= 16r1FAFF]) ||
            [(cp >= 16r20000) && [cp <= 16r3FFFD]]]]]]]]]).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: characters\x7fComment: True for combining marks and other characters that fill no cell.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         isZeroWidth: cp = ( |
            |
            ((cp >= 16r300) && [cp <= 16r36F]) ||
            [((cp >= 16r200B) && [cp <= 16r200F]) ||
            [((cp >= 16rFE00) && [cp <= 16rFE0F]) ||
            [(16r2060 = cp) || [16rFEFF = cp]]]]).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: characters\x7fComment: Stand-ins for the Latin-1 characters 16rA0 to 16rFF\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         latinTable = ' !cL$Y|S"Ca<--R-o+23\'uP*,1o>????AAAAAAACEEEEIIIIDNOOOOOxOUUUUYPsaaaaaaaceeeeiiiidnooooo/ouuuuypy'.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: modes\x7fComment: Put the main screen back.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         leaveAltScreen = ( |
            |
            altScreen ifFalse: [^ self].
            altScreen: false.
            rawContents removeLast: (rawContentsView min: rawContents height).
            altSaved do: [|:row. :y| rawContents addFitted: row Attrs: (altSavedAttrs at: y)].
            altSaved: nil.
            altSavedAttrs: nil.
            rawContents height < rawContentsView ifTrue: [rawContents height: rawContentsView].
            resetScrollRegion.
            cursorX: cx Y: cy).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: preferences\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         maxHistory = 1000.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'ModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         namespace* = bootstrap stub -> 'globals' -> 'terminalEmulator' -> ().
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: cursor\x7fComment: The screen row that cursor addressing counts from.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         originRow = ( |
            | originMode ifTrue: [scrollTop] False: [0]).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: parsing\x7fComment: Parameter i of the current CSI sequence, 0 if absent.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         p0: i = ( |
             v.
            |
            i >= csiParams size ifTrue: [^ 0].
            v: csiParams at: i.
            v ifNil: [0] IfNotNil: [v]).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: parsing\x7fComment: Parameter i of the current CSI sequence, 1 if absent or zero.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         p1: i = ( |
             v.
            |
            v: p0: i.
            0 = v ifTrue: [1] False: [v]).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: attributes\x7fComment: Pack a foreground, background and style into the number kept for each cell.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         packFg: f Bg: b Flags: fl = ( |
            |
            (f + (b * 512)) + (fl * 262144)).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: attributes\x7fComment: The entry of the 256-colour palette closest to an RGB colour with components 0 to 255.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         paletteIndexRed: r Green: g Blue: b = ( |
            |
            (r = g) && [g = b] ifTrue: [
              r < 8 ifTrue: [^ 16].
              r > 248 ifTrue: [^ 231].
              ^ 232 + (((r - 8) * 24) / 247)].
            (16 + ((((r * 5) + 127) / 255) * 36)) + (((((g * 5) + 127) / 255) * 6) + (((b * 5) + 127) / 255))).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'ModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         parent* = bootstrap stub -> 'traits' -> 'clonable' -> ().
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: parsing\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         parseChar: c = ( |
             b.
            |
            b: c asByte.
            0 = parseState ifTrue: [^ parseGround: c Byte: b].
            2 = parseState ifTrue: [^ parseCsi: c Byte: b].
            1 = parseState ifTrue: [^ parseEscape: c Byte: b].
            3 = parseState ifTrue: [^ parseString: c Byte: b].
            4 = parseState ifTrue: [^ parseSkip: c Byte: b].
            parseState: 0.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: parsing\x7fComment: C0 controls act the same in every state.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         parseControl: b = ( |
            |
            10 = b ifTrue: [^ renderLineFeed].
            13 = b ifTrue: [^ renderCarriageReturn].
             8 = b ifTrue: [^ renderBackspace].
             9 = b ifTrue: [^ renderHorizontalTabulation].
            27 = b ifTrue: [parseState: 1. ^ self].
             7 = b ifTrue: [^ renderBell].
            (11 = b) || [12 = b] ifTrue: [^ renderLineFeed].
            14 = b ifTrue: [shiftOut: true. ^ self].
            15 = b ifTrue: [shiftOut: false. ^ self].
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: parsing\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         parseCsi: c Byte: b = ( |
            |
            b < 32 ifTrue: [
              (24 = b) || [26 = b] ifTrue: [parseState: 0. ^ self].
              ^ parseControl: b].
            (b >= 48) && [b <= 57] ifTrue: [
              csiCurrent: (((csiCurrent ifNil: 0) * 10) + (b - 48)) min: 99999.
              ^ self].
            (59 = b) || [58 = b] ifTrue: [
              csiParams addLast: csiCurrent.
              csiCurrent: nil.
              ^ self].
            (b >= 60) && [b <= 63] ifTrue: [csiPrefix: c. ^ self].
            (b >= 32) && [b <= 47] ifTrue: [csiInter: csiInter, c. ^ self].
            (b >= 64) && [b <= 126] ifTrue: [
              csiParams addLast: csiCurrent.
              parseState: 0.
              ^ csiDispatch: c].
            127 = b ifTrue: [^ self].
            parseState: 0.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: parsing\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         parseEscape: c Byte: b = ( |
            |
            b < 32 ifTrue: [
              (24 = b) || [26 = b] ifTrue: [parseState: 0. ^ self].
              ^ parseControl: b].
            parseState: 0.
            '[' = c ifTrue: [^ beginCsi].
            (']' = c) || [('P' = c) || [('X' = c) || [('^' = c) || ['_' = c]]]] ifTrue: [
              stringEsc: false.
              oscText: (']' = c ifTrue: [''] False: [nil]).
              parseState: 3.
              ^ self].
            (b >= 32) && [b <= 47] ifTrue: [charsetTarget: b. parseState: 4. ^ self].
            '7' = c ifTrue: [^ saveCursor].
            '8' = c ifTrue: [^ restoreCursor].
            'D' = c ifTrue: [^ index].
            'M' = c ifTrue: [^ reverseIndex].
            'E' = c ifTrue: [renderCarriageReturn. ^ index].
            'c' = c ifTrue: [^ fullReset].
            'Z' = c ifTrue: [^ deviceAttributes].
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: parsing\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         parseGround: c Byte: b = ( |
            |
            0 != utf8Need ifTrue: [^ parseUtf8: c Byte: b].
            b >= 32 ifTrue: [
              b < 127 ifTrue: [^ printChar: c].
              127 = b ifTrue: [^ self].
              ^ beginUtf8: b].
            parseControl: b).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: parsing\x7fComment: The byte after ESC ( and friends. ESC ( 0 and ESC ) 0 choose the DEC line drawing set for G0 and G1.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         parseSkip: c Byte: b = ( |
            |
            parseState: 0.
            b < 32 ifTrue: [^ parseControl: b].
            40 = charsetTarget ifTrue: [g0Graphics: '0' = c].
            41 = charsetTarget ifTrue: [g1Graphics: '0' = c].
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: parsing\x7fComment: OSC, DCS and similar strings are read up to BEL or ST. Only the OSC that sets the window title is acted on.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         parseString: c Byte: b = ( |
            |
            stringEsc ifTrue: [
              stringEsc: false.
              '\\' = c ifTrue: [parseState: 0. ^ endString].
              parseState: 1.
              ^ parseEscape: c Byte: b].
            27 = b ifTrue: [stringEsc: true. ^ self].
            7 = b ifTrue: [parseState: 0. ^ endString].
            (24 = b) || [26 = b] ifTrue: [parseState: 0. ^ self].
            oscText ifNotNil: [
              (b >= 32) && [(b < 127) && [oscText size < 200]] ifTrue: [oscText: oscText, c]].
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: parsing\x7fComment: A later byte of a UTF-8 character. Anything else ends the character early and is then handled as itself.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         parseUtf8: c Byte: b = ( |
            |
            128 = (b && 192) ifFalse: [
              utf8Need: 0.
              renderPrintable: '?'.
              ^ parseGround: c Byte: b].
            utf8Code: (utf8Code * 64) + (b && 63).
            utf8Need: utf8Need - 1.
            0 = utf8Need ifTrue: [printCodePoint: utf8Code].
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: characters\x7fComment: Print an ASCII character, drawn from the line drawing set if that is selected.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         printChar: c = ( |
            |
            (shiftOut ifTrue: [g1Graphics] False: [g0Graphics])
              ifTrue: [renderPrintable: (graphicsChar: c)]
               False: [renderPrintable: c]).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: characters\x7fComment: Print a Unicode character. The display shows only ASCII, so each character is replaced by a stand-in that fills the same number of cells.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         printCodePoint: cp = ( |
             s.
            |
            (isZeroWidth: cp) ifTrue: [^ self].
            s: asciiFor: cp.
            renderPrintable: s.
            (isWide: cp) ifTrue: [renderPrintable: s].
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: public state\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         publicStatePrototype = bootstrap setObjectAnnotationOf: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> 'publicStatePrototype' -> () From: ( |
             {} = 'ModuleInfo: Creator: globals terminalEmulator session parent publicStatePrototype.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> 'publicStatePrototype' -> () From: ( | {
         'Category: public state\x7fComment: For each row, a vector of the packed attribute of each cell.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         attrs <- vector.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> 'publicStatePrototype' -> () From: ( | {
         'ModuleInfo: Module: terminalEmulator InitialContents: InitializeToExpression: (\'\')'
        
         contents <- ''.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> 'publicStatePrototype' -> () From: ( | {
         'ModuleInfo: Module: terminalEmulator InitialContents: InitializeToExpression: (0 @ 0)'
        
         cursorPosition <- 0 @ 0.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> 'publicStatePrototype' -> () From: ( | {
         'Category: public state\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         cursorVisible <- bootstrap stub -> 'globals' -> 'true' -> ().
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> 'publicStatePrototype' -> () From: ( | {
         'Category: public state\x7fComment: How many rows of history there are above the screen.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         historySize <- 0.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> 'publicStatePrototype' -> () From: ( | {
         'ModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         parent* = bootstrap stub -> 'traits' -> 'clonable' -> ().
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> 'publicStatePrototype' -> () From: ( | {
         'Category: public state\x7fComment: The rows of the screen, as strings.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         rows <- vector.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> 'publicStatePrototype' -> () From: ( | {
         'Category: public state\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         title <- ''.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> 'publicStatePrototype' -> () From: ( | {
         'Category: public state\x7fComment: The number of the row shown first. Row numbers count from the start of the session and never change for a given row.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         topRow <- 0.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> 'publicStatePrototype' -> () From: ( | {
         'Category: public state\x7fComment: How many rows the view is scrolled back from the screen\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         viewOffset <- 0.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: update loop\x7fComment: Make a copy of the rows in view, their attributes and the cursor available to the morph.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         publish = ( |
             h.
             s.
             top.
            |
            s: publicStatePrototype copy.
            top: viewTopIndex.
            h: rawContentsView.
            s contents: (rawContents viewStringFrom: top).
            s rows: vector copySize: h.
            s attrs: vector copySize: h.
            0 to: h - 1 Do: [|:y|
              s rows at: y Put: (rawContents rowAt: top + y) copy.
              s attrs at: y Put: (rawContents attrsAt: top + y) copy].
            s topRow: rawContents trimmed + top.
            s viewOffset: screenTop - top.
            s historySize: screenTop.
            s cursorPosition: cx @ cy.
            s cursorVisible: cursorVisible.
            s title: title.
            publicState: s.
            dirty: false.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: parsing\x7fComment: Feed output from the shell through the parser. The parser keeps its state in the session, so a sequence may be split across any number of calls.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         render: str = ( |
            |
            str isEmpty ifTrue: [^ self].
            str do: [|:c| parseChar: c].
            trimBuffer.
            dirty: true.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: rendering\x7fComment: BS - Backspace. Move the cursor one position to the left, stopping at the margin.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         renderBackspace = ( |
            |
            pendingWrap: false.
            cx > 0 ifTrue: [cx: cx - 1].
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: rendering\x7fComment: BEL - Bell
Ring the bell\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         renderBell = ( |
            | self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: rendering\x7fComment: CR - Carriage Return. Move the cursor to the beginning of the row\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         renderCarriageReturn = ( |
            |
            pendingWrap: false.
            cx: 0.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: rendering\x7fComment: CUB - Cursor Back. Move the cursor n cells back, stopping at the margin.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         renderCursorBack: n = ( |
            |
            cursorX: cx - n Y: cy).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: rendering\x7fComment: CUD - Cursor Down, stopping at the bottom of the scrolling region\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         renderCursorDown: n = ( |
            |
            cursorX: cx Y: ((cy + n) min: (cy <= scrollBottom ifTrue: [scrollBottom] False: [rawContentsView - 1]))).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: rendering\x7fComment: CUF - Cursor Forward. Move the cursor n cells forward, stopping at the margin.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         renderCursorForward: n = ( |
            |
            cursorX: cx + n Y: cy).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: rendering\x7fComment: CUP - Cursor Position. Move cursor to position, default 1 @ 1 (ie top left)\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         renderCursorPosition: pt = ( |
            |
            "Adjust as we use 0 based indexing in internal buffer"
            cursorX: pt x - 1 Y: (rowFromOrigin: pt y - 1)).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: rendering\x7fComment: CUU - Cursor Up, stopping at the top of the scrolling region\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         renderCursorUp: n = ( |
            |
            cursorX: cx Y: ((cy - n) max: (cy >= scrollTop ifTrue: [scrollTop] False: [0]))).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: rendering\x7fComment: DECRST - DEC private mode reset\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         renderDECRST: n = ( |
            | setPrivateMode: n To: false).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: rendering\x7fComment: DECSET - DEC private mode set\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         renderDECSET: n = ( |
            | setPrivateMode: n To: true).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: rendering\x7fComment: DCH - Delete n characters at the cursor, closing the gap from the right\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         renderDeleteCharacters: n = ( |
             a.
             e.
             row.
             w.
            |
            row: screenRow: cy.
            a: screenAttrs: cy.
            e: eraseAttr.
            w: rawContents width.
            cx to: w - 1 Do: [|:x|
              (x + n) < w
                ifTrue: [row at: x Put: (row at: x + n). a at: x Put: (a at: x + n)]
                 False: [row at: x Put: ' '. a at: x Put: e]].
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: rendering\x7fComment: DL - delete n lines at the cursor row, pulling the rest of the region up\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         renderDeleteLines: n = ( |
             top.
            |
            (cy >= scrollTop) && [cy <= scrollBottom] ifFalse: [^ self].
            top: screenTop.
            (n min: (scrollBottom - cy) + 1) do: [
              rawContents scrollUpFrom: top + cy To: top + scrollBottom].
            renderCarriageReturn).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: rendering\x7fComment: ECH - blank n characters from the cursor without moving anything\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         renderEraseCharacters: n = ( |
            |
            eraseRow: cy From: cx To: (((cx + n) - 1) min: rawContents width - 1)).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: rendering\x7fComment: ED - Erase in Display\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         renderEraseInDisplay: n = ( |
            |
            0 = n ifTrue: [
              eraseRow: cy From: cx To: rawContents width - 1.
              ^ eraseRows: cy + 1 To: rawContentsView - 1].
            1 = n ifTrue: [
              eraseRows: 0 To: cy - 1.
              ^ eraseRow: cy From: 0 To: cx].
            2 = n ifTrue: [^ eraseRows: 0 To: rawContentsView - 1].
            "xterm: forget the history"
            3 = n ifTrue: [rawContents trimTop: screenTop. viewRow: nil].
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: rendering\x7fComment: EL - Erase in Line. The cursor does not move.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         renderEraseInLine: n = ( |
            |
            0 = n ifTrue: [^ eraseRow: cy From: cx To: rawContents width - 1].
            1 = n ifTrue: [^ eraseRow: cy From: 0 To: cx].
            2 = n ifTrue: [^ eraseRow: cy From: 0 To: rawContents width - 1].
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: rendering\x7fComment: CHA - Cursor Horizontal Absolute\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         renderHorizontalPosition: n = ( |
            |
            cursorX: n - 1 Y: cy).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: rendering\x7fComment: HT - Horizontal Tabulation. Move the cursor to the next tab stop without erasing. (Tabstops hardwired at 8 columns)\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         renderHorizontalTabulation = ( |
            |
            cx: ((((cx / 8) + 1) * 8) min: rawContents width - 1).
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: rendering\x7fComment: ICH - insert n blanks at the cursor, pushing the rest of the row right\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         renderInsertCharacters: n = ( |
             a.
             e.
             row.
             w.
            |
            row: screenRow: cy.
            a: screenAttrs: cy.
            e: eraseAttr.
            w: rawContents width.
            w - 1 downTo: cx Do: [|:x|
              (x - n) >= cx
                ifTrue: [row at: x Put: (row at: x - n). a at: x Put: (a at: x - n)]
                 False: [row at: x Put: ' '. a at: x Put: e]].
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: rendering\x7fComment: IL - insert n blank lines at the cursor row, pushing the rest of the region down\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         renderInsertLines: n = ( |
             top.
            |
            (cy >= scrollTop) && [cy <= scrollBottom] ifFalse: [^ self].
            top: screenTop.
            (n min: (scrollBottom - cy) + 1) do: [
              rawContents scrollDownFrom: top + cy To: top + scrollBottom].
            renderCarriageReturn).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: rendering\x7fComment: LF - Line Feed. Move the cursor one row down, scrolling if neeeded\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         renderLineFeed = ( |
            |
            index).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: rendering\x7fComment: NUL - Null
NUL is ignored\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         renderNull = ( |
            | 
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: rendering\x7fComment: Put a printable character at the cursor, in the current colours and style, and advance. A character in the last column leaves the wrap pending until the next one arrives.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         renderPrintable: c = ( |
            |
            pendingWrap ifTrue: [cx: 0. index].
            insertMode ifTrue: [renderInsertCharacters: 1].
            (screenRow: cy) at: cx Put: c.
            (screenAttrs: cy) at: cx Put: attr.
            lastPrinted: c.
            cx >= (rawContents width - 1)
              ifTrue: [pendingWrap: autoWrap]
               False: [cx: cx + 1].
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: rendering\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         renderPrintableString: str = ( |
            | str do: [|:char| renderPrintable: char]. self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: rendering\x7fComment: REP - repeat the last printed character n times\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         renderRepeat: n = ( |
            |
            (n min: rawContents width * rawContentsView) do: [renderPrintable: lastPrinted].
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: attributes\x7fComment: SGR - Select Graphic Rendition: set colours and styles from the parameters of the current CSI sequence.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         renderSGR = ( |
             i <- 0.
             n.
             p.
            |
            n: csiParams size.
            [i < n] whileTrue: [
              p: p0: i.
              i: i + 1.
              (38 = p) || [48 = p]
                ifTrue: [i: extendedColour: p At: i]
                 False: [applySGR: p]].
            attributesChanged).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: rendering\x7fComment: CBT - back n tab stops\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         renderTabBack: n = ( |
            |
            pendingWrap: false.
            (n min: rawContents width) do: [cx > 0 ifTrue: [cx: ((cx - 1) / 8) * 8]].
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: rendering\x7fComment: CHT - forward n tab stops\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         renderTabForward: n = ( |
            |
            (n min: rawContents width) do: [renderHorizontalTabulation].
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: rendering\x7fComment: VPA - Vertical Position Absolute\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         renderVerticalPosition: n = ( |
            |
            cursorX: cx Y: (rowFromOrigin: n - 1)).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: replies\x7fComment: Answer a query from the program.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         reply: str = ( |
            |
            connection write: str IfFail: [].
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: attributes\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         resetAttributes = ( |
            |
            fg: 0. bg: 0. flags: 0.
            attributesChanged).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: modes\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         resetModes = ( |
            |
            appCursorKeys: false.
            autoWrap: true.
            insertMode: false.
            originMode: false.
            pendingWrap: false.
            cursorVisible: true.
            g0Graphics: false.
            g1Graphics: false.
            shiftOut: false.
            utf8Need: 0.
            resetAttributes.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: scrolling\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         resetScrollRegion = ( |
            |
            scrollTop: 0.
            scrollBottom: rawContentsView - 1.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: size\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         resize: aSize = ( |
             drop.
             extra.
             history.
             newH.
             oldH.
             rest.
            |
            ((aSize x > 0) && [aSize y > 0]) ifFalse: [^ self].
            oldH: rawContentsView.
            newH: aSize y.
            rawContents width: aSize x.
            newH < oldH ifTrue: [
              "rows below the cursor go first, then rows at the top of the screen"
              extra: oldH - newH.
              drop: extra min: (oldH - 1 - cy).
              rest: extra - drop.
              rawContents removeLast: drop.
              "on the main screen the top rows become history; on the alternate screen they are thrown away"
              altScreen ifTrue: [rawContents removeRows: rest At: rawContents height - (newH + rest)].
              cy: cy - rest].
            newH > oldH ifTrue: [
              extra: newH - oldH.
              altScreen
                ifTrue: [rawContents height: rawContents height + extra]
                 False: [
                  "show history if there is any, otherwise add rows at the bottom"
                  history: (rawContents height - oldH) max: 0.
                  cy: cy + (extra min: history).
                  rawContents height: (rawContents height max: ((newH + history) - (extra min: history)))]].
            rawContentsView: newH.
            rawContents height < newH ifTrue: [rawContents height: newH].
            resetScrollRegion.
            cursorX: cx Y: cy.
            dirty: true.
            connection write: (255 asCharacter asString), aSize y printString, ' ', aSize x printString, (10 asCharacter asString)
                       IfFail: [].
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: rendering\x7fComment: DECRC - return to the remembered cursor position and attributes, or home if there are none\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         restoreCursor = ( |
            |
            savedCursor ifNil: [^ cursorX: 0 Y: 0].
            fg: fgOf: savedAttr.
            bg: bgOf: savedAttr.
            flags: flagsOf: savedAttr.
            attributesChanged.
            cursorX: savedCursor x Y: savedCursor y).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: rendering\x7fComment: RI - move up a row, scrolling at the top of the scrolling region\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         reverseIndex = ( |
            |
            pendingWrap: false.
            cy = scrollTop ifTrue: [^ scrollDown: 1].
            cy > 0 ifTrue: [cy: cy - 1].
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: cursor\x7fComment: The screen row for an addressed row, which in origin mode is counted from, and kept inside, the scrolling region.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         rowFromOrigin: y = ( |
            |
            originMode ifTrue: [(scrollTop + y) min: scrollBottom] False: [y]).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: history view\x7fComment: A copy of the text of the row with the given number, or nil if it has gone.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         rowTextAtRow: n = ( |
            |
            stateLock protect: [| i |
              i: n - rawContents trimmed.
              (i >= 0) && [i < rawContents height]
                ifTrue: [(rawContents rowAt: i) copy]
                 False: [nil]]).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: rendering\x7fComment: DECSC - remember the cursor position and attributes\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         saveCursor = ( |
            |
            savedCursor: cx @ cy.
            savedAttr: attr.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: cursor\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         screenAttrs: y = ( |
            | rawContents attrsAt: screenTop + y).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: cursor\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         screenRow: y = ( |
            | rawContents rowAt: screenTop + y).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: cursor\x7fComment: Index in the buffer of the first row of the screen.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         screenTop = ( |
            | (rawContents height - rawContentsView) max: 0).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: scrolling\x7fComment: Scroll the region down n lines, adding blank lines at its top.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         scrollDown: n = ( |
             top.
            |
            top: screenTop.
            (n min: (scrollBottom - scrollTop) + 1) do: [
              rawContents scrollDownFrom: top + scrollTop To: top + scrollBottom].
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: scrolling\x7fComment: Scroll the region up n lines, adding blank lines at its bottom.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         scrollUp: n = ( |
             top.
            |
            scrollsIntoHistory ifTrue: [n do: [rawContents addRow]. ^ self].
            top: screenTop.
            (n min: (scrollBottom - scrollTop) + 1) do: [
              rawContents scrollUpFrom: top + scrollTop To: top + scrollBottom].
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: history view\x7fComment: Move the view n rows back into history, or forward if n is negative. Scrolled back, the view stays on the same text while output carries on below it.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         scrollViewBy: n = ( |
            |
            stateLock protect: [| i |
              i: ((viewTopIndex - n) max: 0) min: screenTop.
              viewRow: (i = screenTop ifTrue: [nil] False: [rawContents trimmed + i]).
              publish].
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: history view\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         scrollViewToBottom = ( |
            |
            viewRow ifNil: [^ self].
            stateLock protect: [viewRow: nil. publish].
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: scrolling\x7fComment: True when lines scrolled off the top should be kept as history: the region is the whole of the main screen.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         scrollsIntoHistory = ( |
            |
            altScreen not && [(0 = scrollTop) && [scrollBottom = (rawContentsView - 1)]]).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: modes\x7fComment: SM and RM - the CSI n h and CSI n l modes\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         setMode: p To: on = ( |
            |
            4 = p ifTrue: [insertMode: on].
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: modes\x7fComment: DECSET and DECRST - the CSI ? n h and CSI ? n l modes\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         setPrivateMode: p To: on = ( |
            |
            1 = p ifTrue: [appCursorKeys: on. ^ self].
            6 = p ifTrue: [originMode: on. ^ cursorX: 0 Y: originRow].
            7 = p ifTrue: [autoWrap: on. on ifFalse: [pendingWrap: false]. ^ self].
            25 = p ifTrue: [cursorVisible: on. ^ self].
            (47 = p) || [1047 = p] ifTrue: [^ on ifTrue: [enterAltScreen] False: [leaveAltScreen]].
            1048 = p ifTrue: [^ on ifTrue: [saveCursor] False: [restoreCursor]].
            1049 = p ifTrue: [
              on ifTrue: [altScreen ifFalse: [altSavedCursor: cx @ cy]. ^ enterAltScreen].
              altScreen ifFalse: [^ self].
              leaveAltScreen.
              altSavedCursor ifNotNil: [cursorX: altSavedCursor x Y: altSavedCursor y].
              ^ self].
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: scrolling\x7fComment: DECSTBM - set the scrolling region to screen rows t to b (1 based) and home the cursor.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         setScrollRegionTop: t Bottom: b = ( |
            |
            (t < b) && [b <= rawContentsView] ifFalse: [^ self].
            scrollTop: t - 1.
            scrollBottom: b - 1.
            cursorX: 0 Y: originRow).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'ModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         setViewHeight: h = ( |
            | rawContentsView: h. self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: update loop\x7fComment: The shell has gone: say so on the screen and stop reading.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         shellEnded = ( |
            |
            ended: true.
            leaveAltScreen.
            cx > 0 ifTrue: [renderCarriageReturn. index].
            '[Process completed]' do: [|:c| renderPrintable: c].
            dirty: true.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: modes\x7fComment: DECSTR - reset the modes without clearing the screen\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         softReset = ( |
            |
            resetModes.
            resetScrollRegion.
            savedCursor: nil.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: update loop\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         startUpdateLoop = ( |
            | updateLoop: (
              process copySend: (message copy receiver: self Selector: 'handleLoop')
                  CauseOfBirth: 'terminalEmulator session') resume. 
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: history\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         trimBuffer = ( |
            |
            rawContents trimTop: ((rawContents height - rawContentsView - maxHistory) max: 0).
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: update loop\x7fComment: Read what the shell has sent, if anything, and act on it. The read waits for data, so it is done outside the lock.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         updateBuffer = ( |
             failed <- bootstrap stub -> 'globals' -> 'false' -> ().
             str.
            |
            ended ifTrue: [^ self].
            str: connection readIfFail: [|:e| failed: true. ''].
            stateLock protect: [
              render: str.
              failed || [str isEmpty && [connection atEOF]] ifTrue: [shellEnded].
              dirty ifTrue: [publish]].
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> () From: ( | {
         'Category: history view\x7fComment: Index in the buffer of the row at the top of the view.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         viewTopIndex = ( |
            |
            viewRow ifNil: [^ screenTop].
            ((viewRow - rawContents trimmed) max: 0) min: screenTop).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> () From: ( | {
         'Category: parser state\x7fComment: 0 ground, 1 escape, 2 CSI, 3 string (OSC, DCS...), 4 one more byte to skip\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         parseState <- 0.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> () From: ( | {
         'Category: internal state\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         pendingWrap <- bootstrap stub -> 'globals' -> 'false' -> ().
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> () From: ( | {
         'Category: public state\x7fModuleInfo: Module: terminalEmulator InitialContents: InitializeToExpression: (terminalEmulator session publicStatePrototype)'
        
         publicState <- bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> 'parent' -> 'publicStatePrototype' -> ().
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> () From: ( | {
         'Category: internal state\x7fModuleInfo: Module: terminalEmulator InitialContents: InitializeToExpression: (terminalEmulator buffer)'
        
         rawContents <- bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'buffer' -> ().
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> () From: ( | {
         'Category: internal state\x7fModuleInfo: Module: terminalEmulator InitialContents: InitializeToExpression: (0)'
        
         rawContentsView <- 0.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> () From: ( | {
         'Category: attributes\x7fComment: The attributes saved with the cursor by DECSC.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         savedAttr <- 0.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> () From: ( | {
         'Category: internal state\x7fComment: Cursor saved by DECSC, or nil.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         savedCursor.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> () From: ( | {
         'Category: internal state\x7fComment: Last row of the scrolling region, in screen coordinates.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         scrollBottom <- 24.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> () From: ( | {
         'Category: internal state\x7fComment: First row of the scrolling region, in screen coordinates.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         scrollTop <- 0.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> () From: ( | {
         'Category: modes\x7fComment: True after SO, when G1 rather than G0 is in use.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         shiftOut <- bootstrap stub -> 'globals' -> 'false' -> ().
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> () From: ( | {
         'Category: internal state\x7fComment: Held while the screen is changed or copied, because the update loop and the morph run in different processes.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         stateLock.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> () From: ( | {
         'Category: parser state\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         stringEsc <- bootstrap stub -> 'globals' -> 'false' -> ().
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> () From: ( | {
         'Category: internal state\x7fComment: The window title set by the program, or the empty string.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         title <- ''.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> () From: ( | {
         'Category: internal state\x7fModuleInfo: Module: terminalEmulator InitialContents: InitializeToExpression: (nil)'
        
         updateLoop.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> () From: ( | {
         'Category: parser state\x7fComment: The code point of the UTF-8 character being read, so far.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         utf8Code <- 0.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> () From: ( | {
         'Category: parser state\x7fComment: Bytes still to come of the UTF-8 character being read.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         utf8Need <- 0.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'session' -> () From: ( | {
         'Category: history view\x7fComment: The number of the row at the top of the view while it is scrolled back into history, or nil while it follows the screen.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         viewRow.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'shellConnection' -> () From: ( | {
         'Category: commands\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         asDaemon: s = ( |
            | 'daemon ', s).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'shellConnection' -> () From: ( | {
         'Category: shell out\x7fComment: True once the shell has exited and everything it wrote has been read.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         atEOF = ( |
            |
            rawSocket atEOF).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'shellConnection' -> () From: ( | {
         'Category: shell out\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         brokerOnShell: preferredShell = ( |
            |
            'TERMINALEMULATOR_TERM=', terminalEmulator preferences termType,
            ' python3 ', terminalEmulator preferences ptyBroker, ' ', port asString, ' 25 80 ', preferredShell).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'shellConnection' -> () From: ( | {
         'ModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         close = ( |
            | 
            rawSocket closeIfFail: false. rawPort: 0. self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'shellConnection' -> () From: ( | {
         'ModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         copy = ( |
            | 
            (clone rawPort: 0) rawSocket: os_file deadCopy).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'shellConnection' -> () From: ( | {
         'Category: support\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         escape: s = ( |
            | s copy replace: '\'' With: '\\\'').
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'shellConnection' -> () From: ( | {
         'ModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         namespace* = bootstrap stub -> 'globals' -> 'terminalEmulator' -> ().
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'shellConnection' -> () From: ( | {
         'Category: shell out\x7fComment: Start the broker and connect to it. The broker exits at once if its port is taken, in which case another port is tried.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         openOnShell: preferredShell = ( |
             tries <- 0.
            |
            [rawPort: 0.
             tries: tries + 1.
             (0 = (run: brokerOnShell: preferredShell)) || [tries >= 5]] whileFalse.
            process this sleep: 100.
            openSocketIfFail: [process this sleep: 1000. openSocketIfFail: [|:e| error: e]].
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'shellConnection' -> () From: ( | {
         'Category: support\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         openSocketIfFail: blk = ( |
             a.
             addrs.
             s.
            | 
            addrs: os hostAddressesForName: '127.0.0.1' IfFail: [|:e| ^ blk value: 'hostAddr: ', e].
            a: addrs first.
            "pad 4-byte IPv4 addr to 8: the connectSocket primitive wants >= sizeof(long) and the C reads only the first 4 bytes"
            a size < 8 ifTrue: [a: a, (byteVector copySize: 8 - a size)].
            s: os_file socketDomain: os_file socketConstants pf_inet
                       Type: os_file socketConstants sock_stream
                       Protocol: 0
                       IfFail: [|:e| ^ blk value: 'socket: ', e].
            s connectFamily: os_file socketConstants af_inet
               Port: port asString
               Address: a
               IfFail: [|:e| s closeIfFail: []. ^ blk value: 'connect: ', e].
            rawSocket: s.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'shellConnection' -> () From: ( | {
         'ModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         parent* = bootstrap stub -> 'traits' -> 'clonable' -> ().
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'shellConnection' -> () From: ( | {
         'Category: support\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         port = ( |
            | 
            rawPort = 0 ifTrue: [rawPort: randomPort]. rawPort).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'shellConnection' -> () From: ( | {
         'Category: support\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         randomPort = ( |
            | 
            random integerBetween: 10000 And: 40000).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'shellConnection' -> () From: ( | {
         'Category: internal state\x7fModuleInfo: Module: terminalEmulator InitialContents: InitializeToExpression: (0)'
        
         rawPort <- 0.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'shellConnection' -> () From: ( | {
         'Category: internal state\x7fModuleInfo: Module: terminalEmulator InitialContents: InitializeToExpression: (os_file deadCopy)'
        
         rawSocket <- os_file deadCopy.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'shellConnection' -> () From: ( | {
         'Category: shell out\x7fComment: Read what is waiting, or wait for something to arrive. Returns the empty string at end of file.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         readIfFail: blk = ( |
            |
            rawSocket readMin: 0 Max: 8192 IfFail: blk).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'shellConnection' -> () From: ( | {
         'Category: shell out\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         run: s = ( |
            | 
            os command: s).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'shellConnection' -> () From: ( | {
         'Category: shell out\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         runBackground: s = ( |
            | os command: s,  ' &'. self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'shellConnection' -> () From: ( | {
         'ModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         write: s IfFail: blk = ( |
            | 
            rawSocket write: s IfFail: blk).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> () From: ( | {
         'ModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         terminalMorph = bootstrap define: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'terminalMorph' -> () ToBe: bootstrap addSlotsTo: (
             bootstrap remove: 'parent' From:
             bootstrap remove: 'prototype' From:
             globals frameMorph copyRemoveAllMorphs ) From: bootstrap setObjectAnnotationOf: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'terminalMorph' -> () From: ( |
             {} = 'ModuleInfo: Creator: globals terminalEmulator terminalMorph.

CopyDowns:
globals frameMorph. copyRemoveAllMorphs 
SlotsToOmit: parent prototype.

\x7fIsComplete: '.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'terminalMorph' -> () From: ( | {
         'ModuleInfo: Module: terminalEmulator InitialContents: FollowSlot\x7fVisibility: private'
        
         parent* = bootstrap setObjectAnnotationOf: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'terminalMorph' -> 'parent' -> () From: ( |
             {} = 'ModuleInfo: Creator: globals terminalEmulator terminalMorph parent.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'terminalMorph' -> 'parent' -> () From: ( | {
         'ModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         animatedDelete = ( |
            | disconnect. resend.animatedDelete).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'terminalMorph' -> 'parent' -> () From: ( | {
         'Category: building\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         buildMenuBar = ( |
             m.
            | 
            m: rowMorph copyTransparent.
            m addMorphLast: labelMorph copy label: 'Insert: '.
            m addMorphLast: transparentSpacerMorph copyH: 4.
            m addMorphLast: insertButtonLabel: 'ESC' Key: 'Escape'.
            m addMorphLast: transparentSpacerMorph copyH: 4.
            m addMorphLast: insertButtonLabel: '^C' Key: 'ETX'.
            m).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'terminalMorph' -> 'parent' -> () From: ( | {
         'ModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         contributeToBackgroundMenu: m = ( |
            | 
            m addButton: ( (ui2Button copy scriptBlock: [event sourceHand attach: terminalEmulator terminalMorph copy]) 
                                                 label: 'New Unix Terminal' )
                ToGroup: 'top').
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'terminalMorph' -> 'parent' -> () From: ( | {
         'ModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         copy = ( |
            | 
            copyOnShell: terminalEmulator preferences preferredShellInvocation).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'terminalMorph' -> 'parent' -> () From: ( | {
         'Category: copying\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         copyOnShell: preferredShell = ( |
             cm.
             m.
             rm.
             row.
            |
            m: resend.copy.
            m borderWidth: 3.
            m color: paint named: 'outlinerGray'.
            cm: columnMorph copy color: paint named: 'transparent'.
            cm addMorphLast: terminalEmulator morphLabel copyOn: m.
            m textPane: terminalEmulator screenMorph copyOnNewSessionForShell: preferredShell.
            m textPane titleTarget: m titleMorph.
            row: rowMorph copy color: paint named: 'transparent'.
            row borderWidth: 0.
            row addMorphLast: m textPane.
            row addMorphLast: m textPane buildScrollBar.
            row beShrinkWrap.
            rm: frameMorph copy.
            rm color: paint named: 'outlinerGray'.
            rm frameStyle: rm insetBezelStyle.
            rm borderWidth: 3.
            rm addMorphLast: m buildMenuBar.
            rm addMorphLast: row.
            cm addMorphLast: rm.
            cm borderWidth: 0.
            cm beShrinkWrap.
            m addMorph: cm.
            m beShrinkWrap.
            m).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'terminalMorph' -> 'parent' -> () From: ( | {
         'ModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         disconnect = ( |
            | textPane disconnect. self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'terminalMorph' -> 'parent' -> () From: ( | {
         'Category: building\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         insertButtonLabel: l Key: k = ( |
             b.
            |
            b: ui2Button copy label: l.
            b target: self.
            b script: 'target textPane session insert', k.
            b).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'terminalMorph' -> 'parent' -> () From: ( | {
         'ModuleInfo: Module: terminalEmulator InitialContents: FollowSlot\x7fVisibility: public'
        
         justDroppedInto: w Event: evt = ( |
            | 
            isInWorld ifTrue: [ textPane connect ]).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'terminalMorph' -> 'parent' -> () From: ( | {
         'Category: launching\x7fComment: Build a terminal on the default shell (preferences preferredShellInvocation) and add it to the desktop. Returns the new morph.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         launch = ( |
            | launchOnShell: terminalEmulator preferences preferredShellInvocation).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'terminalMorph' -> 'parent' -> () From: ( | {
         'Category: launching\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         launchOnShell: shell = ( |
             m.
            |
            desktop isOpen ifFalse: [desktop open].
            desktop stop.
            m: copyOnShell: shell.
            desktop add: m.
            m textPane connect.
            desktop go.
            m).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'terminalMorph' -> 'parent' -> () From: ( | {
         'ModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         morphTypeName = 'terminalEmulator terminalMorph'.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'terminalMorph' -> 'parent' -> () From: ( | {
         'ModuleInfo: Module: terminalEmulator InitialContents: FollowSlot\x7fVisibility: public'
        
         parent* = bootstrap stub -> 'traits' -> 'frameMorph' -> ().
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'terminalMorph' -> 'parent' -> () From: ( | {
         'Category: size\x7fComment: The Resize item of the morph menu: the terminal inside grows or shrinks by the same amount, to a whole number of cells.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         resizePoint: p = ( |
            |
            textPane resizeBy: p - (globalBounds origin + globalBounds size).
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'terminalMorph' -> () From: ( | {
         'Category: filing out\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot\x7fVisibility: public'
        
         prototype = ( |
            | terminalEmulator terminalMorph).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'terminalMorph' -> () From: ( | {
         'Category: terminalMorph State\x7fModuleInfo: Module: terminalEmulator InitialContents: InitializeToExpression: (nil)'
        
         textPane.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'terminalMorph' -> () From: ( | {
         'Category: terminalMorph State\x7fComment: The label in my title bar.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         titleMorph.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> () From: ( | {
         'ModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         tests = bootstrap setObjectAnnotationOf: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( |
             {} = 'ModuleInfo: Creator: globals terminalEmulator tests.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: fixture\x7fComment: The packed attribute of a screen cell.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         attrAt: pt Of: s = ( |
            | (s screenAttrs: pt y) at: pt x).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: fixture\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         ch: n = ( |
            | n asCharacter asString).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: assertions\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         check: actual Is: expected Named: name = ( |
            | 
            check: (actual = expected)
            Named: name, ' (got ', actual printString,
                   ' want ', expected printString, ')').
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: assertions\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         check: cond Named: name = ( |
            | 
            cond
              ifTrue: [passCount: passCount + 1]
               False: [failCount: failCount + 1.
                       failLog: failLog, '  FAIL: ', name, nl].
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: fixture\x7fComment: The first character of each screen row, as one string.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         columnOf: s = ( |
             out <- ''.
            |
            0 to: s rawContentsView - 1 Do: [|:y| out: out, ((s screenRow: y) at: 0)].
            out).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: fixture\x7fComment: A key press of a printable character with the given modifier key caps held.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         combo: c Modifiers: mods = ( |
            |
            (keyCapCombo copy nonmodifierKeyCap: (keyCaps printableCharacter copy character: c)) modifierKeyCaps: mods).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: running\x7fComment: Reentrant public entry: clone the suite and run on the fresh clone, so overlapping or concurrent runs each get their own counters. Use this instead of run for parallel runs.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         copyRun = ( |
            | copy run).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: fixture\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         csi: s = ( |
            | esc, '[', s).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: fixture\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         esc = ( |
            | 27 asCharacter asString).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: assertions\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         failCount <- 0.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: assertions\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         failLog <- ''.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: fixture\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         mockConn = bootstrap setObjectAnnotationOf: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> 'mockConn' -> () From: ( |
             {} = 'ModuleInfo: Creator: globals terminalEmulator tests mockConn.
'.
            | ) .
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> 'mockConn' -> () From: ( | {
         'Category: mocking\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         atEOF <- bootstrap stub -> 'globals' -> 'false' -> ().
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> 'mockConn' -> () From: ( | {
         'Category: mocking\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         close = ( |
            | self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> 'mockConn' -> () From: ( | {
         'ModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         parent* = bootstrap stub -> 'traits' -> 'clonable' -> ().
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> 'mockConn' -> () From: ( | {
         'Category: mocking\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         readIfFail: blk = ( |
             r.
            | r: toRead. toRead: ''. r).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> 'mockConn' -> () From: ( | {
         'ModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         recorded <- ''.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> 'mockConn' -> () From: ( | {
         'Category: mocking\x7fComment: What the next read will return.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         toRead <- ''.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> 'mockConn' -> () From: ( | {
         'ModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         write: s IfFail: blk = ( |
            | recorded: recorded, s. self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: fixture\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         newInsertSession = ( |
             s.
            | s: newSession. s connection: mockConn copy. s).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: fixture\x7fComment: A 10 column, 5 row session whose rows read 1111111111, 2222222222 and so on.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         newNumberedSession = ( |
             s.
            |
            s: terminalEmulator session copy initializeSize: 10 @ 5.
            s connection: mockConn copy.
            1 to: 5 Do: [|:i| s render: (csi: i printString, ';1H'). 10 do: [s render: i printString]].
            s render: (csi: 'H').
            s).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: fixture\x7fComment: A screen morph on a session that has no shell.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         newScreenMorph = ( |
            |
            terminalEmulator screenMorph copyOnSession: newInsertSession).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: fixture\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         newSession = ( |
            |
            terminalEmulator session copy initializeSize: 80 @ 25).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: fixture\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         nl = ( |
            | 10 asCharacter asString).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'ModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         parent* = bootstrap stub -> 'traits' -> 'clonable' -> ().
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: assertions\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         passCount <- 0.
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: assertions\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         resetCounters = ( |
            | 
            passCount: 0. failCount: 0. failLog: ''. self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: fixture\x7fComment: Screen row y of the session with trailing spaces removed.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         row: y Of: s = ( |
            | trimRight: (s screenRow: y)).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: fixture\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         rowOf: s At: y = ( |
             out.
             w.
            | 
            w: s rawContents width.
            out: ''.
            0 to: w - 1 Do: [| :x |
              out: out, (s rawContents charAt: x @ y IfOutside: [' '])].
            out).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: running\x7fComment: Run all tests on the RECEIVER, mutating its counters - NOT reentrant. For overlapping runs use copyRun, which runs this on a fresh clone.\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         run = ( |
            | 
            resetCounters.
            runAll.
            summary).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: running\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         runAll = ( |
            |
            testPrintable. testCursorForwardBack. testCursorPosition. testCarriageReturn.
            testLineFeed. testTab. testBackspace. testAutowrap. testBell.
            testEraseInLine. testEraseInDisplay.
            testCursorUpDown. testDECPrivateModeNoGarbage. testInsertEscape. testInsertEnter.
            testDeleteCharacters. testBrokerCommand. testResize. testResizeEdges. testViewString.
            testHorizontalVerticalPosition. testDeferredWrap.
            testSplitSequences. testIgnoredSequences.
            testCursorClamping. testEraseAtMargin. testResizeRows.
            testInsertDeleteLines. testInsertEraseCharacters. testScrollRegion.
            testReverseIndexAndSaveRestore.
            testAltScreen. testModes. testReplies. testKeys. testResizeResetsRegion.
            testUtf8. testLineDrawing. testUpdateLoop.
            testAttributes. testAttributesFollowText. testPublishedState.
            testScreenMorph. testSelection. testScrollback.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: assertions\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         summary = ( |
            | 
            passCount printString, ' passed, ', failCount printString, ' failed', nl,
            (failCount = 0 ifTrue: ['  all green'] False: [failLog])).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: tests\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         testAltScreen = ( |
             s.
            |
            s: newNumberedSession.
            s render: (csi: '3;4H'), (csi: '?1049h').
            check: (columnOf: s) Is: '     ' Named: 'alt screen: starts blank'.
            s render: (csi: 'H'), 'vi', (csi: '5;1H'), (ch: 10), (ch: 10), (ch: 10).
            check: s rawContents height Is: 5 Named: 'alt screen: scrolling adds no history'.
            s render: (csi: '?1049l').
            check: (columnOf: s) Is: '12345' Named: 'alt screen: main screen comes back'.
            check: s cursorPosition Is: 3 @ 2 Named: 'alt screen: cursor comes back'.
            check: s rawContents height Is: 5 Named: 'alt screen: buffer is the size it was'.
            s render: (csi: '?47h'), 'x', (csi: '?47l').
            check: (columnOf: s) Is: '12345' Named: 'alt screen: mode 47 also switches'.
            s: newNumberedSession.
            s render: (csi: '?1049h'), 'full'.
            s resize: 10 @ 3.
            s resize: 10 @ 5.
            s render: (csi: '?1049l').
            check: (columnOf: s) Is: '12345' Named: 'alt screen: main screen survives resizes'.
            check: s rawContents height Is: 5 Named: 'alt screen: resizes leave no stray history'.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: tests\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         testAttributes = ( |
             a.
             s.
            |
            s: newSession.
            s render: 'a', (csi: '1;31;44m'), 'b', (csi: '0m'), 'c'.
            check: (attrAt: 0 @ 0 Of: s) Is: 0 Named: 'SGR: text starts with default attributes'.
            a: attrAt: 1 @ 0 Of: s.
            check: (s fgOf: a) Is: 2 Named: 'SGR 31: red foreground'.
            check: (s bgOf: a) Is: 5 Named: 'SGR 44: blue background'.
            check: (s flagsOf: a) Is: 1 Named: 'SGR 1: bold'.
            check: (attrAt: 2 @ 0 Of: s) Is: 0 Named: 'SGR 0: back to default'.
            s: newSession.
            s render: (csi: '4;7m'), 'x', (csi: '24m'), 'y', (csi: '27m'), 'z', (csi: 'm'), 'w'.
            check: (s flagsOf: (attrAt: 0 @ 0 Of: s)) Is: 6 Named: 'SGR 4;7: underline and reverse'.
            check: (s flagsOf: (attrAt: 1 @ 0 Of: s)) Is: 4 Named: 'SGR 24: underline off'.
            check: (s flagsOf: (attrAt: 2 @ 0 Of: s)) Is: 0 Named: 'SGR 27: reverse off'.
            check: (attrAt: 3 @ 0 Of: s) Is: 0 Named: 'SGR with no parameters resets'.
            s: newSession.
            s render: (csi: '38;5;196m'), 'x', (csi: '48;2;0;0;255m'), 'y', (csi: '39;49;92m'), 'z'.
            check: (s fgOf: (attrAt: 0 @ 0 Of: s)) Is: 197 Named: 'SGR 38;5;n: palette foreground'.
            check: (s bgOf: (attrAt: 1 @ 0 Of: s)) Is: 22 Named: 'SGR 48;2;r;g;b: nearest palette background'.
            check: (s fgOf: (attrAt: 2 @ 0 Of: s)) Is: 11 Named: 'SGR 92: bright green foreground'.
            check: (s bgOf: (attrAt: 2 @ 0 Of: s)) Is: 0 Named: 'SGR 49: default background'.
            s: newSession.
            s render: (csi: '38;5;196'). s render: ';1mq'.
            check: (s flagsOf: (attrAt: 0 @ 0 Of: s)) Is: 1 Named: 'SGR: parameters split across reads'.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: tests\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         testAttributesFollowText = ( |
             s.
            |
            s: newSession.
            s render: (csi: '42m'), (csi: 'K'), (csi: '0m').
            check: (s bgOf: (attrAt: 79 @ 0 Of: s)) Is: 3 Named: 'erase paints the current background'.
            check: (s bgOf: (attrAt: 0 @ 1 Of: s)) Is: 0 Named: 'erase leaves other rows alone'.
            s: newSession.
            s render: 'ab', (csi: '31m'), 'c', (csi: '0m'), (csi: '1;1H'), (csi: 'P').
            check: (s fgOf: (attrAt: 1 @ 0 Of: s)) Is: 2 Named: 'DCH: colours move with the text'.
            s render: (csi: '2@').
            check: (s fgOf: (attrAt: 3 @ 0 Of: s)) Is: 2 Named: 'ICH: colours move with the text'.
            s: newNumberedSession.
            s render: (csi: '5;1H'), (csi: '31m'), 'R', (csi: '0m'), (ch: 10).
            check: (s fgOf: (attrAt: 0 @ 3 Of: s)) Is: 2 Named: 'scrolling: colours move with the rows'.
            check: (attrAt: 0 @ 4 Of: s) Is: 0 Named: 'scrolling: the new row is plain'.
            s: newNumberedSession.
            s render: (csi: '31m'), 'R', (csi: '?1049h'), (csi: '0m'), 'plain', (csi: '?1049l').
            check: (s fgOf: (attrAt: 0 @ 0 Of: s)) Is: 2 Named: 'alt screen: colours of the main screen come back'.
            s: newSession.
            s render: (csi: '31m'), esc, '7', (csi: '0m'), esc, '8', 'x'.
            check: (s fgOf: (attrAt: 0 @ 0 Of: s)) Is: 2 Named: 'DECRC: restores the colours too'.
            s: newSession.
            s render: (csi: '31m').
            s resize: 100 @ 30.
            s render: (csi: '30;100H'), 'x'.
            check: (s fgOf: (attrAt: 99 @ 29 Of: s)) Is: 2 Named: 'resize: attribute rows grow with the screen'.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: tests\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         testAutowrap = ( |
             s.
            | 
            s: newSession.
            s render: ('' padOnRight: 80).
            check: s cursorPosition Is: 79 @ 0 Named: 'autowrap: deferred wrap holds at last column'.
            s render: 'AB'.
            check: (s rawContents charAt: 0 @ 1 IfOutside: ['?']) Is: 'A' Named: 'autowrap: next char wraps to row 1'.
            check: s cursorPosition Is: 2 @ 1 Named: 'autowrap: cursor past wrapped text'.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: tests\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         testBackspace = ( |
             s.
            | 
            s: newSession.
            s render: 'ab'.
            s render: (ch: 8).
            check: s cursorPosition Is: 1 @ 0 Named: 'backspace: moves cursor left'.
            check: (trimRight: (rowOf: s At: 0)) Is: 'ab' Named: 'backspace: does not erase'.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: tests\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         testBell = ( |
             s.
            | 
            s: newSession.
            s render: 'a'.
            s render: (ch: 7).
            check: s cursorPosition Is: 1 @ 0 Named: 'bell: no cursor movement'.
            check: (trimRight: (rowOf: s At: 0)) Is: 'a' Named: 'bell: produces no output'.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: tests\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         testBrokerCommand = ( |
             cmd.
            |
            cmd: terminalEmulator shellConnection copy brokerOnShell: 'SHELL'.
            check: (cmd includesSubstring: 'ptybroker.py') Named: 'launch uses the python pty broker'.
            check: (cmd includesSubstring: '25 80 SHELL') Named: 'broker command passes initial size and shell'.
            check: (cmd includesSubstring: 'TERMINALEMULATOR_TERM=', terminalEmulator preferences termType) Named: 'broker command passes the terminal type'.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: tests\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         testCarriageReturn = ( |
             s.
            | 
            s: newSession.
            s render: 'abc'.
            s render: (ch: 13).
            check: s cursorPosition Is: 0 @ 0 Named: 'CR: cursor to col 0'.
            s render: 'X'.
            check: (trimRight: (rowOf: s At: 0)) Is: 'Xbc' Named: 'CR: overwrites from col 0'.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: tests\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         testCursorClamping = ( |
             s.
            |
            s: newSession.
            s render: (ch: 8).
            check: s cursorPosition Is: 0 @ 0 Named: 'clamp: backspace at home stays put'.
            s render: (csi: '4;3H'), (csi: '10D').
            check: s cursorPosition Is: 0 @ 3 Named: 'clamp: CUB stops at the left margin'.
            s render: (csi: '200C').
            check: s cursorPosition Is: 79 @ 3 Named: 'clamp: CUF stops at the right margin'.
            s render: (csi: '99A').
            check: s cursorPosition Is: 79 @ 0 Named: 'clamp: CUU stops at the top'.
            s render: (csi: '99B').
            check: s cursorPosition Is: 79 @ 24 Named: 'clamp: CUD stops at the bottom'.
            s render: (csi: '999;999H'), 'X'.
            check: s cursorPosition Is: 79 @ 24 Named: 'clamp: CUP beyond the screen lands in the corner'.
            check: (s rawContents charAt: 79 @ 24 IfOutside: ['?']) Is: 'X' Named: 'clamp: text still prints after a huge CUP'.
            check: s rawContents height Is: 25 Named: 'clamp: buffer does not grow'.
            s render: (csi: '4;1H'), (ch: 8), 'Z'.
            check: (row: 3 Of: s) Is: 'Z' Named: 'clamp: backspace at column 0 does not wrap upward'.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: tests\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         testCursorForwardBack = ( |
             s.
            | 
            s: newSession.
            s render: (csi: '5C').
            check: s cursorPosition Is: 5 @ 0 Named: 'CUF: ESC[5C moves right 5'.
            s render: (csi: '2D').
            check: s cursorPosition Is: 3 @ 0 Named: 'CUB: ESC[2D moves left 2'.
            s render: (csi: 'C').
            check: s cursorPosition Is: 4 @ 0 Named: 'CUF: ESC[C defaults to 1'.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: tests\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         testCursorPosition = ( |
             s.
            | 
            s: newSession.
            s render: (csi: '5;10H').
            check: s cursorPosition Is: 9 @ 4 Named: 'CUP: ESC[5;10H -> 0-based 9@4'.
            s render: (csi: 'H').
            check: s cursorPosition Is: 0 @ 0 Named: 'CUP: ESC[H homes'.
            s render: (csi: '3H').
            check: s cursorPosition Is: 0 @ 2 Named: 'CUP: ESC[3H row only, col defaults'.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: tests\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         testCursorUpDown = ( |
             s.
            | 
            s: newSession.
            s render: (csi: '10;5H').
            s render: (csi: '3A').
            check: s cursorPosition Is: 4 @ 6 Named: 'CUU: ESC[3A moves up 3'.
            s render: (csi: '2B').
            check: s cursorPosition Is: 4 @ 8 Named: 'CUD: ESC[2B moves down 2'.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: tests\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         testDECPrivateModeNoGarbage = ( |
             s.
            | 
            s: newSession.
            s render: 'X'. s render: (csi: '?25l'). s render: 'Y'.
            check: (trimRight: (rowOf: s At: 0)) Is: 'XY' Named: 'DECRST: ESC[?25l consumed (no garbage)'.
            s: newSession.
            s render: 'X'. s render: (csi: '?25h'). s render: 'Y'.
            check: (trimRight: (rowOf: s At: 0)) Is: 'XY' Named: 'DECSET: ESC[?25h consumed (no garbage)'.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: tests\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         testDeferredWrap = ( |
             s.
            | 
            s: newSession.
            s render: (csi: '25;1H').
            s render: ('' padOnRight: 80).
            check: s rawContents height Is: 25 Named: 'deferred wrap: filling the last row does not grow the buffer'.
            s render: (csi: '1;1H').
            s render: 'X'.
            check: s rawContents height Is: 25 Named: 'deferred wrap: a move after the fill keeps the buffer fixed'.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: tests\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         testDeleteCharacters = ( |
             bs.
             esc.
             s.
            | 
            esc: 27 asCharacter asString.
            bs: 8 asCharacter asString.
            s: newSession.
            s render: 'abcde'. s render: (csi: '1;2H'). s render: (csi: 'P').
            check: (trimRight: (rowOf: s At: 0)) Is: 'acde' Named: 'DCH: ESC[P deletes one char and shifts'.
            s: newSession.
            s render: 'abcde'. s render: (csi: '1;2H'). s render: (csi: '2P').
            check: (trimRight: (rowOf: s At: 0)) Is: 'ade' Named: 'DCH: ESC[2P deletes two chars'.
            s: newSession.
            s render: 'abc'. s render: bs. s render: bs, esc, '[1P', 'c', bs.
            check: (trimRight: (rowOf: s At: 0)) Is: 'ac' Named: 'DCH: backspace mid-line (no P garbage)'.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: tests\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         testEraseAtMargin = ( |
             s.
            |
            s: newSession.
            s render: (csi: '2;1H'), 'KEEP', (csi: '1;1H').
            s render: ('' padOnRight: 79), 'Q'.
            s render: (csi: 'K').
            check: (row: 1 Of: s) Is: 'KEEP' Named: 'EL at the right margin leaves the next row alone'.
            check: (s rawContents charAt: 79 @ 0 IfOutside: ['?']) Is: ' ' Named: 'EL at the right margin erases the last cell'.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: tests\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         testEraseInDisplay = ( |
             s.
            |
            s: newSession.
            s render: 'XYZ', (csi: '25;1H'), 'BOTTOM', (csi: '5;5H').
            s render: (csi: '2J').
            check: (row: 0 Of: s) Is: '' Named: 'ED2: first row cleared'.
            check: (row: 24 Of: s) Is: '' Named: 'ED2: last row cleared'.
            check: s cursorPosition Is: 4 @ 4 Named: 'ED2: cursor does not move'.
            s: newSession.
            s render: 'abcdef', (csi: '2;1H'), 'second', (csi: '3;1H'), 'third', (csi: '2;4H').
            s render: (csi: 'J').
            check: (row: 0 Of: s) Is: 'abcdef' Named: 'ED0: rows above kept'.
            check: (row: 1 Of: s) Is: 'sec' Named: 'ED0: cursor row cleared from cursor'.
            check: (row: 2 Of: s) Is: '' Named: 'ED0: rows below cleared'.
            check: s rawContents height Is: 25 Named: 'ED0: buffer does not grow'.
            s: newSession.
            s render: 'abcdef', (csi: '2;1H'), 'second', (csi: '3;1H'), 'third', (csi: '2;4H').
            s render: (csi: '1J').
            check: (row: 0 Of: s) Is: '' Named: 'ED1: rows above cleared'.
            check: (row: 1 Of: s) Is: '    nd' Named: 'ED1: cursor row cleared through cursor'.
            check: (row: 2 Of: s) Is: 'third' Named: 'ED1: rows below kept'.
            s: newSession.
            30 do: [s render: 'line', (ch: 13), (ch: 10)].
            s render: (csi: '3J').
            check: s rawContents height Is: 25 Named: 'ED3: history dropped'.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: tests\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         testEraseInLine = ( |
             s.
            | 
            s: newSession.
            s render: 'ABCDEFGH'. s render: (csi: '1;5H'). s render: (csi: '1K').
            check: (trimRight: (rowOf: s At: 0)) Is: '     FGH'
              Named: 'EL1: erase start-of-line through cursor (inclusive)'.
            s: newSession.
            s render: 'ABCDEFGH'. s render: (csi: '1;5H'). s render: (csi: '0K').
            check: (trimRight: (rowOf: s At: 0)) Is: 'ABCD'
              Named: 'EL0: erase cursor to end of line'.
            s: newSession.
            s render: 'ABCDEFGH'. s render: (csi: '1;5H'). s render: (csi: '2K').
            check: (trimRight: (rowOf: s At: 0)) Is: ''
              Named: 'EL2: erase whole line'.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: tests\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         testHorizontalVerticalPosition = ( |
             s.
            | 
            s: newSession.
            s render: (csi: '5;5H').
            s render: (csi: '10G').
            check: s cursorPosition Is: 9 @ 4 Named: 'CHA: ESC[10G sets the column'.
            s render: (csi: '8d').
            check: s cursorPosition Is: 9 @ 7 Named: 'VPA: ESC[8d sets the row'.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: tests\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         testIgnoredSequences = ( |
             s.
            |
            s: newSession.
            s render: esc, ']0;my title', (ch: 7), 'a'.
            s render: esc, ']2;other', esc, '\\', 'b'.
            s render: esc, '(B', esc, ')0', esc, '=', esc, '>', 'c'.
            s render: (csi: '?1;2;2004h'), (csi: '>4;2m'), (csi: '1;32;48;5;196m'), 'd'.
            s render: (csi: '2 q'), (csi: '!p'), (csi: '99y'), 'e'.
            s render: esc, 'P1$r0m', esc, '\\', 'f'.
            s render: (ch: 127), (ch: 0), 'g'.
            check: (trimRight: (rowOf: s At: 0)) Is: 'abcdefg' Named: 'ignored: unsupported sequences leave no garbage'.
            s: newSession.
            s render: esc, '[12', (ch: 24), 'x'.
            check: (trimRight: (rowOf: s At: 0)) Is: 'x' Named: 'ignored: CAN aborts a sequence'.
            s: newSession.
            s render: esc, '[1', (ch: 13), 'C'.
            check: s cursorPosition Is: 1 @ 0 Named: 'controls inside a CSI sequence still act'.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: tests\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         testInsertDeleteLines = ( |
             s.
            |
            s: newNumberedSession.
            s render: (csi: '2;4H'), (csi: 'L').
            check: (columnOf: s) Is: '1 234' Named: 'IL: blank line at the cursor, rest pushed down'.
            check: s cursorPosition Is: 0 @ 1 Named: 'IL: cursor to column 0'.
            s: newNumberedSession.
            s render: (csi: '2;1H'), (csi: '2M').
            check: (columnOf: s) Is: '145  ' Named: 'DL: two lines removed, blanks at the bottom'.
            s: newNumberedSession.
            s render: (csi: '4;1H'), (csi: '9L').
            check: (columnOf: s) Is: '123  ' Named: 'IL: count larger than the screen'.
            check: s rawContents height Is: 5 Named: 'IL: buffer does not grow'.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: tests\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         testInsertEnter = ( |
             s.
            | 
            s: newInsertSession.
            s insertEnter.
            check: s connection recorded size Is: 1 Named: 'insertEnter: one byte'.
            check: (s connection recorded at: 0) asByte Is: 13 Named: 'insertEnter: byte is CR'.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: tests\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         testInsertEraseCharacters = ( |
             s.
            |
            s: newSession.
            s render: 'abcdef', (csi: '1;3H'), (csi: '2@').
            check: (row: 0 Of: s) Is: 'ab  cdef' Named: 'ICH: opens a gap at the cursor'.
            check: s cursorPosition Is: 2 @ 0 Named: 'ICH: cursor does not move'.
            s render: (csi: '1;2H'), (csi: '3X').
            check: (row: 0 Of: s) Is: 'a   cdef' Named: 'ECH: blanks without shifting'.
            s: newSession.
            s render: (csi: '1;78H'), 'xyz', (csi: '1;78H'), (csi: '5@').
            check: (row: 0 Of: s) Is: '' Named: 'ICH: text pushed past the margin is lost'.
            s: newSession.
            s render: 'q', (csi: '4b').
            check: (row: 0 Of: s) Is: 'qqqqq' Named: 'REP: repeats the last character'.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: tests\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         testInsertEscape = ( |
             s.
            | 
            s: newInsertSession.
            s insertEscape.
            check: s connection recorded size Is: 1 Named: 'insertEscape: one byte'.
            check: (s connection recorded at: 0) asByte Is: 27 Named: 'insertEscape: byte is ESC'.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: tests\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         testKeys = ( |
             s.
            |
            s: newInsertSession.
            s insertUpArrow.
            check: s connection recorded Is: esc, '[A' Named: 'keys: arrows send CSI by default'.
            s: newInsertSession.
            s render: (csi: '?1h').
            s insertUpArrow. s insertLeftArrow.
            check: s connection recorded Is: esc, 'OA', esc, 'OD' Named: 'keys: arrows send SS3 in application mode'.
            s: newInsertSession.
            s insertControl: 'c'. s insertControl: 'D'. s insertControl: '['.
            check: s connection recorded Is: (ch: 3), (ch: 4), (ch: 27) Named: 'keys: control characters'.
            s: newInsertSession.
            s insertBackspace. s insertDelete. s insertPageDown.
            check: s connection recorded Is: (ch: 127), esc, '[3~', esc, '[6~' Named: 'keys: backspace, delete, page down'.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: tests\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         testLineDrawing = ( |
             s.
            |
            s: newSession.
            s render: esc, '(0', 'lqk', esc, '(B', 'lqk'.
            check: (row: 0 Of: s) Is: '+-+lqk' Named: 'line drawing: ESC ( 0 selects, ESC ( B deselects'.
            s: newSession.
            s render: esc, ')0', 'x', (ch: 14), 'x', (ch: 15), 'x'.
            check: (row: 0 Of: s) Is: 'x|x' Named: 'line drawing: SO and SI switch to and from G1'.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: tests\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         testLineFeed = ( |
             s.
            | 
            s: newSession.
            s render: 'a'.
            s render: (ch: 10).
            check: s cursorPosition Is: 1 @ 1 Named: 'LF: down a row, keep column'.
            s render: 'b'.
            check: (s rawContents charAt: 1 @ 1 IfOutside: ['?']) Is: 'b' Named: 'LF: writes on next row'.
            check: (trimRight: (rowOf: s At: 0)) Is: 'a' Named: 'LF: prior row intact'.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: tests\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         testModes = ( |
             s.
            |
            s: newSession.
            s render: 'abc', (csi: '1;1H'), (csi: '4h'), 'XY', (csi: '4l'), 'Z'.
            check: (row: 0 Of: s) Is: 'XYZbc' Named: 'IRM: insert mode pushes text right, then replace mode overwrites'.
            s: newSession.
            s render: (csi: '?7l'), (mutableString copySize: 85 FillingWith: 'w'), 'E'.
            check: s cursorPosition Is: 79 @ 0 Named: 'DECAWM off: cursor stays in the last column'.
            check: (s rawContents charAt: 79 @ 0 IfOutside: ['?']) Is: 'E' Named: 'DECAWM off: last column is overwritten'.
            check: (row: 1 Of: s) Is: '' Named: 'DECAWM off: nothing wraps'.
            s: newNumberedSession.
            s render: (csi: '2;4r'), (csi: '?6h'), (csi: '1;1H').
            check: s cursorPosition Is: 0 @ 1 Named: 'DECOM: home is the top of the region'.
            s render: (csi: '9;1H').
            check: s cursorPosition Is: 0 @ 3 Named: 'DECOM: addressing stays inside the region'.
            s render: esc, 'c'.
            check: (columnOf: s) Is: '     ' Named: 'RIS: clears the screen'.
            check: s scrollBottom Is: 4 Named: 'RIS: resets the scrolling region'.
            check: s originMode Is: false Named: 'RIS: resets the modes'.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: tests\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         testPrintable = ( |
             s.
            | 
            s: newSession.
            s render: 'Hello'.
            check: (trimRight: (rowOf: s At: 0)) Is: 'Hello' Named: 'printable: text lands in row 0'.
            check: s cursorPosition Is: 5 @ 0 Named: 'printable: cursor advances'.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: tests\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         testPublishedState = ( |
             p.
             s.
            |
            s: newInsertSession.
            s render: 'ab', (csi: '31m'), 'c', (csi: '?25l'), esc, ']0;my title', (ch: 7).
            s publish.
            p: s publicState.
            check: p rows size Is: 25 Named: 'publish: one string per screen row'.
            check: ((p rows at: 0) copyFrom: 0 UpTo: 3) Is: 'abc' Named: 'publish: row text'.
            check: (s fgOf: ((p attrs at: 0) at: 2)) Is: 2 Named: 'publish: cell attributes'.
            check: p cursorVisible Is: false Named: 'publish: hidden cursor'.
            check: p title Is: 'my title' Named: 'publish: window title from OSC 0'.
            s render: 'Z'.
            check: ((p rows at: 0) at: 3) Is: ' ' Named: 'publish: the published rows are copies'.
            s render: esc, ']2;second', esc, '\\'.
            check: s title Is: 'second' Named: 'OSC 2 ended by ST sets the title'.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: tests\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         testReplies = ( |
             s.
            |
            s: newInsertSession.
            s render: (csi: '5;10H'), (csi: '6n').
            check: s connection recorded Is: esc, '[5;10R' Named: 'DSR 6: reports the cursor position'.
            s: newInsertSession.
            s render: (csi: '5n').
            check: s connection recorded Is: esc, '[0n' Named: 'DSR 5: reports OK'.
            s: newInsertSession.
            s render: (csi: 'c').
            check: s connection recorded Is: esc, '[?1;2c' Named: 'DA: identifies the terminal'.
            check: (row: 0 Of: s) Is: '' Named: 'queries print nothing'.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: tests\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         testResize = ( |
             s.
            | 
            s: newInsertSession.
            s rawContents: terminalEmulator buffer copy.
            s rawContents size: 80 @ 25.
            s resize: 100 @ 30.
            check: s rawContents width Is: 100 Named: 'resize: sets buffer width'.
            check: ((s connection recorded at: 0) asByte) Is: 255 Named: 'resize: sends 0xFF marker'.
            check: (s connection recorded includesSubstring: '30 100') Named: 'resize: sends rows then cols'.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: tests\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         testResizeEdges = ( |
             s.
            | 
            s: newSession.
            s connection: mockConn copy.
            "shrinking the width clamps the cursor inside the new bounds"
            s cursorPosition: 70 @ 5.
            s resize: 40 @ 25.
            check: s cursorPosition Is: 39 @ 5 Named: 'resize shrink clamps cursor into new width'.
            "writing at the clamped right edge defers the wrap, no out-of-bounds crash"
            s render: (ch: 65).
            check: s cursorPosition Is: 39 @ 5 Named: 'write at shrunk edge defers wrap without error'.
            "growing the view taller than the buffer grows the buffer and homes cleanly"
            s resize: 40 @ 60.
            check: s rawContents height Is: 60 Named: 'resize grows buffer to view height'.
            s renderCursorPosition: 1 @ 1.
            check: s cursorPosition Is: 0 @ 0 Named: 'home after view-grow stays on screen, not above top'.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: tests\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         testResizeResetsRegion = ( |
             s.
            |
            s: newNumberedSession.
            s render: (csi: '2;3r').
            s resize: 10 @ 8.
            check: s scrollTop Is: 0 Named: 'resize: region top reset'.
            check: s scrollBottom Is: 7 Named: 'resize: region bottom follows the new height'.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: tests\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         testResizeRows = ( |
             s.
            |
            s: newInsertSession.
            s render: (csi: '8;1H'), 'PROMPT'.
            s resize: 80 @ 10.
            check: s cy Is: 7 Named: 'row shrink: cursor row stays on screen'.
            check: (row: 7 Of: s) Is: 'PROMPT' Named: 'row shrink: cursor row keeps its text'.
            check: s rawContents height Is: 10 Named: 'row shrink: empty rows below the cursor are dropped'.
            s: newInsertSession.
            s render: (csi: '20;1H'), 'PROMPT'.
            s resize: 80 @ 10.
            check: s cy Is: 9 Named: 'row shrink: a low cursor ends on the last row'.
            check: (row: 9 Of: s) Is: 'PROMPT' Named: 'row shrink: text follows the cursor'.
            s resize: 80 @ 25.
            check: s cy Is: 19 Named: 'row grow: history comes back into view'.
            check: (row: 19 Of: s) Is: 'PROMPT' Named: 'row grow: text follows the cursor'.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: tests\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         testReverseIndexAndSaveRestore = ( |
             s.
            |
            s: newNumberedSession.
            s render: esc, 'M'.
            check: (columnOf: s) Is: ' 1234' Named: 'RI: at the top of the screen scrolls down'.
            s render: (csi: '3;4H'), esc, '7', (csi: 'H'), esc, '8'.
            check: s cursorPosition Is: 3 @ 2 Named: 'DECSC/DECRC: cursor restored'.
            s render: (csi: '2;2H'), (csi: 's'), (csi: '5;5H'), (csi: 'u').
            check: s cursorPosition Is: 1 @ 1 Named: 'CSI s/u: cursor restored'.
            s render: (csi: '3;5H'), esc, 'E'.
            check: s cursorPosition Is: 0 @ 3 Named: 'NEL: next line, first column'.
            s render: (csi: '3;5H'), (csi: '2F').
            check: s cursorPosition Is: 0 @ 0 Named: 'CPL: previous lines, first column'.
            s render: (csi: '1;10H'), (csi: 'Z').
            check: s cursorPosition Is: 8 @ 0 Named: 'CBT: back to the previous tab stop'.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: tests\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         testScreenMorph = ( |
             m.
             mods.
             none.
            |
            m: newScreenMorph.
            check: m gridSize Is: 80 @ 25 Named: 'morph: grid is the session size'.
            check: m bounds size Is: m naturalSize Named: 'morph: sized to show the grid exactly'.
            check: (m gridFor: m naturalSize) Is: 80 @ 25 Named: 'morph: pixel size maps back to the grid'.
            m gridSize: 100 @ 30.
            check: m session rawContents width Is: 100 Named: 'morph: resizing resizes the session'.
            check: (m session connection recorded includesSubstring: '30 100') Named: 'morph: resizing tells the shell'.
            check: m bounds size Is: m naturalSize Named: 'morph: resizing changes my size to match'.
            check: m shown rows size Is: 30 Named: 'morph: the resized screen is shown at once'.
            m: newScreenMorph.
            m session render: 'hi'.
            m session publish.
            m step.
            check: ((m shown rows at: 0) copyFrom: 0 UpTo: 2) Is: 'hi' Named: 'morph: step picks up what the session published'.
            m: newScreenMorph.
            none: set copyRemoveAll.
            mods: set copyRemoveAll.
            mods add: keyCaps oddballs control.
            m keyHandler handle: (combo: 'x' Modifiers: none) IfCannot: [].
            m keyHandler handle: (combo: 'c' Modifiers: mods) IfCannot: [].
            m keyHandler handle: ((keyCapCombo copy nonmodifierKeyCap: keyCaps arrows up) modifierKeyCaps: none) IfCannot: [].
            m keyHandler handle: ((keyCapCombo copy nonmodifierKeyCap: keyCaps oddballs enter) modifierKeyCaps: none) IfCannot: [].
            check: m session connection recorded Is: 'x', (ch: 3), esc, '[A', (ch: 13) Named: 'morph: keys reach the shell as terminal bytes'.
            check: m palette size Is: 256 Named: 'morph: 256 colour palette'.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: tests\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         testScrollRegion = ( |
             lf.
             s.
            |
            lf: ch: 10.
            s: newNumberedSession.
            s render: (csi: '2;4r').
            check: s cursorPosition Is: 0 @ 0 Named: 'DECSTBM: homes the cursor'.
            s render: (csi: '4;1H'), lf.
            check: (columnOf: s) Is: '134 5' Named: 'region: line feed at the bottom margin scrolls only the region'.
            check: s rawContents height Is: 5 Named: 'region: nothing goes to history'.
            s render: (csi: '2;1H'), esc, 'M'.
            check: (columnOf: s) Is: '1 345' Named: 'region: reverse index at the top margin scrolls down'.
            s render: (csi: 'S').
            check: (columnOf: s) Is: '134 5' Named: 'SU: scrolls the region up'.
            s render: (csi: '2T').
            check: (columnOf: s) Is: '1  35' Named: 'SD: scrolls the region down'.
            s render: (csi: '5;1H'), lf.
            check: (columnOf: s) Is: '1  35' Named: 'region: line feed below the region does not scroll'.
            s render: (csi: 'r'), (csi: '5;1H'), lf.
            check: (columnOf: s) Is: '  35 ' Named: 'region reset: the whole screen scrolls again'.
            check: s rawContents height Is: 6 Named: 'region reset: scrolled lines become history'.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: tests\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         testScrollback = ( |
             m.
             s.
            |
            s: newInsertSession.
            1 to: 40 Do: [|:i| s render: 'L', i printString, (ch: 13), (ch: 10)].
            s publish.
            check: s publicState historySize Is: 16 Named: 'scrollback: rows above the screen are history'.
            check: s publicState viewOffset Is: 0 Named: 'scrollback: the view starts on the screen'.
            s scrollViewBy: 5.
            check: s publicState viewOffset Is: 5 Named: 'scrollback: scrolled back five rows'.
            check: ((s publicState rows at: 0) copyFrom: 0 UpTo: 3) Is: 'L12' Named: 'scrollback: the view shows history'.
            check: s publicState topRow Is: 11 Named: 'scrollback: the number of the first row in view'.
            s render: 'more', (ch: 13), (ch: 10).
            s publish.
            check: ((s publicState rows at: 0) copyFrom: 0 UpTo: 3) Is: 'L12' Named: 'scrollback: the view stays put while output arrives'.
            check: s publicState viewOffset Is: 6 Named: 'scrollback: and is now further from the screen'.
            s scrollViewBy: 1000.
            check: s publicState topRow Is: 0 Named: 'scrollback: stops at the oldest row'.
            s scrollViewBy: -1000.
            check: s publicState viewOffset Is: 0 Named: 'scrollback: scrolling forward ends at the screen'.
            check: s viewRow Is: nil Named: 'scrollback: and follows it again'.
            s scrollViewBy: 3.
            s insertString: 'x'.
            check: s publicState viewOffset Is: 0 Named: 'scrollback: typing returns to the screen'.
            check: ((s rowTextAtRow: 0) copyFrom: 0 UpTo: 2) Is: 'L1' Named: 'scrollback: rows can be read by number'.
            check: (s rowTextAtRow: 5000) Is: nil Named: 'scrollback: a row that does not exist reads as nil'.
            s scrollViewBy: 3.
            s render: (csi: '3J').
            s publish.
            check: s publicState historySize Is: 0 Named: 'scrollback: ED 3 forgets the history'.
            check: ((s rowTextAtRow: 17) isNotNil) && [(s rowTextAtRow: 16) isNil] Named: 'scrollback: row numbers survive history being dropped'.
            m: newScreenMorph.
            1 to: 40 Do: [|:i| m session render: 'L', i printString, (ch: 13), (ch: 10)].
            m pageBack.
            m step.
            check: m shown viewOffset Is: 16 Named: 'scrollback: page back stops at the top of a short history'.
            m pageForward.
            m step.
            check: m shown viewOffset Is: 0 Named: 'scrollback: page forward returns'.
            m buildScrollBar.
            m slider value: 1.0.
            m step.
            check: m shown viewOffset Is: 16 Named: 'scrollback: the scroll bar at the top shows the oldest history'.
            check: m slider sliderProportionalLength < 1.0 Named: 'scrollback: the scroll bar thumb shrinks with history'.
            m slider value: 0.0.
            m step.
            check: m shown viewOffset Is: 0 Named: 'scrollback: the scroll bar at the bottom shows the screen'.
            m pageBack.
            m step.
            check: m slider value Is: 1.0 Named: 'scrollback: the scroll bar follows other scrolling'.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: tests\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         testSelection = ( |
             m.
            |
            m: newScreenMorph.
            m session render: 'hello world', (ch: 13), (ch: 10), 'ab'.
            m session publish.
            m step.
            check: (m cellAt: ((m margin + (2 * m cellWidth)) + 1) @ ((m margin + m cellHeight) + 1)) Is: 2 @ 1 Named: 'selection: a point maps to its cell'.
            check: (m cellAt: 5000 @ 5000) Is: 79 @ 24 Named: 'selection: points outside clamp to the grid'.
            check: m selectedText Is: '' Named: 'selection: nothing selected at first'.
            m selAnchor: 6 @ 0. m selEnd: 10 @ 0.
            check: m selectedText Is: 'world' Named: 'selection: within a row'.
            m selAnchor: 1 @ 1. m selEnd: 6 @ 0.
            check: m selectedText Is: 'world\nab' Named: 'selection: backwards across rows, trailing blanks dropped'.
            m selSnapshot: m selectedText.
            m session render: '!'.
            m session publish.
            m step.
            check: m hasSelection Named: 'selection: kept while other text changes'.
            30 do: [m session render: (ch: 13), (ch: 10), 'more'].
            m session publish.
            m step.
            check: m shown topRow > 0 Named: 'selection: the screen has scrolled on'.
            check: m selectedText Is: 'world\nab' Named: 'selection: stays on its text after it scrolls into history'.
            m: newScreenMorph.
            m session render: 'hello world'.
            m session publish.
            m step.
            m selAnchor: 6 @ 0. m selEnd: 10 @ 0.
            m selSnapshot: m selectedText.
            m session render: (ch: 13), 'HELLO WORLD'.
            m session publish.
            m step.
            check: m hasSelection Is: false Named: 'selection: dropped when the text under it changes'.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: tests\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         testSplitSequences = ( |
             s.
            |
            s: newSession.
            s render: 'ab', esc. s render: '[5C'. s render: 'X'.
            check: s cursorPosition Is: 8 @ 0 Named: 'split: ESC then the rest'.
            s: newSession.
            s render: esc, '[1'. s render: '0;'. s render: '5'. s render: 'H'.
            check: s cursorPosition Is: 4 @ 9 Named: 'split: CSI parameters across four reads'.
            s: newSession.
            s render: esc, '[?2'. s render: '5l'. s render: 'Y'.
            check: (trimRight: (rowOf: s At: 0)) Is: 'Y' Named: 'split: private mode across reads'.
            s: newSession.
            s render: esc, ']0;ti'. s render: 'tle', (ch: 7), 'Z'.
            check: (trimRight: (rowOf: s At: 0)) Is: 'Z' Named: 'split: OSC across reads'.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: tests\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         testTab = ( |
             s.
            |
            s: newSession.
            s render: (ch: 9).
            check: s cursorPosition Is: 8 @ 0 Named: 'tab: to next 8-col stop'.
            s render: (ch: 9).
            check: s cursorPosition Is: 16 @ 0 Named: 'tab: to following stop'.
            s: newSession.
            s render: 'abcdefghij', (ch: 13), (ch: 9), 'X'.
            check: (row: 0 Of: s) Is: 'abcdefghXj' Named: 'tab: does not erase what it passes'.
            s render: (csi: '1;78H'), (ch: 9), (ch: 9).
            check: s cursorPosition Is: 79 @ 0 Named: 'tab: stops at the right margin'.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: tests\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         testUpdateLoop = ( |
             before.
             s.
            |
            s: newInsertSession.
            s connection toRead: 'hello'.
            s updateBuffer.
            check: (s publicState contents includesSubstring: 'hello') Named: 'update: output read from the connection is published'.
            check: s publicState cursorPosition Is: 5 @ 0 Named: 'update: cursor is published'.
            before: s publicState.
            s updateBuffer.
            check: (before _Eq: s publicState) Named: 'update: nothing is published when nothing changed'.
            s: newInsertSession.
            s render: 'abc', (csi: '?1049h').
            s connection atEOF: true.
            s updateBuffer.
            check: s ended Named: 'update: end of file ends the session'.
            check: (row: 0 Of: s) Is: 'abc' Named: 'update: the main screen is restored at the end'.
            check: (row: 1 Of: s) Is: '[Process completed]' Named: 'update: the end is shown on the screen'.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: tests\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         testUtf8 = ( |
             s.
            |
            s: newSession.
            s render: 'caf', (ch: 195), (ch: 169), ' ok'.
            check: (row: 0 Of: s) Is: 'cafe ok' Named: 'UTF-8: accented letter shown without its accent'.
            s: newSession.
            s render: (ch: 226), (ch: 148), (ch: 140), (ch: 226), (ch: 148), (ch: 128), (ch: 226), (ch: 148), (ch: 130).
            check: (row: 0 Of: s) Is: '+-|' Named: 'UTF-8: box drawing becomes + - |'.
            s: newSession.
            s render: 'a', (ch: 226), (ch: 148). s render: (ch: 128), 'b'.
            check: (row: 0 Of: s) Is: 'a-b' Named: 'UTF-8: character split across reads'.
            s: newSession.
            s render: (ch: 230), (ch: 151), (ch: 165), 'x'.
            check: s cursorPosition Is: 3 @ 0 Named: 'UTF-8: wide character fills two cells'.
            s: newSession.
            s render: 'e', (ch: 204), (ch: 129), 'x'.
            check: (row: 0 Of: s) Is: 'ex' Named: 'UTF-8: combining mark fills no cell'.
            s: newSession.
            s render: 'a', (ch: 200), 'b', (ch: 255), 'c'.
            check: (row: 0 Of: s) Is: 'a?b?c' Named: 'UTF-8: bad bytes show as ?'.
            s: newSession.
            s render: 'a', (ch: 226), esc, '[5C', 'b'.
            check: s cursorPosition Is: 8 @ 0 Named: 'UTF-8: a sequence may interrupt a character'.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: tests\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         testViewString = ( |
             b.
             v.
            | 
            b: terminalEmulator buffer copy.
            b size: 4 @ 3.
            b at: 0 @ 0 Put: 'A' IfOutside: [].
            b at: 0 @ 1 Put: 'B' IfOutside: [].
            b at: 0 @ 2 Put: 'C' IfOutside: [].
            v: b viewStringFrom: 1.
            check: (v includesSubstring: 'B') Named: 'viewString: includes first visible row'.
            check: (v includesSubstring: 'C') Named: 'viewString: includes last row'.
            check: (v includesSubstring: 'A') not Named: 'viewString: excludes rows above the view'.
            self).
        } | ) 

 bootstrap addSlotsTo: bootstrap stub -> 'globals' -> 'terminalEmulator' -> 'tests' -> () From: ( | {
         'Category: fixture\x7fModuleInfo: Module: terminalEmulator InitialContents: FollowSlot'
        
         trimRight: str = ( |
             i.
            | 
            i: str size.
            [(i > 0) && [(str at: i - 1) = ' ']] whileTrue: [i: i - 1].
            str copyFrom: 0 UpTo: i).
        } | ) 



 '-- Side effects'

 globals modules terminalEmulator postFileIn
