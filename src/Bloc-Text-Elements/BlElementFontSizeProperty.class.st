Class {
	#name : #BlElementFontSizeProperty,
	#superclass : #BlElementProperty,
	#instVars : [
		'fontSize'
	],
	#category : #'Bloc-Text-Elements'
}

{ #category : #defaults }
BlElementFontSizeProperty class >> default [
	^ self new fontSize: self defaultFontSize
]

{ #category : #defaults }
BlElementFontSizeProperty class >> defaultFontSize [
	^ BlValueWithUnit pt: BlFont defaultFontSize
]

{ #category : #comparing }
BlElementFontSizeProperty >> = anObject [
	"Answer whether the receiver and anObject represent the same object."

	self == anObject
		ifTrue: [ ^ true ].
	self class = anObject class
		ifFalse: [ ^ false ].
	^ fontSize = anObject fontSize
]

{ #category : #'api - property' }
BlElementFontSizeProperty >> applyOnElement: anElement [
	(anElement respondsTo: #fontSizeProperty:)
		ifTrue: [ ^ anElement fontSizeProperty: self ].
	[ anElement defaultFontSize: self fontSize value ]
		onDNU: #defaultFontSize:
		do: [ :ex |  ]
]

{ #category : #converting }
BlElementFontSizeProperty >> asDefaultFontSizeAttribute [
	| aSize |
	aSize := self fontSize value.
	^ self isRelativeToDefault
		ifTrue: [ BlFontSizeDefaultScaleAttribute scale: aSize / BlFont defaultFontSize ]
		ifFalse: [ BlFontSizeDefaultAttribute size: aSize ]
]

{ #category : #testing }
BlElementFontSizeProperty >> canPropagateToChildren [
	^ true
]

{ #category : #'api - property' }
BlElementFontSizeProperty >> cleanUpOnElement: anElement [
	BlDefaultRelativeFontSizeProperty default applyOnElement: anElement
]

{ #category : #accessing }
BlElementFontSizeProperty >> fontSize [
	<return: #BlValueWithUnit>

	^ fontSize
]

{ #category : #accessing }
BlElementFontSizeProperty >> fontSize: aBlElementPropertyLength [
	fontSize := aBlElementPropertyLength isNumber
		ifTrue: [ BlValueWithUnit pt: aBlElementPropertyLength ]
		ifFalse: [ aBlElementPropertyLength ]
]

{ #category : #private }
BlElementFontSizeProperty >> fontSizePropertyIn: aProperties [
	^ aProperties
		propertyAt: self type
		ifFound: [ :aProperty | aProperty ]
		ifNone: [ BlDefaultRelativeFontSizeProperty default ]
]

{ #category : #comparing }
BlElementFontSizeProperty >> hash [
	"Answer an integer value that is related to the identity of the receiver."

	^ fontSize hash
]

{ #category : #testing }
BlElementFontSizeProperty >> isRelativeToDefault [
	^ false
]

{ #category : #'api - property' }
BlElementFontSizeProperty >> resolveWithParentProperties: theParentProperties orGlobal: theGlobalProperties [
	| aUnit aParent aGlobal aSize aRelative |
	aUnit := self fontSize unit.
	aParent := [ self fontSizePropertyIn: theParentProperties ].
	aGlobal := [ self fontSizePropertyIn: theGlobalProperties ].
	aSize := aUnit
			resolveLengthForValue: [ self fontSize value ]
			parent: [ aParent value fontSize value ]
			global: [ aGlobal value fontSize value ].
	aRelative := aUnit = BlUnit pt
			ifTrue: [ self isRelativeToDefault ]
			ifFalse: [ (aUnit = BlUnit rem ifTrue: [ aGlobal value ] ifFalse: [ aParent value ])
					isRelativeToDefault ].
	^ (aRelative
		ifTrue: [ BlDefaultRelativeFontSizeProperty ]
		ifFalse: [ BlElementFontSizeProperty ]) new
		fontSize: (BlValueWithUnit pt: aSize)
]
