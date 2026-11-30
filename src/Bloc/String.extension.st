Extension { #name : #String }

{ #category : #'*Bloc' }
String >> asBlocElementId [
	<return: #BlElementId>

	^ self asSymbol asBlocElementId
]

{ #category : #'*Bloc' }
String >> gtCharIndexAtByteOffset: anOffset [
	^ self subclassResponsibility
]
