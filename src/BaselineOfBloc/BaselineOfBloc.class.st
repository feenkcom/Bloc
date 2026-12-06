"
# Bloc

Bloc is a graphical framework that is drawing agnostic. The concrete drawing is achieved through the binding to the Sparta canvas. See {{gtClass:BaselineOfSparta}} for more details.

The central concept is {{gtClass:BlElement}}.

## Organization

The packages of Bloc are organized as follows. The visualization also shows the depended projects in gray: {{gtClass:BaselineOfBloc|show=#gtPackagesMapFor:|expanded=true}}

## Tutorial

You can learn Bloc following a memory game tutorial: [00-memory-game.pillar](fileLocator://gtResource/feenkcom/Bloc/doc/tutorial-memory-game/00-memory-game.pillar).


"
Class {
	#name : #BaselineOfBloc,
	#superclass : #BaselineOf,
	#category : #BaselineOfBloc
}

{ #category : #baseline }
BaselineOfBloc >> baseline: spec [
	<baseline>
	spec for: #'common' do: [
		spec
			baseline: 'BeaconCore' with: [
				spec repository: 'github://feenkcom/beacon-st:v0.5.129/src' ].
		spec
			baseline: 'Telemetry' with: [
				spec repository: 'github://feenkcom/pharo-telemetry:v0.7.87/src' ].
		spec
			baseline: 'FuturesCore' with: [
				spec repository: 'github://feenkcom/pharo-futures:v0.6.173/src' ].
		spec
			baseline: 'Fenster' with: [
				spec repository: 'github://feenkcom/fenster:v0.8.25/src' ].
		spec
			baseline: 'SpartaSkia' with: [
				spec repository: 'github://feenkcom/Sparta:v0.8.251/src' ].
		spec
			baseline: 'Winit' with: [
				spec repository: 'github://feenkcom/gtoolkit-glutin:v0.8.170/src' ].

		spec package: 'Bloc' with: [
			spec requires: #(#BeaconCore #Fenster #Telemetry #FuturesCore) ].
		spec package: 'Bloc-Animation' with: [
			spec requires: #(#Bloc) ].
		spec package: 'Bloc-Layout' with: [
			spec requires: #(#Bloc #'Bloc-Animation') ].
		spec package: 'Bloc-Text' with: [
			spec requires: #(#Bloc) ].
		spec package: 'Bloc-Text-Rope' with: [
			spec requires: #(#Bloc #'Bloc-Text') ].
		spec package: 'Bloc-Text-Elements' with: [
			spec requires: #(#Bloc #'Bloc-Text' #'Bloc-Text-Rope') ].
		spec package: 'BlocHost-Mock' with: [
			spec requires: #(#Bloc) ].
		spec package: 'Bloc-Tests' with: [
			spec requires: #(#Bloc #'BlocHost-Mock') ].
		spec package: 'BlocHost-Glutin' with: [
			spec requires: #(#Bloc #Fenster #Winit) ].
		spec package: 'Bloc-Compositor' with: [
			spec requires: #(#Bloc #SpartaSkia) ].
		spec package: 'Bloc-Sparta' with: [
			spec requires: #(#SpartaSkia #Bloc #'Bloc-Text' #'Bloc-Text-Elements' #'Bloc-Compositor') ].
		spec package: 'Bloc-Exporter' with: [
			spec requires: #(#Bloc #'Bloc-Sparta') ].
		spec package: 'Bloc-DevTool' with: [
			spec requires: #(#Bloc #'Bloc-Layout' #'Bloc-Text-Elements' #'Bloc-Text-Rope') ].
		spec package: 'Bloc-Scripter' with: [
			spec requires: #(#Bloc #'Bloc-Layout' #'Bloc-Exporter' #'BlocHost-Mock') ].
	]
]
