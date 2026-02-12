#NoEnv
#Persistent
#SingleInstance Ignore
SendMode Input
SetWorkingDir %A_ScriptDir%
SetKeyDelay 0
SetWinDelay 0
SetBatchLines -1
SetControlDelay 0
SetTitleMatchMode, 2

;ACTIVAR NOSAVE: CTRL+T        <^T::
;DESACTIVAR NOSAVE: CTRL+Y    <^Y::
;CERRAR SCRIPT:		CTRL+P		 	<^P::


if not A_IsAdmin
{
	Run *RunAs "%A_ScriptFullPath%",, UseErrorLevel
	if ErrorLevel != 0
	{
	MsgBox, 48, Error, Esta script requiere privilegios de administrador! Por favor ejecute la script con los permisos necesarios.
	}
	ExitApp
}

ToolTip, ACTIVAR NOSAVE: CTRL+T`nDESACTIVAR NOSAVE:CTRL+Y`nCERRAR SCRIPT: CTRL+P, 10, 60

OnExit("AppExit")

<^T::
	RunWait netsh advfirewall firewall add rule name="123456" dir=out action=block remoteip="192.81.241.171" ,,hide
	ToolTip, NO SAVING ENCENDIDO, 10, 10
	Sleep 3000
	ToolTip, NO SAVING ENCENDIDO, 10, 10
return


<^Y::
	RunWait netsh advfirewall firewall delete rule name="123456" ,,hide
	ToolTip, NO SAVING APAGADO, 10, 10
	Sleep 3000
	Tooltip, NO SAVING APAGADO, 10, 10
return

<^P:: 
	RunWait netsh advfirewall firewall delete rule name="123456" ,,hide
	ExitApp
	
AppExit()
{
	RunWait netsh advfirewall firewall delete rule name="123456" ,,hide
}
