//%attributes = {}
#DECLARE($params : Object)

If (Count parameters:C259=0)
	
	CALL WORKER:C1389(1; Current method name:C684; {})
	
Else 
	
	var $window : Integer
	$window:=Open form window:C675("vp")
	SET WINDOW TITLE:C213(Current method name:C684; $window)
	var $form : cs:C1710.VpController
	$form:=cs:C1710.VpController.new()
	DIALOG:C40("vp"; $form; *)
	
End if 