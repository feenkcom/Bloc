"
I show how {{gtClass:TAsyncAssertable}} signals failures.
"
Class {
	#name : #TAsyncAssertableExamples,
	#superclass : #Object,
	#traits : 'TAsyncAssertable',
	#classTraits : 'TAsyncAssertable classTrait',
	#category : #'Bloc-Examples-Futures'
}

{ #category : #examples }
TAsyncAssertableExamples >> failingDeny [
	<gtExample>
	<return: #TestFailure>
	| aFailure |
	aFailure := [ self deny: true description: 'denied' ]
			on: TestResult failure
			do: [ :ex | ex ].
	self assert: aFailure messageText equals: 'denied'.
	^ aFailure
]

{ #category : #examples }
TAsyncAssertableExamples >> failingEquals [
	<gtExample>
	<return: #TestFailure>
	| aFailure |
	aFailure := [ self assert: 1 equals: 2 ]
			on: TestResult failure
			do: [ :ex | ex ].
	self assert: aFailure messageText equals: 'Got 1 instead of 2.'.
	^ aFailure
]

{ #category : #examples }
TAsyncAssertableExamples >> failingIdentical [
	<gtExample>
	<return: #TestFailure>
	| aFailure |
	aFailure := [ self assert: 'a' copy identicalTo: 'a' ]
			on: TestResult failure
			do: [ :ex | ex ].
	self assert: aFailure messageText equals: '''a'' is not identical to ''a''.'.
	^ aFailure
]

{ #category : #examples }
TAsyncAssertableExamples >> passingAssertions [
	<gtExample>
	<return: #TAsyncAssertableExamples>
	self assert: 1 + 1 equals: 2.
	self assert: #a identicalTo: #a.
	self deny: false.
	self assert: true description: 'ok'.
	self deny: false description: 'ok'.
	^ self
]
