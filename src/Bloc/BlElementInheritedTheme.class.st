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
	| currentTheme cachedTheme |
	currentTheme := BlTheme default.
	cachedTheme := uniqueInstance.
	(cachedTheme isNotNil and: [ cachedTheme theme == currentTheme ])
		ifTrue: [ ^ cachedTheme ].
	^ uniqueInstance := self new theme: currentTheme
]

{ #category : #converting }
BlElementInheritedTheme >> asInheritedTheme [
	^ self
]
