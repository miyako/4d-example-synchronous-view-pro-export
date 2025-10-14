property includeAutoMergedCells : Boolean
property includeBindingSource : Boolean
property includeCalcModelCache : Boolean
property includeEmptyRegionCells : Boolean
property includeFormulas : Boolean
property includeStyles : Boolean
property includeUnusedNames : Boolean
property saveAsView : Boolean
property formula : 4D:C1709.Function
property vpAreaName : Text
property acceptButtonName : Text
property cancelButtonName : Text
property vpExportStarted : Boolean

Class constructor
	
Function onLoad($event : Object)
	
	This:C1470.formula:=This:C1470.onVpExport
	This:C1470.vpAreaName:="vp"
/*
disable accept/cancel action and shortcuts
assuming no custom shortcuts in settings.4dsettings
*/
	This:C1470.acceptButtonName:="accept"
	This:C1470.cancelButtonName:="cancel"
	OBJECT SET SHORTCUT:C1185(*; This:C1470.acceptButtonName; Shortcut with Enter:K75:17)
	OBJECT SET SHORTCUT:C1185(*; This:C1470.cancelButtonName; Shortcut with Escape:K75:20)
	OBJECT SET ACTION:C1259(*; This:C1470.acceptButtonName; ak none:K76:35)
	OBJECT SET ACTION:C1259(*; This:C1470.cancelButtonName; ak none:K76:35)
	
	ARRAY LONGINT:C221($events; 1)
	$events{1}:=On Unload:K2:2
	OBJECT SET EVENTS:C1239(*; ""; $events; Disable events others unchanged:K42:39)
	
Function onClicked($event : Object)
	
	If ([This:C1470.acceptButtonName; This:C1470.cancelButtonName].includes($event.objectName))
		This:C1470.vpExport($event)
	End if 
	
Function onVpExport($name : Text; $data : 4D:C1709.Blob; $this : Object; $status : Object)
	
	TRACE:C157
	
	ACCEPT:C269
	
Function vpExport($event : Object)
	
	//prevent double execution
	For each ($objectName; [This:C1470.acceptButtonName; This:C1470.cancelButtonName])
		OBJECT SET ENABLED:C1123(*; $objectName; False:C215)
	End for each 
	
	If (Not:C34(Bool:C1537(This:C1470.vpExportStarted)))
		This:C1470.vpExportStarted:=True:C214
		VP EXPORT TO BLOB(This:C1470.vpAreaName; This:C1470)
	End if 
	
Function onCloseBox($event : Object)
	
	This:C1470.vpExport($event)
	
Function onUnload($event : Object)
	
	throw:C1805(-On Unload:K2:2; "this event should be disabled!")
	
Function onVpReady($event : Object)
	
Function onVpRangeChanged($event : Object)