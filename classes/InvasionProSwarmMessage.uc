class InvasionProSwarmMessage extends LocalMessage;

#exec AUDIO IMPORT NAME="SwarmAttacking2" FILE="..\InvasionProv1_7modV1\Sounds\SwarmAttacking_2.wav" GROUP="Swarm"
#exec AUDIO IMPORT NAME="SwarmAttacking3" FILE="..\InvasionProv1_7modV1\Sounds\SwarmAttacking_3.wav" GROUP="Swarm"
#exec AUDIO IMPORT NAME="SwarmAttacking4" FILE="..\InvasionProv1_7modV1\Sounds\SwarmAttacking_4.wav" GROUP="Swarm"

static function string GetString(optional int Switch, optional PlayerReplicationInfo RelatedPRI_1, optional PlayerReplicationInfo RelatedPRI_2, optional Object OptionalObject)
{
	return "SWARM ATTACKING!";
}

static function ClientReceive( PlayerController P, optional int Switch, optional PlayerReplicationInfo RelatedPRI_1, optional PlayerReplicationInfo RelatedPRI_2, optional Object OptionalObject )
{
	local Sound SwarmSound;

	Super.ClientReceive(P, Switch, RelatedPRI_1, RelatedPRI_2, OptionalObject);

	if(P == None)
		return;

	if(Switch == 0)
		SwarmSound = Sound'InvasionProv1_7modV1.Swarm.SwarmAttacking2';
	else if(Switch == 1)
		SwarmSound = Sound'InvasionProv1_7modV1.Swarm.SwarmAttacking3';
	else
		SwarmSound = Sound'InvasionProv1_7modV1.Swarm.SwarmAttacking4';

	//same playback as InvasionProLastManMessage so the swarm sound is as loud
	if(P.ViewTarget != None)
		P.ViewTarget.PlaySound(SwarmSound, SLOT_None, 384.0,,,,false);
}

defaultproperties
{
	bIsSpecial=True
	bFadeMessage=True
	bIsConsoleMessage=False
	Lifetime=5
	DrawColor=(R=255,G=0,B=0,A=255)
	DrawPivot=DP_MiddleMiddle
	PosX=0.500000
	StackMode=SM_Down
	PosY=0.220000
	FontSize=0
}
