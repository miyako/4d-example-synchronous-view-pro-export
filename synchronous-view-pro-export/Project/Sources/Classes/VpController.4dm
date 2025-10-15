property includeAutoMergedCells : Boolean
property includeBindingSource : Boolean
property includeCalcModelCache : Boolean
property includeEmptyRegionCells : Boolean
property includeFormulas : Boolean
property includeStyles : Boolean
property includeUnusedNames : Boolean
property saveAsView : Boolean
property vpAreaName : Text

Class constructor
	
Function onLoad($event : Object)
	
	This:C1470.vpAreaName:="vp"
	
	OBJECT SET ENABLED:C1123(*; "@"; False:C215)
	
Function vpExport($event : Object)
	
	$options:={includeBindingSource: True:C214}
	
	var $javascript : Text
	
	Case of 
		: (False:C215)
			
			//without await .then is necessary
			
			$javascript:="("
			$javascript+="  () => new Promise((resolve, reject) => {"
			$javascript+="    spread.save((blob) => {"
			$javascript+="      const reader = new FileReader();"
			$javascript+="      reader.onloadend = () => resolve(reader.result.split(',')[1]);"
			$javascript+="      reader.onerror = reject;"
			$javascript+="      reader.readAsDataURL(blob);"
			$javascript+="    });"
			$javascript+="  })"
			$javascript+=")().then((base64) => {"
			$javascript+="    $4d.onVpExport(base64);"
			$javascript+="});"
			
		: (True:C214)
			
			//await requires outer async
			
			$javascript:="(async () => {"
			$javascript+="  const base64 = await (async () => {"
			$javascript+="    return new Promise((resolve, reject) => {"
			$javascript+="      spread.save((blob) => {"
			$javascript+="        const reader = new FileReader();"
			$javascript+="        reader.onloadend = () => resolve(reader.result.split(',')[1]);"
			$javascript+="        reader.onerror = reject;"
			$javascript+="        reader.readAsDataURL(blob);"
			$javascript+="      });"
			$javascript+="    });"
			$javascript+="  })();"
			$javascript+="  $4d.onVpExport(base64);"
			$javascript+="})();"
			
	End case 
	
	$status:=WA Evaluate JavaScript:C1029(*; This:C1470.vpAreaName; $javascript)
	
Function onCloseBox($event : Object)
	
	CANCEL:C270
	
Function onUnload($event : Object)
	
Function onVpReady($event : Object)
	
	OBJECT SET ENABLED:C1123(*; "@"; True:C214)
	
Function onVpRangeChanged($event : Object)