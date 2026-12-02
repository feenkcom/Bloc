Class {
	#name : #BlThemeableFontExamples,
	#superclass : #Object,
	#category : #'Bloc-Text-Examples-Model'
}

{ #category : #examples }
BlThemeableFontExamples >> plainFont [
	<gtExample>
	<return: #BlFont>
	| aFont aTheme |
	aFont := BlFont new
			familyName: 'Source Sans Pro';
			fontSize: (BlValueWithUnit em: 1.25);
			weightBold;
			yourself.
	aTheme := BlTheme new.
	self assert: (aFont blocResolveForTheme: aTheme) == aFont.
	self assert: (aFont blocResolveFontForTheme: aTheme) == aFont.
	^ aFont
]

{ #category : #examples }
BlThemeableFontExamples >> themeRoleResolvesToConcreteFont [
	<gtExample>
	<return: #BlThemeableFont>
	| anOriginTheme aTargetTheme anOriginFont aTargetFont anOriginRole aTargetRole |
	anOriginTheme := BlTheme new.
	aTargetTheme := BlTheme new.
	anOriginFont := self plainFont.
	aTargetFont := BlFont new
			familyName: 'Source Code Pro';
			fontSize: (BlValueWithUnit pt: 18);
			slantItalic;
			yourself.
	aTargetRole := BlThemeableFont
			font: aTargetFont
			source: [ :aTheme | nil ]
			forTheme: aTargetTheme.
	anOriginRole := BlThemeableFont
			font: anOriginFont
			source: [ :aTheme | aTheme == aTargetTheme ifTrue: [ aTargetRole ] ]
			forTheme: anOriginTheme.
	self assert: (anOriginRole blocResolveForTheme: aTargetTheme) == aTargetRole.
	self
		assert: (anOriginRole blocResolveFontForTheme: anOriginTheme) == anOriginFont.
	self
		assert: (anOriginRole blocResolveFontForTheme: aTargetTheme) == aTargetFont.
	^ anOriginRole
]
