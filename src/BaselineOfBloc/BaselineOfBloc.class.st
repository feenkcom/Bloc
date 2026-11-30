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
	#classVars : [
		''
	],
	#category : #BaselineOfBloc
}

{ #category : #baseline }
BaselineOfBloc >> baseline: spec [
	<baseline>
	spec
		for: #common
		do: [ spec
				baseline: 'BeaconCore'
					with: [ spec repository: 'github://feenkcom/beacon-st:main/src' ];
				baseline: 'Telemetry'
					with: [ spec repository: 'github://feenkcom/pharo-telemetry:main/src' ];
				baseline: 'FuturesCore'
					with: [ spec repository: 'github://feenkcom/pharo-futures:main/src' ];
				baseline: 'Fenster'
					with: [ spec repository: 'github://feenkcom/fenster:main/src' ];
				baseline: 'SpartaSkia'
					with: [ spec repository: 'github://feenkcom/Sparta:main/src' ];
				baseline: 'Winit'
					with: [ spec repository: 'github://feenkcom/gtoolkit-glutin:main/src' ].
			spec
				package: #Bloc
					with: [ spec requires: #('BeaconCore' 'Fenster' 'Telemetry' 'FuturesCore') ];
				package: #'Bloc-Animation' with: [ spec requires: #(#Bloc) ];
				package: #'Bloc-Layout' with: [ spec requires: #(#Bloc #'Bloc-Animation') ];
				package: #'Bloc-Text' with: [ spec requires: #(#Bloc) ];
				package: #'Bloc-Text-Rope' with: [ spec requires: #(#Bloc #'Bloc-Text') ];
				package: #'Bloc-Text-Elements'
					with: [ spec requires: #(#Bloc #'Bloc-Text' #'Bloc-Text-Rope') ];
				package: #'BlocHost-Mock' with: [ spec requires: #(#Bloc) ];
				package: #'Bloc-Tests' with: [ spec requires: #(#Bloc #'BlocHost-Mock') ];
				package: #'BlocHost-Glutin'
					with: [ spec requires: #(#Bloc 'Fenster' 'Winit') ];
				package: #'Bloc-Compositor' with: [ spec requires: #(#Bloc 'SpartaSkia') ];
				package: #'Bloc-Sparta'
					with: [ spec
							requires: #('SpartaSkia' #Bloc #'Bloc-Text' #'Bloc-Text-Elements' #'Bloc-Compositor') ];
				package: #'Bloc-Exporter' with: [ spec requires: #(#Bloc #'Bloc-Sparta') ];
				package: #'Bloc-DevTool'
					with: [ spec requires: #(#Bloc #'Bloc-Layout' #'Bloc-Text-Elements' #'Bloc-Text-Rope') ];
				package: #'Bloc-Scripter'
					with: [ spec requires: #(#Bloc #'Bloc-Layout' #'Bloc-Exporter' #'BlocHost-Mock') ] ]
]
