Class {
	#name : #BlFont,
	#superclass : #Object,
	#traits : 'TBlFontDescriptor + TBlFont',
	#classTraits : 'TBlFontDescriptor classTrait + TBlFont classTrait',
	#category : #'Bloc-Text-Font'
}

{ #category : #defaults }
BlFont class >> defaultFamilyName [
	^ 'Helvetica Neue'
]

{ #category : #defaults }
BlFont class >> defaultFontSize [
	"14pt"

	^ 14
]

{ #category : #performing }
BlFont >> applyOnText: aBlText [
	aBlText
		fontName: self familyName;
		fontSize: self fontSize value;
		weight: self fontWeight value;
		perform: self fontSlant name
]

{ #category : #theme }
BlFont >> blocResolveFontForTheme: aTheme [
	^ self
]

{ #category : #theme }
BlFont >> blocResolveForTheme: aTheme [
	^ self
]

{ #category : #accessing }
BlFont >> fontPropertiesTarget [
	<return: #TBlFont>

	^ self
]

{ #category : #'as yet unclassified' }
BlFont >> gtDisplayOn: aStream [
	aStream
		nextPutAll: self familyName;
		nextPutAll: ', ';
		print: self fontSize;
		nextPutAll: ' (weight: ';
		nextPutAll: self fontWeight name;
		nextPutAll: ', slant: ';
		nextPutAll: self fontSlant name;
		nextPutAll: ', stretch: ';
		nextPutAll: self fontStretch name;
		nextPut: $)
]

{ #category : #initialization }
BlFont >> initialize [
	super initialize.
	
	self familyName: self class defaultFamilyName.
	self fontSize: self class defaultFontSize.
	self slantReset.
	self stretchReset.
	self weightReset.
]
