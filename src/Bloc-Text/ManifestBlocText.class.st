"
I store metadata for this package. These meta data are used by other tools such as the SmalllintManifestChecker and the critics Browser

"
Class {
	#name : #ManifestBlocText,
	#superclass : #PackageManifest,
	#category : #'Bloc-Text-Manifest'
}

{ #category : #dependencies }
ManifestBlocText class >> mustNotDependOn [
	^ {'Brick'.
		'Brick-Editor'}
]

{ #category : #testing }
ManifestBlocText class >> shouldValidateBaseline [
	^ true
]
