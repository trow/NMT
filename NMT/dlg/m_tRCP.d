//Traveller

BEGIN M_TRCP

//////first meet
IF ~Global("M_travel","GLOBAL",0)
~ THEN BEGIN M_TRDL01
SAY @1 = @2 = @3 = @4 = @5
IF ~~ THEN REPLY @6 GOTO M_TRDL02
IF ~~ THEN REPLY @7 GOTO M_TRDL03
IF ~~ THEN REPLY @8 GOTO M_TRDL04
END
IF ~Global("M_travel","GLOBAL",0)
~ THEN BEGIN M_TRDL02
   SAY @9
IF ~~ THEN REPLY @12 GOTO M_TRDL05
END

IF ~Global("M_travel","GLOBAL",0)
~ THEN BEGIN M_TRDL05
   SAY @14
IF ~~ THEN REPLY @16 GOTO M_TRDL06
END

IF ~Global("M_travel","GLOBAL",0)
~ THEN BEGIN M_TRDL03
   SAY @10 
IF ~~ THEN REPLY @13 GOTO M_TRDL07
END

IF ~Global("M_travel","GLOBAL",0)
~ THEN BEGIN M_TRDL07
   SAY @15 
IF ~~ THEN REPLY @16 GOTO M_TRDL06
END
IF ~Global("M_travel","GLOBAL",0)
~ THEN BEGIN M_TRDL04
SAY @11 
IF ~~ THEN DO ~ForceSpell(Myself,DRYAD_TELEPORT)
EscapeAreaDestroy(1)
SetGlobal("M_TRRNPC","GLOBAL",-1)
SetGlobal("M_travel","GLOBAL",-1)~
EXIT
END
///////FIRST MEET CHOICE
IF ~Global("M_travel","GLOBAL",0)
~ THEN BEGIN M_TRDL06
SAY @17 = @18 = @19 
IF ~AreaCheck("AR6704")~ THEN REPLY @121 DO ~SetGlobal("M_travel","GLOBAL",1)~ GOTO M_TRDL08
IF ~AreaCheck("AR6704")~ THEN REPLY @122 DO ~SetGlobal("M_travel","GLOBAL",1)~ GOTO M_TRDL09
IF ~AreaCheck("AR6704")~ THEN REPLY @123 DO ~SetGlobal("M_travel","GLOBAL",1)~ GOTO M_TRDL0A
IF ~AreaCheck("AR0406")~ THEN REPLY @121 DO ~SetGlobal("M_travel","GLOBAL",2)~ GOTO M_TRDL08
IF ~AreaCheck("AR0406")~ THEN REPLY @122 DO ~SetGlobal("M_travel","GLOBAL",2)~ GOTO M_TRDL09
IF ~AreaCheck("AR0406")~ THEN REPLY @123 DO ~SetGlobal("M_travel","GLOBAL",2)~ GOTO M_TRDL0A
IF ~AreaCheck("AR5003")~ THEN REPLY @121 DO ~SetGlobal("M_travel","GLOBAL",3)~ GOTO M_TRDL08
IF ~AreaCheck("AR5003")~ THEN REPLY @122 DO ~SetGlobal("M_travel","GLOBAL",3)~ GOTO M_TRDL09
IF ~AreaCheck("AR5003")~ THEN REPLY @123 DO ~SetGlobal("M_travel","GLOBAL",3)~ GOTO M_TRDL0A
END
////BG2 MEET AGAIN
IF ~Global("M_travel","GLOBAL",1)
AreaCheck("AR0406")~ THEN BEGIN M_TRDL0Q
SAY @101
IF ~~ THEN REPLY @121 DO ~SETGlobal("M_travel","GLOBAL",2)~
GOTO M_TRDL08
IF ~~ THEN REPLY @122 DO ~SETGlobal("M_travel","GLOBAL",2)~
GOTO M_TRDL09
IF ~~ THEN REPLY @123 DO ~SETGlobal("M_travel","GLOBAL",2)~
GOTO M_TRDL0A
END
////TOB MEET AGGIN
IF ~GlobalLT("M_travel","GLOBAL",3)
Global("M_TRIP02","Global",1)
AreaCheck("AR5003")~ THEN BEGIN M_TRDLZZ
SAY @102
IF ~~ THEN REPLY @103 GOTO M_TRDL1K
END

