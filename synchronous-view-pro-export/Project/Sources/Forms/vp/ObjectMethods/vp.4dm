var $event : Object
$event:=FORM Event:C1606

Case of 
	: ($event.code=On VP Ready:K2:59)
		
		Form:C1466.onVpReady($event)
		
	: ($event.code=On VP Range Changed:K2:61)
		
		Form:C1466.onVpRangeChanged($event)
		
End case 