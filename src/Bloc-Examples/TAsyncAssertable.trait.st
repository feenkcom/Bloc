"
I am a minimal local copy of {{gtClass:TAssertable}}. I provide only the assertions used by the async examples (for example {{gtClass:TaskAtQueueExamples}}), so that they do not depend on the package of {{gtClass:TAssertable}}. I keep the selectors and the failure signalling of {{gtClass:TAssertable}}.
"
Trait {
	#name : #TAsyncAssertable,
	#category : #'Bloc-Examples-Futures'
}

{ #category : #asserting }
TAsyncAssertable >> assert: aBooleanOrBlock description: aStringOrBlock [
	aBooleanOrBlock value
		ifFalse: [ TestResult failure signal: aStringOrBlock value ]
]

{ #category : #asserting }
TAsyncAssertable >> assert: actual equals: expected [
	^ self
		assert: actual = expected
		description: [ self comparingStringBetween: actual and: expected ]
]

{ #category : #asserting }
TAsyncAssertable >> assert: actual identicalTo: expected [
	^ self
		assert: expected == actual
		description: [ self comparingIdentityStringBetween: actual and: expected ]
]

{ #category : #private }
TAsyncAssertable >> comparingIdentityStringBetween: actual and: expected [
	^ String
		streamContents: [ :stream | 
			stream
				print: actual;
				nextPutAll: ' is not identical to ';
				print: expected;
				nextPut: $. ]
]

{ #category : #private }
TAsyncAssertable >> comparingStringBetween: actual and: expected [
	^ String
		streamContents: [ :stream | 
			stream
				nextPutAll: 'Got ';
				print: actual;
				nextPutAll: ' instead of ';
				print: expected;
				nextPut: $. ]
]

{ #category : #asserting }
TAsyncAssertable >> deny: aBooleanOrBlock [
	self assert: aBooleanOrBlock value not
]

{ #category : #asserting }
TAsyncAssertable >> deny: aBooleanOrBlock description: aStringOrBlock [
	self assert: aBooleanOrBlock value not description: aStringOrBlock
]