IF ~GlobalLT("M_travel","GLOBAL",3)
Global("M_TRIP02","Global",1)
AreaCheck("AR5003")~ THEN BEGIN M_TRDL1K
SAY@104
IF ~PartyHasItem("M_TRIP02")~ THEN REPLY @105 GOTO M_TRDL1L
IF ~PartyHasItem("M_TRIP02")~ THEN REPLY @106 GOTO M_TRDL1M
IF ~NumItemsPartyLT("M_TRIP02",1)~ THEN REPLY @107 GOTO M_TRDL1N
END

IF ~GlobalLT("M_travel","GLOBAL",3)
Global("M_TRIP02","Global",1)
AreaCheck("AR5003")~ THEN BEGIN M_TRDL1L
SAY @108 
IF ~PartyHasItem("M_TRIP02")~ THEN REPLY @111 GOTO M_TRDL1O
IF ~PartyHasItem("M_TRIP02")~ THEN REPLY @112 GOTO M_TRDL1P
END

IF ~GlobalLT("M_travel","GLOBAL",3)
Global("M_TRIP02","Global",1)
AreaCheck("AR5003")~ THEN BEGIN M_TRDL1O
SAY @113
IF ~PartyHasItem("M_TRIP02")~ THEN REPLY @114 DO ~TakePartyItemNum("M_TRIP02",1)
DestroyItem("M_TRIP02")
GiveItemCreate("M_TRIP05",Player1,1,1,1)
AddXPObject(LastTalkedToBy(Myself),5000)
IncrementGlobal("M_TRRNPC","GLOBAL",3)~ GOTO M_TRDL1Q
END

IF ~GlobalLT("M_travel","GLOBAL",3)
Global("M_TRIP02","Global",1)
AreaCheck("AR5003")~ THEN BEGIN M_TRDL1Q
SAY @116
IF ~~ THEN REPLY @117 GOTO M_TRDL1R
END

IF ~GlobalLT("M_travel","GLOBAL",3)
Global("M_TRIP02","Global",1)
AreaCheck("AR5003")~ THEN BEGIN M_TRDL1P
SAY @115
IF ~~ THEN REPLY @314 DO ~SetGlobal("M_TRDL30","GLOBAL",1)
SetGlobal("M_travel","GLOBAL",3)~ EXIT
END

IF ~GlobalLT("M_travel","GLOBAL",3)
Global("M_TRIP02","Global",1)
AreaCheck("AR5003")~ THEN BEGIN M_TRDL1M
SAY @109
IF ~~ THEN REPLY @314 DO ~SetGlobal("M_travel","GLOBAL",3)
SetGlobal("M_TRDL30","GLOBAL",0)~ EXIT
END

IF ~GlobalLT("M_travel","GLOBAL",3)
Global("M_TRIP02","Global",1)
AreaCheck("AR5003")~ THEN BEGIN M_TRDL1N
SAY @110
IF ~~ THEN REPLY @314 DO ~SetGlobal("M_travel","GLOBAL",3)
SetGlobal("M_TRDL30","GLOBAL",1)~ EXIT
END
/////first meet end

////USUAL AGAIN
IF ~GlobalGT("M_travel","GLOBAL",0)~THEN BEGIN M_TRDL0B
SAY @100
IF ~~ THEN REPLY @121 GOTO M_TRDL08
IF ~~ THEN REPLY @122 GOTO M_TRDL09
IF ~~ THEN REPLY @123 GOTO M_TRDL0A
END
////
IF ~GlobalGT("M_travel","GLOBAL",0)~ THEN BEGIN M_TRDL09
SAY @125 
IF ~PartyHasItem("M_TRIF01")
GlobalLT("M_TRRNPC","GLOBAL",15)~ THEN REPLY @200 GOTO M_TRDL0C
IF ~PartyHasItem("M_TRIF02")
GlobalLT("M_TRRNPC","GLOBAL",15)~ THEN REPLY @202 GOTO M_TRDL0D
IF ~PartyHasItem("M_TRIF03")
GlobalLT("M_TRRNPC","GLOBAL",15)~ THEN REPLY @204 GOTO M_TRDL0E
IF ~PartyHasItem("M_TRIF04")
GlobalLT("M_TRRNPC","GLOBAL",15)~ THEN REPLY @206 GOTO M_TRDL0F
IF ~PartyHasItem("M_TRIF05")
GlobalLT("M_TRRNPC","GLOBAL",15)~ THEN REPLY @208 GOTO M_TRDL0G
IF ~PartyHasItem("M_TRIF06")
GlobalLT("M_TRRNPC","GLOBAL",15)~ THEN REPLY @210 GOTO M_TRDL0H
IF ~PartyHasItem("misc61")
GlobalLT("M_TRRNPC","GLOBAL",15)~ THEN REPLY @246 GOTO M_TRDL0I
IF ~PartyHasItem("M_TRIF08")
GlobalLT("M_TRRNPC","GLOBAL",15)~ THEN REPLY @214 GOTO M_TRDL0J
IF ~PartyHasItem("M_TRIF09")
GlobalLT("M_TRRNPC","GLOBAL",15)~ THEN REPLY @216 GOTO M_TRDL0K
IF ~PartyHasItem("M_TRIF0A")
GlobalLT("M_TRRNPC","GLOBAL",15)~ THEN REPLY @218 GOTO M_TRDL0L
IF ~PartyHasItem("M_TRIF0B")
GlobalLT("M_TRRNPC","GLOBAL",15)~ THEN REPLY @220 GOTO M_TRDL0M
IF ~PartyHasItem("M_TRIF0C")
GlobalLT("M_TRRNPC","GLOBAL",15)~ THEN REPLY @222 GOTO M_TRDL0N

