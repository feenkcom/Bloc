Class {
	#name : #BlThemeableFont,
	#superclass : #Object,
	#instVars : [
		'fontFamily',
		'fontSize',
		'theme',
		'themeGeneration',
		'source',
		'font'
	],
	#category : #'Bloc-Text-Font'
}

{ #category : #'instance creation' }
BlThemeableFont class >> font: aFont [
	^ self new initializeFont: (aFont blocResolveFontForTheme: nil)
]

{ #category : #'instance creation' }
BlThemeableFont class >> font: aFont source: aBlock forTheme: aTheme [
	^ (self font: aFont) initializeSource: aBlock forTheme: aTheme
]

{ #category : #'instance creation' }
BlThemeableFont class >> fontFamily: aString fontSize: aNumber [
	^ self new initializeFontFamily: aString fontSize: aNumber
]

{ #category : #resolving }
BlThemeableFont >> blocResolveFontForTheme: aTheme [
	| aResolvedFont |
	aResolvedFont := self blocResolveForTheme: aTheme.
	^ aResolvedFont == self
		ifTrue: [ self rawFont ]
		ifFalse: [ aResolvedFont blocResolveFontForTheme: aTheme ]
]

{ #category : #resolving }
BlThemeableFont >> blocResolveForTheme: aTheme [
	(source isNil or: [ aTheme isNil ]) ifTrue: [ ^ self ].
	(aTheme == theme and: [ aTheme generation = themeGeneration ])
		ifTrue: [ ^ self ].
	^ (source value: aTheme) ifNil: [ self ]
]

{ #category : #accessing }
BlThemeableFont >> fontFamily [
	^ self rawFont familyName
]

{ #category : #accessing }
BlThemeableFont >> fontSize [
	^ self rawFont fontSize value
]

{ #category : #initialization }
BlThemeableFont >> initializeFont: aBlFont [
	self assert: [ aBlFont isKindOf: BlFont ].
	font := aBlFont
]

{ #category : #initialization }
BlThemeableFont >> initializeFontFamily: aString fontSize: aNumber [
	self assert: [ aString isString and: [ aString notEmpty ] ].
	self assert: [ aNumber isNumber and: [ aNumber > 0 ] ].
	self
		initializeFont: (BlFont new
				familyName: aString;
				fontSize: aNumber;
				yourself)
]

{ #category : #initialization }
BlThemeableFont >> initializeSource: aBlock forTheme: aTheme [
	source := aBlock.
	theme := aTheme.
	themeGeneration := aTheme generation
]

{ #category : #accessing }
BlThemeableFont >> rawFont [
	^ font
		ifNil: [ font := BlFont new
					familyName: fontFamily;
					fontSize: fontSize;
					yourself ]
]

{ #category : #printing }
BlThemeableFont >> storeOn: aStream [
	aStream
		nextPut: $(;
		nextPutAll: self class name;
		nextPutAll: ' font: ';
		store: self rawFont;
		nextPut: $)
]
