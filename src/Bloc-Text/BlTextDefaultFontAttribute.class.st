Class {
	#name : #BlTextDefaultFontAttribute,
	#superclass : #BlTextAttribute,
	#instVars : [
		'font'
	],
	#category : #'Bloc-Text-Text-Attributes'
}

{ #category : #'instance creation' }
BlTextDefaultFontAttribute class >> font: aFont [
	^ self new
		font: aFont;
		yourself
]

{ #category : #applying }
BlTextDefaultFontAttribute >> applyOnFontAndStyleBuilder: aBuilder [
	self applyOnFontAndStyleBuilder: aBuilder theme: nil
]

{ #category : #applying }
BlTextDefaultFontAttribute >> applyOnFontAndStyleBuilder: aBuilder theme: aTheme [
	aBuilder defaultFont: (font blocResolveFontForTheme: aTheme)
]

{ #category : #comparing }
BlTextDefaultFontAttribute >> equals: anAttribute [
	^ font = anAttribute font
]

{ #category : #accessing }
BlTextDefaultFontAttribute >> font [
	^ font
]

{ #category : #accessing }
BlTextDefaultFontAttribute >> font: aFont [
	self
		assert: [ font isNil ]
		description: [ 'I am immutable and can not be modified' ].
	font := aFont copy
]

{ #category : #comparing }
BlTextDefaultFontAttribute >> hash [
	^ super hash bitXor: font hash
]

{ #category : #printing }
BlTextDefaultFontAttribute >> storeOn: aStream [
	aStream
		parenthesize: [ super storeOn: aStream.
			aStream
				space;
				nextPutAll: 'font: ';
				store: font ]
]