IF ~PartyHasItem("misc1a")
Global("M_TRIP02","Global",0)~ THEN REPLY @248 
DO ~SETGlobal("M_travel","GLOBAL",1)~
GOTO M_TRDL0O

IF ~PartyHasItem("M_TRIF0D")
GlobalLT("M_TRRNPC","GLOBAL",35)
GlobalGT("M_travel","GLOBAL",1)~ THEN REPLY @224 GOTO M_TRDL0V
IF ~PartyHasItem("M_TRIF0E")
GlobalLT("M_TRRNPC","GLOBAL",35)
GlobalGT("M_travel","GLOBAL",1)~ THEN REPLY @226 GOTO M_TRDL0W
IF ~PartyHasItem("M_TRIF0F")
GlobalLT("M_TRRNPC","GLOBAL",35)
GlobalGT("M_travel","GLOBAL",1)~ THEN REPLY @228 GOTO M_TRDL0X
IF ~PartyHasItem("M_TRIF0G")
GlobalLT("M_TRRNPC","GLOBAL",35)
GlobalGT("M_travel","GLOBAL",1)~ THEN REPLY @230 GOTO M_TRDL0Y
IF ~PartyHasItem("M_TRIF0H")
GlobalLT("M_TRRNPC","GLOBAL",35)
GlobalGT("M_travel","GLOBAL",1)~ THEN REPLY @232 GOTO M_TRDL0Z
IF ~PartyHasItem("M_TRIF0I")
GlobalLT("M_TRRNPC","GLOBAL",35)
GlobalGT("M_travel","GLOBAL",1)~ THEN REPLY @234 GOTO M_TRDL10
IF ~PartyHasItem("M_TRIF0J")
GlobalLT("M_TRRNPC","GLOBAL",35)
GlobalGT("M_travel","GLOBAL",1)~ THEN REPLY @236 GOTO M_TRDL11
IF ~PartyHasItem("M_TRIF07")
GlobalLT("M_TRRNPC","GLOBAL",35)
GlobalGT("M_travel","GLOBAL",1)~ THEN REPLY @212 GOTO M_TRDL12
IF ~PartyHasItem("M_TRIF0K")
GlobalLT("M_TRRNPC","GLOBAL",35)
GlobalGT("M_travel","GLOBAL",1)~ THEN REPLY @238 GOTO M_TRDL13
IF ~PartyHasItem("M_TRIF0L")
GlobalLT("M_TRRNPC","GLOBAL",35)
GlobalGT("M_travel","GLOBAL",1)~ THEN REPLY @240 GOTO M_TRDL14
IF ~PartyHasItem("M_TRIF0M")
GlobalLT("M_TRRNPC","GLOBAL",35)
GlobalGT("M_travel","GLOBAL",1)~ THEN REPLY @242 GOTO M_TRDL15
IF ~PartyHasItem("misc97")
GlobalLT("M_TRRNPC","GLOBAL",35)
GlobalGT("M_travel","GLOBAL",1)~ THEN REPLY @250 GOTO M_TRDL17

IF ~PartyHasItem("M_TRIF0N")
GlobalGT("M_travel","GLOBAL",1)
Global("M_TRIF0N","GLOBAL",0)~ THEN REPLY @244 GOTO M_TRDL16

IF ~PartyHasItem("M_TRIP02")
Global("M_TRDL30","GLOBAL",1)
GlobalGT("M_travel","GLOBAL",2)~ THEN REPLY @252 GOTO M_TRDL1U
IF ~PartyHasItem("M_TRIP02")
Global("M_TRDL30","GLOBAL",0)
GlobalGT("M_travel","GLOBAL",2)~ THEN REPLY @252 GOTO M_TRDL1V

