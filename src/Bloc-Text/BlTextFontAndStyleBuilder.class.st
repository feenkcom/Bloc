Class {
	#name : #BlTextFontAndStyleBuilder,
	#superclass : #Object,
	#traits : 'TBlFontDescriptor + TBlFont',
	#classTraits : 'TBlFontDescriptor classTrait + TBlFont classTrait',
	#instVars : [
		'color',
		'decoration',
		'defaultFontSize',
		'defaultFontFamilyName',
		'background',
		'defaultFont',
		'defaultFontSizeScale'
	],
	#category : #'Bloc-Text-Text-Support'
}

{ #category : #'text - style' }
BlTextFontAndStyleBuilder >> background [
	<return: #Color>

	^ background
]

{ #category : #'text - style' }
BlTextFontAndStyleBuilder >> background: aColor [
	background := aColor
]

{ #category : #'text - style' }
BlTextFontAndStyleBuilder >> color [
	<return: #Color>

	^ color
]

{ #category : #'text - style' }
BlTextFontAndStyleBuilder >> color: aColor [
	color := aColor
]

{ #category : #'text - style' }
BlTextFontAndStyleBuilder >> decoration [
	<return: #BlTextDecoration>

	^ decoration
]

{ #category : #'text - style' }
BlTextFontAndStyleBuilder >> decoration: aBlTextDecoration [
	decoration := aBlTextDecoration
]

{ #category : #'font - name' }
BlTextFontAndStyleBuilder >> defaultFamilyName: aString [
	defaultFontFamilyName := aString
]

{ #category : #accessing }
BlTextFontAndStyleBuilder >> defaultFont: aFont [
	defaultFont := aFont
]

{ #category : #'font - size' }
BlTextFontAndStyleBuilder >> defaultFontSizePt: aNumber [
	self
		assert: [ aNumber isNumber ]
		description: [ 'Must be a number' ].

	defaultFontSize := aNumber
]

{ #category : #accessing }
BlTextFontAndStyleBuilder >> defaultFontSizeScale: aNumber [
	defaultFontSizeScale := aNumber
]

{ #category : #accessing }
BlTextFontAndStyleBuilder >> font [
	| aFont |
	
	aFont := BlFont new.
	
	self hasCustomFamilyName
		ifTrue: [ aFont familyName: self resolvedFontFamilyName ].
	self hasCustomFontSize
		ifTrue: [ aFont fontSize: self resolvedFontSize ].
	self hasCustomFontSlant
		ifTrue: [ aFont fontSlant: self fontSlant ].
	self hasCustomFontStretch
		ifTrue: [ aFont fontStretch: self fontStretch ].
	self hasCustomFontWeight
		ifTrue: [ aFont fontWeight: self fontWeight ].

	^ aFont
]

{ #category : #accessing }
BlTextFontAndStyleBuilder >> fontPropertiesTarget [
	<return: #TBlFont>

	^ self
]

{ #category : #private }
BlTextFontAndStyleBuilder >> fontSizeValueOf: aSize relativeTo: aBaseSize [
	^ aSize unit
		resolveLengthForValue: aSize value
		parent: aBaseSize
		global: aBaseSize
]

{ #category : #testing }
BlTextFontAndStyleBuilder >> hasCustomBackground [
	^ background notNil
]

{ #category : #testing }
BlTextFontAndStyleBuilder >> hasCustomColor [
	^ color notNil
]

{ #category : #testing }
BlTextFontAndStyleBuilder >> hasCustomDecoration [
	^ decoration notNil
]

{ #category : #testing }
BlTextFontAndStyleBuilder >> hasCustomFamilyName [
	^ self resolvedFontFamilyName notNil
]

{ #category : #testing }
BlTextFontAndStyleBuilder >> hasCustomFontSize [
	^ fontSize notNil
		or: [ defaultFontSize notNil
				or: [ defaultFontSizeScale notNil or: [ defaultFont notNil ] ] ]
]

{ #category : #testing }
BlTextFontAndStyleBuilder >> hasCustomFontSlant [
	^ self fontSlant notNil
]

{ #category : #testing }
BlTextFontAndStyleBuilder >> hasCustomFontStretch [
	^ self fontStretch notNil
]

{ #category : #testing }
BlTextFontAndStyleBuilder >> hasCustomFontStyle [
	^ self hasCustomFontSlant or: [ self hasCustomFontStretch or: [ self hasCustomFontWeight ] ]
]

{ #category : #testing }
BlTextFontAndStyleBuilder >> hasCustomFontWeight [
	^ self fontWeight notNil
]

{ #category : #initialization }
BlTextFontAndStyleBuilder >> initialize [
	super initialize
]

{ #category : #'private - accessing' }
BlTextFontAndStyleBuilder >> privateFontSlant [
	^ fontSlant ifNil: [ defaultFont ifNotNil: [ :v | v fontSlant ] ]
]

{ #category : #'private - accessing' }
BlTextFontAndStyleBuilder >> privateFontStretch [
	^ fontStretch ifNil: [ defaultFont ifNotNil: [ :v | v fontStretch ] ]
]

{ #category : #'private - accessing' }
BlTextFontAndStyleBuilder >> privateFontWeight [
	^ fontWeight ifNil: [ defaultFont ifNotNil: [ :v | v fontWeight ] ]
]

{ #category : #private }
BlTextFontAndStyleBuilder >> resolvedDefaultFontSize [
	| aBaseSize |
	defaultFontSize ifNotNil: [ ^ defaultFontSize ].
	aBaseSize := defaultFont
			ifNotNil: [ self fontSizeValueOf: defaultFont fontSize relativeTo: BlFont defaultFontSize ].
	^ defaultFontSizeScale
		ifNil: [ aBaseSize ]
		ifNotNil: [ :aScale | (aBaseSize ifNil: [ BlFont defaultFontSize ]) * aScale ]
]

{ #category : #'font - name' }
BlTextFontAndStyleBuilder >> resolvedFontFamilyName [
	<return: #String>
	^ self familyName
		ifNil: [ defaultFontFamilyName ifNil: [ defaultFont ifNotNil: [ :v | v familyName ] ] ]
]

{ #category : #'font - size' }
BlTextFontAndStyleBuilder >> resolvedFontSize [
	<return: #BlValueWithUnit>
	| aDefaultSize |
	aDefaultSize := self resolvedDefaultFontSize.
	^ BlValueWithUnit
		pt: (fontSize
				ifNil: [ aDefaultSize ]
				ifNotNil: [ :aSize | 
					self
						fontSizeValueOf: aSize
						relativeTo: (aDefaultSize ifNil: [ BlFont defaultFontSize ]) ])
]
