Class {
	#name : #BlGradientPaint,
	#superclass : #BlPaint,
	#instVars : [
		'stops'
	],
	#category : #'Bloc-Paint'
}

{ #category : #theme }
BlGradientPaint >> blocResolveForTheme: aTheme [
	| resolvedStops |
	self stops ifNil: [ ^ self ].
	resolvedStops := self stops
			collect: [ :aStop | aStop key -> (aStop value blocResolveForTheme: aTheme) ].
	resolvedStops = self stops ifTrue: [ ^ self ].
	^ self copy
		stops: resolvedStops;
		yourself
]

{ #category : #initialization }
BlGradientPaint >> from: aStartColor to: anEndColor [
	"A convenience method to create a gradient consisting out of 2 colors"
	
	self stops: { 
		0 -> aStartColor.
		1 -> anEndColor
	}
]

{ #category : #accessing }
BlGradientPaint >> stops [
	^ stops
]

{ #category : #accessing }
BlGradientPaint >> stops: anArray [
	stops := anArray
]