IF ~~ THEN REPLY @123 GOTO M_TRDL0A
END

////ONE STORY
IF ~GlobalGT("M_travel","GLOBAL",0)~ THEN BEGIN M_TRDL0C
SAY @256
IF ~PartyHasItem("M_TRIF01")~ 
THEN REPLY @114 DO ~TakePartyItemNum("M_TRIF01",1)     
DestroyItem("M_TRIF01")	    
GiveItemCreate("M_TRIP01",Player1,1,1,1)
AddXPObject(LastTalkedToBy(Myself),500)
IncrementGlobal("M_TRRNPC","GLOBAL",2)~
EXIT
END

IF ~GlobalGT("M_travel","GLOBAL",0)~ THEN BEGIN M_TRDL0N
SAY @262 
IF ~PartyHasItem("M_TRIF0C")~ 
THEN REPLY @114 DO ~TakePartyItemNum("M_TRIF0C",1)     
DestroyItem("M_TRIF0C")		 			           
GiveItemCreate("M_TRIS01",Player1,1,1,1)
AddXPObject(LastTalkedToBy(Myself),500)
IncrementGlobal("M_TRRNPC","GLOBAL",2)~
EXIT
END

IF ~GlobalGT("M_travel","GLOBAL",0)~ THEN BEGIN M_TRDL0I
SAY @260 
IF ~PartyHasItem("misc61")~ 
THEN REPLY @114 DO ~TakePartyItemNum("misc61",1)     
DestroyItem("misc61")		 			           
GiveItemCreate("M_TRIS02",Player1,1,1,1)
AddXPObject(LastTalkedToBy(Myself),500)
IncrementGlobal("M_TRRNPC","GLOBAL",2)~
EXIT
END

IF ~GlobalGT("M_travel","GLOBAL",0)~ THEN BEGIN M_TRDL0D
SAY @254 
IF ~PartyHasItem("M_TRIF02")~ 
THEN REPLY @114 DO ~TakePartyItemNum("M_TRIF02",1)     
DestroyItem("M_TRIF02")		 			           
AddXPObject(LastTalkedToBy(Myself),100)
IncrementGlobal("M_TRRNPC","GLOBAL",1)
GivePartyGold(100)~
EXIT
END

IF ~GlobalGT("M_travel","GLOBAL",0)~ THEN BEGIN M_TRDL0E
SAY @254 
IF ~PartyHasItem("M_TRIF03")~ 
THEN REPLY @114 DO ~TakePartyItemNum("M_TRIF03",1)     
DestroyItem("M_TRIF03")		 			           
AddXPObject(LastTalkedToBy(Myself),100)
IncrementGlobal("M_TRRNPC","GLOBAL",1)
GivePartyGold(100)~
EXIT
END

IF ~GlobalGT("M_travel","GLOBAL",0)~ THEN BEGIN M_TRDL0F
SAY @254 
IF ~PartyHasItem("M_TRIF04")~ 
THEN REPLY @114 DO ~TakePartyItemNum("M_TRIF04",1)     
DestroyItem("M_TRIF04")		 			           
AddXPObject(LastTalkedToBy(Myself),100)
IncrementGlobal("M_TRRNPC","GLOBAL",1)
GivePartyGold(100)~
EXIT
END

IF ~GlobalGT("M_travel","GLOBAL",0)~ THEN BEGIN M_TRDL0G
SAY @254 
IF ~PartyHasItem("M_TRIF05")~ 
THEN REPLY @114 DO ~TakePartyItemNum("M_TRIF05",1)     
DestroyItem("M_TRIF05")		 			                     
AddXPObject(LastTalkedToBy(Myself),100)
IncrementGlobal("M_TRRNPC","GLOBAL",1)
GivePartyGold(100)~
EXIT
END

IF ~GlobalGT("M_travel","GLOBAL",0)~ THEN BEGIN M_TRDL0H
SAY @254 
IF ~PartyHasItem("M_TRIF06")~ 
THEN REPLY @114 DO ~TakePartyItemNum("M_TRIF06",1)     
DestroyItem("M_TRIF06")		 			                     
AddXPObject(LastTalkedToBy(Myself),100)
IncrementGlobal("M_TRRNPC","GLOBAL",1)
GivePartyGold(100)~
EXIT
END

