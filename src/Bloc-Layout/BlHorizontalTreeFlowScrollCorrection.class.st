Class {
	#name : #BlHorizontalTreeFlowScrollCorrection,
	#superclass : #BlNumberTransition,
	#instVars : [
		'hasAppliedFrame',
		'startOffset'
	],
	#category : #'Bloc-Layout-Tree-Flow'
}

{ #category : #accessing }
BlHorizontalTreeFlowScrollCorrection >> hasAppliedFrame [
	^ hasAppliedFrame == true
]

{ #category : #accessing }
BlHorizontalTreeFlowScrollCorrection >> horizontalTreeFlowScrollCorrection [
	^ self
]

{ #category : #initialization }
BlHorizontalTreeFlowScrollCorrection >> initialize [
	super initialize.
	self
		from: 0;
		to: 1;
		duration: 300 milliSeconds;
		easing: BlQuinticInterpolator default
]

{ #category : #accessing }
BlHorizontalTreeFlowScrollCorrection >> markFrameApplied [
	hasAppliedFrame := true
]

{ #category : #accessing }
BlHorizontalTreeFlowScrollCorrection >> startOffset: anOffset [
	startOffset := anOffset
]

{ #category : #accessing }
BlHorizontalTreeFlowScrollCorrection >> translationForOffset: aTargetOffset [
	^ (aTargetOffset - startOffset) * (1 - (self computeDelta: self progress))
]
