Extension { #name : #Bloc }

{ #category : #'*Bloc-Sparta' }
Bloc class >> preferableSpartaCanvas [
	^ PreferableSpartaCanvasBuilder ifNil: [ PreferableSpartaCanvasBuilder := BlSpartaRenderer defaultCanvasBuilder class ]
]

{ #category : #'*Bloc-Sparta' }
Bloc class >> preferableSpartaCanvas: aBuilderClass [
	PreferableSpartaCanvasBuilder := aBuilderClass.
	
	"change preferable universe host according to new setting"
	BlSpartaRenderer defaultCanvasBuilder: aBuilderClass new
]