IF ~GlobalGT("M_travel","GLOBAL",0)~ THEN BEGIN M_TRDL0J
SAY @254 
IF ~PartyHasItem("M_TRIF08")~ 
THEN REPLY @114 DO ~TakePartyItemNum("M_TRIF08",1)     
DestroyItem("M_TRIF08")		 			                     
AddXPObject(LastTalkedToBy(Myself),100)
IncrementGlobal("M_TRRNPC","GLOBAL",1)
GivePartyGold(100)~
EXIT
END

IF ~GlobalGT("M_travel","GLOBAL",0)~ THEN BEGIN M_TRDL0K
SAY @254 
IF ~PartyHasItem("M_TRIF09")~ 
THEN REPLY @114 DO ~TakePartyItemNum("M_TRIF09",1)     
DestroyItem("M_TRIF09")		 			           
AddXPObject(LastTalkedToBy(Myself),100)
IncrementGlobal("M_TRRNPC","GLOBAL",1)
GivePartyGold(100)~
EXIT
END

IF ~GlobalGT("M_travel","GLOBAL",0)~ THEN BEGIN M_TRDL0L
SAY @254 
IF ~PartyHasItem("M_TRIF0A")~ 
THEN REPLY @114 DO ~TakePartyItemNum("M_TRIF0A",1)     
DestroyItem("M_TRIF0A")		 			   
AddXPObject(LastTalkedToBy(Myself),100)
IncrementGlobal("M_TRRNPC","GLOBAL",1)
GivePartyGold(100)~
EXIT
END

IF ~GlobalGT("M_travel","GLOBAL",0)~ THEN BEGIN M_TRDL0M
SAY @254 
IF ~PartyHasItem("M_TRIF0B")~ 
THEN REPLY @114 DO ~TakePartyItemNum("M_TRIF0B",1)     
DestroyItem("M_TRIF0B")		 			           
AddXPObject(LastTalkedToBy(Myself),100)
IncrementGlobal("M_TRRNPC","GLOBAL",1)
GivePartyGold(100)~
EXIT
END

IF ~GlobalGT("M_travel","GLOBAL",0)~ THEN BEGIN M_TRDL0O
SAY @266
IF ~~ THEN REPLY @267 GOTO M_TRDL0O1
END

IF ~GlobalGT("M_travel","GLOBAL",0)~ THEN BEGIN M_TRDL0O1
SAY @268
IF ~~THEN REPLY @269 GOTO M_TRDL0O2
END

IF ~GlobalGT("M_travel","GLOBAL",0)~ THEN BEGIN M_TRDL0O2
SAY @270
IF ~PartyHasItem("misc1a")~ 
THEN REPLY @114 DO ~TakePartyItemNum("misc1a",1)     
DestroyItem("misc1a")		 			           
GiveItemCreate("M_TRIP02",Player1,1,1,1)
AddXPObject(LastTalkedToBy(Myself),1000)
SetGlobal("M_TRIP02","Global",1)
IncrementGlobal("M_TRRNPC","GLOBAL",3)~ GOTO M_TRDL0P
END

IF ~GlobalGT("M_travel","GLOBAL",0)~ THEN BEGIN M_TRDL0P
SAY @312 
IF ~~ THEN
EXIT
END
////FIRST STORY END
////SECOND STORY BEGIN
IF ~GlobalGT("M_travel","GLOBAL",1)~ THEN BEGIN M_TRDL0Z
SAY @258 
IF ~PartyHasItem("M_TRIF0H")~ THEN REPLY @114 DO ~TakePartyItemNum("M_TRIF0H",1)
DestroyItem("M_TRIF0H")
GiveItemCreate("M_TRIS03",Player1,1,1,1)
AddXPObject(LastTalkedToBy(Myself),2000)
IncrementGlobal("M_TRRNPC","GLOBAL",2)~
EXIT
END

IF ~GlobalGT("M_travel","GLOBAL",1)~ THEN BEGIN M_TRDL14
SAY @264 
IF ~PartyHasItem("M_TRIF0L")~ THEN REPLY @114 DO ~TakePartyItemNum("M_TRIF0L",1)
DestroyItem("M_TRIF0L")
GiveItemCreate("M_TRIS04",Player1,1,1,1)
AddXPObject(LastTalkedToBy(Myself),2000)
IncrementGlobal("M_TRRNPC","GLOBAL",2)~
EXIT
END

