//%attributes = {"invisible":true,"preemptive":"incapable"}
#DECLARE($data : Text)

var $blob : 4D:C1709.Blob
BASE64 DECODE:C896($data; $blob)

TRACE:C157

BLOB TO DOCUMENT:C526(System folder:C487(Desktop:K41:16)+"test.sjs"; $blob)