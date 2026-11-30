Class {
	#name : #BaselineOfBlocMorphic,
	#superclass : #BaselineOf,
	#classVars : [
		''
	],
	#category : #BaselineOfBlocMorphic
}

{ #category : #baseline }
BaselineOfBlocMorphic >> baseline: spec [
	<baseline>
	spec
		for: #common
		do: [ spec
				baseline: 'Bloc'
				with: [ spec repository: 'github://feenkcom/Bloc:main/src' ].

			spec package: #'BlocHost-Morphic' with: [ spec requires: #(#Bloc) ] ]
]