IF ~GlobalGT("M_travel","GLOBAL",1)~ THEN BEGIN M_TRDL17
SAY @271 
IF ~PartyHasItem("misc97")~ THEN REPLY @114 DO ~TakePartyItemNum("misc97",1)
DestroyItem("misc97")  
GiveItemCreate("M_TRIP03",Player1,1,1,1)
GiveItemCreate("M_TRIS05",Player1,3,1,1)
AddXPObject(LastTalkedToBy(Myself),2000)
IncrementGlobal("M_TRRNPC","GLOBAL",2)~ EXIT
END

IF ~GlobalGT("M_travel","GLOBAL",1)~ THEN BEGIN M_TRDL0V
SAY @254 
IF ~PartyHasItem("M_TRIF0D")~ THEN REPLY @114 DO ~TakePartyItemNum("M_TRIF0D",1)
DestroyItem("M_TRIF0D")		AddXPObject(LastTalkedToBy(Myself),500)
IncrementGlobal("M_TRRNPC","GLOBAL",1)
GivePartyGold(200)~ EXIT
END

IF ~GlobalGT("M_travel","GLOBAL",1)~ THEN BEGIN M_TRDL0W
SAY @254 
IF ~PartyHasItem("M_TRIF0E")~ THEN REPLY @114 DO ~TakePartyItemNum("M_TRIF0E",1)
DestroyItem("M_TRIF0E")		AddXPObject(LastTalkedToBy(Myself),500)
IncrementGlobal("M_TRRNPC","GLOBAL",1)
GivePartyGold(200)~ EXIT
END

IF ~GlobalGT("M_travel","GLOBAL",1)~ THEN BEGIN M_TRDL0X
SAY @254 
IF ~PartyHasItem("M_TRIF0F")~ THEN REPLY @114 DO ~TakePartyItemNum("M_TRIF0F",1)
DestroyItem("M_TRIF0F")		AddXPObject(LastTalkedToBy(Myself),500)
IncrementGlobal("M_TRRNPC","GLOBAL",1)
GivePartyGold(200)~ EXIT
END

IF ~GlobalGT("M_travel","GLOBAL",1)~ THEN BEGIN M_TRDL0Y
SAY @254 
IF ~PartyHasItem("M_TRIF0G")~ THEN REPLY @114 DO ~TakePartyItemNum("M_TRIF0G",1)
DestroyItem("M_TRIF0G")		AddXPObject(LastTalkedToBy(Myself),500)
IncrementGlobal("M_TRRNPC","GLOBAL",1)
GivePartyGold(200)~ EXIT
END

IF ~GlobalGT("M_travel","GLOBAL",1)~ THEN BEGIN M_TRDL10
SAY @254 
IF ~PartyHasItem("M_TRIF0I")~ THEN REPLY @114 DO ~TakePartyItemNum("M_TRIF0I",1)
DestroyItem("M_TRIF0I")		AddXPObject(LastTalkedToBy(Myself),500)
IncrementGlobal("M_TRRNPC","GLOBAL",1)
GivePartyGold(200)~ EXIT
END

IF ~GlobalGT("M_travel","GLOBAL",1)~ THEN BEGIN M_TRDL11
SAY @254 
IF ~PartyHasItem("M_TRIF0J")~ THEN REPLY @114 DO ~TakePartyItemNum("M_TRIF0J",1)
DestroyItem("M_TRIF0J")		AddXPObject(LastTalkedToBy(Myself),500)
IncrementGlobal("M_TRRNPC","GLOBAL",1)
GivePartyGold(200)~ EXIT
END

IF ~GlobalGT("M_travel","GLOBAL",1)~ THEN BEGIN M_TRDL13
SAY @254 
IF ~PartyHasItem("M_TRIF0K")~ THEN REPLY @114 DO ~TakePartyItemNum("M_TRIF0K",1)
DestroyItem("M_TRIF0K")		AddXPObject(LastTalkedToBy(Myself),500)
IncrementGlobal("M_TRRNPC","GLOBAL",1)
GivePartyGold(200)~ EXIT
END

IF ~GlobalGT("M_travel","GLOBAL",1)~ THEN BEGIN M_TRDL15
SAY @254 
IF ~PartyHasItem("M_TRIF0M")~ THEN REPLY @114 DO ~TakePartyItemNum("M_TRIF0M",1)
DestroyItem("M_TRIF0M")		AddXPObject(LastTalkedToBy(Myself),500)
IncrementGlobal("M_TRRNPC","GLOBAL",1)
GivePartyGold(200)~ EXIT
END

