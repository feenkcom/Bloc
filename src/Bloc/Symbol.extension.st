Extension { #name : #Symbol }

{ #category : #'*Bloc' }
Symbol >> asBlocElementId [
	<return: #BlElementId>

	^ BlElementId named: self
]
