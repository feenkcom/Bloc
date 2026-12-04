Class {
	#name : #BlThemeableNumber,
	#superclass : #Object,
	#instVars : [
		'number',
		'source',
		'theme',
		'themeGeneration'
	],
	#category : #'Bloc-Core-Theme'
}

{ #category : #'instance creation' }
BlThemeableNumber class >> number: aNumber source: aSourceBlock forTheme: aTheme [
	^ self new
		initializeNumber: aNumber
			source: aSourceBlock
			forTheme: aTheme;
		yourself
]

{ #category : #resolving }
BlThemeableNumber >> blocResolveForTheme: aTheme [
	(source isNil or: [ aTheme isNil ]) ifTrue: [ ^ self ].
	(aTheme == theme and: [ aTheme generation = themeGeneration ])
		ifTrue: [ ^ self ].
	^ (source value: aTheme) ifNil: [ self ]
]

{ #category : #resolving }
BlThemeableNumber >> blocResolveNumberForTheme: aTheme [
	| aResolvedNumber |
	aResolvedNumber := self blocResolveForTheme: aTheme.
	^ aResolvedNumber == self
		ifTrue: [ self rawNumber ]
		ifFalse: [ aResolvedNumber blocResolveNumberForTheme: aTheme ]
]

{ #category : #initialization }
BlThemeableNumber >> initializeNumber: aNumber source: aSourceBlock forTheme: aTheme [
	number := aNumber.
	source := aSourceBlock.
	theme := aTheme.
	themeGeneration := aTheme generation
]

{ #category : #accessing }
BlThemeableNumber >> rawNumber [
	^ number
]