IF ~GlobalGT("M_travel","GLOBAL",1)~ THEN BEGIN M_TRDL12
SAY @254 
IF ~PartyHasItem("M_TRIF07")~ THEN REPLY @114 DO ~TakePartyItemNum("M_TRIF07",1)
DestroyItem("M_TRIF07")		AddXPObject(LastTalkedToBy(Myself),500)
IncrementGlobal("M_TRRNPC","GLOBAL",1)
GivePartyGold(200)~ EXIT
END

IF ~GlobalGT("M_travel","GLOBAL",1)~ THEN BEGIN M_TRDL16
SAY @272 
IF ~~ THEN REPLY @273 GOTO M_TRDL18
IF ~~ THEN REPLY @274 GOTO M_TRDL19
IF ~~ THEN REPLY @276 GOTO M_TRDL1A
IF ~~ THEN REPLY @278 GOTO M_TRDL1B
IF ~~ THEN REPLY @280 GOTO M_TRDL1C
END

IF ~GlobalGT("M_travel","GLOBAL",1)~ THEN BEGIN M_TRDL18
SAY @282 
IF ~PartyHasItem("M_TRIF0N")~ THEN REPLY @114 DO ~TakePartyItemNum("M_TRIF0N",1)
DestroyItem("M_TRIF0N")		 	AddXPObject(LastTalkedToBy(Myself),2000)
IncrementGlobal("M_TRRNPC","GLOBAL",2)
GivePartyGold(50000)~ GOTO M_TRDL1D
END

IF ~GlobalGT("M_travel","GLOBAL",1)~ THEN BEGIN M_TRDL1B
SAY @307 
IF ~PartyHasItem("M_TRIF0N")~ THEN REPLY @114 DO ~TakePartyItemNum("M_TRIF0N",1)
DestroyItem("M_TRIF0N")		 	GiveItemCreate("M_TRIP04",Player1,1,1,1)
AddXPObject(LastTalkedToBy(Myself),3000)
IncrementGlobal("M_TRRNPC","GLOBAL",3)~  GOTO M_TRDL1D
END

IF ~GlobalGT("M_travel","GLOBAL",1)~ THEN BEGIN M_TRDL19
SAY @284 
IF ~PartyHasItem("M_TRIF0N")~ THEN REPLY @114 DO ~TakePartyItemNum("M_TRIF0N",1)
DestroyItem("M_TRIF0N")		 	
GiveItemCreate("M_TRIP01",Player1,2,1,1)
GiveItemCreate("M_TRIS01",Player1,2,1,1)
GiveItemCreate("M_TRIS02",Player1,2,1,1)
AddXPObject(LastTalkedToBy(Myself),2000)
IncrementGlobal("M_TRRNPC","GLOBAL",2)~ GOTO M_TRDL1D
END

IF ~GlobalGT("M_travel","GLOBAL",1)~ THEN BEGIN M_TRDL1C
SAY @308 
IF ~PartyHasItem("M_TRIF0N")~ THEN REPLY @114 DO ~TakePartyItemNum("M_TRIF0N",1)
DestroyItem("M_TRIF0N")		 	GiveItemCreate("M_TRIP04",Player1,1,1,1)
AddXPObject(LastTalkedToBy(Myself),3000)
IncrementGlobal("M_TRRNPC","GLOBAL",3)~ GOTO M_TRDL1D
END

IF ~GlobalGT("M_travel","GLOBAL",1)~ THEN BEGIN M_TRDL1A
SAY @288 
IF ~~ THEN REPLY @290 GOTO M_TRDL1E
END

IF ~GlobalGT("M_travel","GLOBAL",1)~ THEN BEGIN M_TRDL1E
SAY @292 
IF ~~ THEN REPLY @294 GOTO M_TRDL1F
END

IF ~GlobalGT("M_travel","GLOBAL",1)~ THEN BEGIN M_TRDL1F
SAY @296
IF ~~ THEN REPLY @298 GOTO M_TRDL1G
END

IF ~GlobalGT("M_travel","GLOBAL",1)~ THEN BEGIN M_TRDL1G
SAY @300 
IF ~~ THEN REPLY @301 GOTO M_TRDL1H
IF ~~ THEN REPLY @302 GOTO M_TRDL1I
IF ~~ THEN REPLY @303 GOTO M_TRDL1J
END

IF ~GlobalGT("M_travel","GLOBAL",1)~ THEN BEGIN M_TRDL1H
SAY @304 
IF ~PartyHasItem("M_TRIF0N")~ THEN REPLY @114 DO ~TakePartyItemNum("M_TRIF0N",1)
DestroyItem("M_TRIF0N")		 	GiveItemCreate("M_TRIP04",Player1,1,1,1)
AddXPObject(LastTalkedToBy(Myself),3000)
IncrementGlobal("M_TRRNPC","GLOBAL",3)~ GOTO M_TRDL1D
END

