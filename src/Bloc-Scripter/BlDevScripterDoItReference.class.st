Class {
	#name : #BlDevScripterDoItReference,
	#superclass : #BlDevScripterReference,
	#instVars : [
		'compiledMethod',
		'interval'
	],
	#category : #'Bloc-Scripter-Scripter-Properties'
}

{ #category : #'gt-extension' }
BlDevScripterDoItReference >> compiledMethod [
	^ compiledMethod
]

{ #category : #private }
BlDevScripterDoItReference >> compiledMethod: aCompiledMethod [
	compiledMethod := aCompiledMethod
]

{ #category : #private }
BlDevScripterDoItReference >> interval: anInterval [
	interval := anInterval
]
