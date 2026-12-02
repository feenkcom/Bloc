Class {
	#name : #BlFontSizeDefaultScaleAttribute,
	#superclass : #BlFontSizeDefaultAttribute,
	#category : #'Bloc-Text-Text-Attributes'
}

{ #category : #'instance creation' }
BlFontSizeDefaultScaleAttribute class >> scale: aNumber [
	^ self size: (BlValueWithUnit rem: aNumber)
]

{ #category : #applying }
BlFontSizeDefaultScaleAttribute >> applyOnFontAndStyleBuilder: aBuilder [
	aBuilder defaultFontSizeScale: self size value
]

{ #category : #converting }
BlFontSizeDefaultScaleAttribute >> asGtRemotePhlowTextAttribute [
	^ (BlFontSizeDefaultAttribute size: self size value * BlFont defaultFontSize)
		asGtRemotePhlowTextAttribute
]

{ #category : #accessing }
BlFontSizeDefaultScaleAttribute >> type [
	^ BlFontSizeDefaultAttribute
]
