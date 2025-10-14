var $event : Object
$event:=FORM Event:C1606

Case of 
	: ($event.code=On Load:K2:1)
		
		Form:C1466.onLoad($event)
		
	: ($event.code=On Clicked:K2:4)
		
		Form:C1466.onClicked($event)
		
	: ($event.code=On Close Box:K2:21)
		
		Form:C1466.onCloseBox($event)
		
	: ($event.code=On Unload:K2:2)
		
		Form:C1466.onUnload($event)
		
End case 