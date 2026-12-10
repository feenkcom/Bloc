Class {
	#name : #BaselineOfBlocMorphic,
	#superclass : #BaselineOf,
	#category : #BaselineOfBlocMorphic
}

{ #category : #baseline }
BaselineOfBlocMorphic >> baseline: spec [
	<baseline>
	spec for: #'common' do: [
		spec
			baseline: 'Bloc' with: [
				spec repository: 'github://feenkcom/Bloc:v0.9.154/src' ].

		spec package: 'BlocHost-Morphic' with: [
			spec requires: #(#Bloc) ].
	]
]
