Class {
	#name : #BlDefaultRelativeFontSizeProperty,
	#superclass : #BlElementFontSizeProperty,
	#category : #'Bloc-Text-Elements'
}

{ #category : #testing }
BlDefaultRelativeFontSizeProperty >> isRelativeToDefault [
	^ true
]

{ #category : #accessing }
BlDefaultRelativeFontSizeProperty >> type [
	^ BlElementFontSizeProperty
]
