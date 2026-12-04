Class {
	#name : #BlElementInheritedTheme,
	#superclass : #BlElementTheme,
	#classInstVars : [
		'uniqueInstance'
	],
	#category : #'Bloc-Core-Theme'
}

{ #category : #accessing }
BlElementInheritedTheme class >> default [
	(uniqueInstance isNil or: [uniqueInstance theme ~~ BlTheme default])
		ifTrue: [uniqueInstance := self new theme: BlTheme default].
	^uniqueInstance
]

{ #category : #converting }
BlElementInheritedTheme >> asInheritedTheme [
	^ self
]