IF ~GlobalGT("M_travel","GLOBAL",1)~ THEN BEGIN M_TRDL1I
SAY @305 
IF ~PartyHasItem("M_TRIF0N")~ THEN REPLY @114 DO ~TakePartyItemNum("M_TRIF0N",1)
DestroyItem("M_TRIF0N")		 	GiveItemCreate("M_TRIP04",Player1,1,1,1)
AddXPObject(LastTalkedToBy(Myself),3000)
IncrementGlobal("M_TRRNPC","GLOBAL",3)~ GOTO M_TRDL1D
END

IF ~GlobalGT("M_travel","GLOBAL",1)~ THEN BEGIN M_TRDL1J
SAY @306 
IF ~PartyHasItem("M_TRIF0N")~ THEN REPLY @114 DO ~TakePartyItemNum("M_TRIF0N",1)
DestroyItem("M_TRIF0N")		 	
GiveItemCreate("M_TRIP01",Player1,2,1,1)
GiveItemCreate("M_TRIS01",Player1,2,1,1)
GiveItemCreate("M_TRIS02",Player1,2,1,1)
AddXPObject(LastTalkedToBy(Myself),2000)
IncrementGlobal("M_TRRNPC","GLOBAL",2)~ GOTO M_TRDL1D
END

IF ~GlobalGT("M_travel","GLOBAL",1)~ THEN BEGIN M_TRDL1D
SAY @313 
IF ~~ THEN
DO ~SETGlobal("M_TRIF0N","GLOBAL",1)~
EXIT
END
////SECOND STORY END
////TOB STORY
IF ~GlobalGT("M_travel","GLOBAL",2)~ THEN BEGIN M_TRDL1U
SAY @315
IF ~PartyHasItem("M_TRIP02") Global("M_TRDL30","GLOBAL",1)~ THEN REPLY @114 DO ~TakePartyItemNum("M_TRIP02",1)
DestroyItem("M_TRIP02")			
GiveItemCreate("M_TRIS01",Player1,1,1,1)
GiveItemCreate("M_TRIP01",Player1,1,1,1)
GiveItemCreate("M_TRIS03",Player1,1,1,1)
GiveItemCreate("M_TRIS04",Player1,1,1,1)
AddXPObject(LastTalkedToBy(Myself),5000)
GivePartyGold(50000)~ GOTO M_TRDL1W
END

IF ~GlobalGT("M_travel","GLOBAL",2)~ THEN BEGIN M_TRDL1V
SAY @315
IF ~PartyHasItem("M_TRIP02") Global("M_TRDL30","GLOBAL",0)~ THEN REPLY @114 DO ~TakePartyItemNum("M_TRIP02",1)
DestroyItem("M_TRIP02")			
GiveItemCreate("M_TRIS03",Player1,1,1,1)
GiveItemCreate("M_TRIS04",Player1,1,1,1)
AddXPObject(LastTalkedToBy(Myself),3000)
IncrementGlobal("M_TRRNPC","GLOBAL",2)
GivePartyGold(30000)~ GOTO M_TRDL1W
END

IF ~GlobalGT("M_travel","GLOBAL",2)~ THEN BEGIN M_TRDL1W
SAY @310
IF ~~ THEN REPLY @117 GOTO M_TRDL1R
END

IF ~GlobalGT("M_travel","GLOBAL",2)~ THEN BEGIN M_TRDL1R
SAY @118
IF ~~ THEN REPLY @119 GOTO M_TRDL1X
END
IF ~GlobalGT("M_travel","GLOBAL",2)~ THEN BEGIN M_TRDL1X
SAY @120 
IF ~~ THEN DO ~SetGlobal("M_travel","GLOBAL",4)
ForceSpell(Myself,DRYAD_TELEPORT)
EscapeAreaDestroy(1)~ EXIT
END
////store
IF ~GlobalGT("M_travel","GLOBAL",0)~ THEN BEGIN M_TRDL08
SAY @124 
IF ~~ THEN DO ~StartStore("M_Travel",LastTalkedToBy(Myself))~ 
EXIT
END
////BYE
IF ~GlobalGT("M_travel","GLOBAL",0)~ THEN BEGIN M_TRDL0A
SAY @126 
IF ~~ THEN EXIT
END
////