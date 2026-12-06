class InvasionProPlayerPrefsMenu extends MidGamePanel;

var() Automated moSlider sl_GibSize;
var() Automated moSlider sl_GibAmount;
var() Automated moSlider sl_InteractionSize;
var() Automated moCheckBox ch_ShowInteraction;
var() Automated GUIButton b_Save;

function InitComponent(GUIController MyController, GUIComponent MyOwner)
{
	Super.InitComponent(MyController, MyOwner);

	sl_GibSize.Setup(0, 10, false);
	sl_GibAmount.Setup(1, 25, true);
	sl_InteractionSize.Setup(0.5, 2.0, false);
	sl_GibSize.SetComponentValue(class'DorianRPGInvServerSettings'.default.GibSize);
	sl_GibAmount.SetComponentValue(class'DorianRPGInvServerSettings'.default.GibAmount);
	sl_InteractionSize.SetComponentValue(class'DorianRPGInvServerSettings'.default.InteractionScale);
	ch_ShowInteraction.Checked(class'DorianRPGInvServerSettings'.default.bShowInteractionElements);
}

function bool SaveClicked(GUIComponent Sender)
{
	class'DorianRPGInvServerSettings'.default.GibSize = float(sl_GibSize.GetComponentValue());
	class'DorianRPGInvServerSettings'.default.GibAmount = int(sl_GibAmount.GetComponentValue());
	class'DorianRPGInvServerSettings'.default.InteractionScale = float(sl_InteractionSize.GetComponentValue());
	class'DorianRPGInvServerSettings'.default.bShowInteractionElements = ch_ShowInteraction.IsChecked();
	class'DorianRPGInvServerSettings'.static.StaticSaveConfig();
	return true;
}


defaultproperties
{
     Begin Object Class=moSlider Name=GibSizeSlider
         MaxValue=10.000000
         SliderCaptionStyleName="TextLabel"
         Caption="Gib Size Multiplier:"
         OnCreateComponent=GibSizeSlider.InternalOnCreateComponent
         Hint="Scales monster gibs from 0x to 10x. Client only."
         WinTop=0.200000
         WinLeft=0.100000
         WinWidth=0.800000
         WinHeight=0.060000
         TabOrder=1
         bBoundToParent=True
         bScaleToParent=True
     End Object
     sl_GibSize=moSlider'InvasionProv1_7modV1.InvasionProPlayerPrefsMenu.GibSizeSlider'

     Begin Object Class=moSlider Name=GibAmountSlider
         MaxValue=25.000000
         SliderCaptionStyleName="TextLabel"
         Caption="Gib Amount Multiplier:"
         OnCreateComponent=GibAmountSlider.InternalOnCreateComponent
         Hint="Multiplies the number of monster gibs from 1x to 25x. Client only."
         WinTop=0.320000
         WinLeft=0.100000
         WinWidth=0.800000
         WinHeight=0.060000
         TabOrder=2
         bBoundToParent=True
         bScaleToParent=True
     End Object
     sl_GibAmount=moSlider'InvasionProv1_7modV1.InvasionProPlayerPrefsMenu.GibAmountSlider'

     Begin Object Class=moSlider Name=InteractionSizeSlider
         MaxValue=2.000000
         MinValue=0.500000
         SliderCaptionStyleName="TextLabel"
         Caption="Interaction Text/Bar Size:"
         OnCreateComponent=InteractionSizeSlider.InternalOnCreateComponent
         Hint="Scales the monster and teammate health bars and text from 0.5x to 2x. Client only."
         WinTop=0.440000
         WinLeft=0.100000
         WinWidth=0.800000
         WinHeight=0.060000
         TabOrder=3
         bBoundToParent=True
         bScaleToParent=True
     End Object
     sl_InteractionSize=moSlider'InvasionProv1_7modV1.InvasionProPlayerPrefsMenu.InteractionSizeSlider'

     Begin Object Class=moCheckBox Name=ShowInteractionCheck
         Caption="Show Interaction Text, Bars and Damage Numbers:"
         Hint="Turns the TitanRPG monster and teammate text and bars, and the damage numbers, on or off. Client only."
         WinTop=0.560000
         WinLeft=0.100000
         WinWidth=0.800000
         WinHeight=0.060000
         TabOrder=4
         bBoundToParent=True
         bScaleToParent=True
     End Object
     ch_ShowInteraction=moCheckBox'InvasionProv1_7modV1.InvasionProPlayerPrefsMenu.ShowInteractionCheck'

     Begin Object Class=GUIButton Name=SaveButton
         Caption="Save"
         Hint="Click this button to save your player preferences. Interaction changes apply within a couple of seconds."
         StyleName="SquareButton"
         WinTop=0.880000
         WinLeft=0.760000
         WinWidth=0.200000
         WinHeight=0.050000
         TabOrder=8
         OnClick=InvasionProPlayerPrefsMenu.SaveClicked
     End Object
     b_Save=GUIButton'InvasionProv1_7modV1.InvasionProPlayerPrefsMenu.SaveButton'
}
