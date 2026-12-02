Class {
	#name : #BlTextElementExamples,
	#superclass : #Object,
	#category : #'Bloc-Text-Examples-Elements'
}

{ #category : #example }
BlTextElementExamples >> helloText [
	<gtExample>
	<return: #BlRunRopedText>
	^ 'mama' asRopedText fontSize: 80
]

{ #category : #example }
BlTextElementExamples >> loremIpsumText [
	<gtExample>
	<return: #BlRunRopedText>
	^ (String loremIpsum: 50) asRopedText
]

{ #category : #examples }
BlTextElementExamples >> reapplyingPlainFontUpdatesLayout [
	<gtExample>
	<return: #BlScripter>
	| aFont aText aContainer aScripter anInitialWidth |
	aFont := BlFont new
			familyName: 'Source Sans Pro';
			fontSize: 14;
			yourself.
	aText := BlAttributedTextElement new
			text: 'Wide letters WWWiii' asRopedText;
			defaultFont: aFont;
			yourself.
	aContainer := BlElement new
			layout: BlLinearLayout vertical;
			size: 600 @ 160;
			addChild: aText;
			yourself.
	aScripter := BlScripter new element: aContainer.
	anInitialWidth := aText extent x.
	aScripter
		doStep: [ :aStep | 
			aStep
				label: 'Reapply the font after increasing its size';
				block: [ aFont fontSize: 32.
					aText defaultFont: aFont ] ].
	self assert: aText extent x > anInitialWidth.
	^ aScripter
]

{ #category : #example }
BlTextElementExamples >> simpleText [
	<gtExample>
	<return: #BlTextElement>
	| text textElement |
	text := (String loremIpsum: 50) asRopedText.
	textElement := BlTextElement new.
	textElement text: text.
	textElement background: Color paleYellow.
	textElement padding: (BlInsets all: 20).
	^ textElement
]

{ #category : #example }
BlTextElementExamples >> textAttributes [
	<gtExample>
	<return: #BlElement>
	| text lineElements textElement |
	text := ('Hello world!' , String cr , 'How are you?') asRopedText.
	text
		fontSize: 16;
		italic.	"emphasis"
	(text from: 1 to: 12)
		foreground: Color red;
		bold;
		normal.	"text color"	"weight"	"emphasis"
	(text from: 13 to: text size)
		fontSize: 20;
		monospace.	"font-family"

	lineElements := Array
			streamContents: [ :aStream | 
				| anIterator |
				anIterator := text iterator.
				[ anIterator hasNext ]
					whileTrue: [ aStream nextPut: (BlTextElement text: anIterator nextLine) ] ].

	textElement := BlElement new
			layout: BlLinearLayout vertical;
			constraintsDo: [ :c | 
				c horizontal fitContent.
				c vertical fitContent ];
			addChildren: lineElements;
			yourself.

	^ textElement
]

{ #category : #example }
BlTextElementExamples >> textElement [
	<gtExample>
	<return: #BlTextElement>
	| text textElement |
	text := self helloText.
	textElement := BlTextElement new.
	textElement text: text.
	textElement clipChildren: false.
	self assert: textElement text equals: text.
	^ textElement
]

{ #category : #examples }
BlTextElementExamples >> textReplacementWithLegacyDefaultFontSize [
	<gtExample>
	<return: #BlTextElement>
	| aTextElement aBuilder |
	aTextElement := BlTextElement new text: 'Original' asRopedText.
	aTextElement instVarNamed: 'defaultFontSize' put: (BlValueWithUnit pt: 22).
	aTextElement text: 'Replacement' asRopedText.
	aBuilder := BlTextFontAndStyleBuilder new.
	aTextElement text iterator nextSpan attributes
		do: [ :anAttribute | anAttribute applyOnFontAndStyleBuilder: aBuilder theme: aTextElement theme ].
	self assert: aBuilder resolvedFontSize value equals: 22.
	^ aTextElement
]
