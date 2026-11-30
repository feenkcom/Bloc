"
# Text element

**I am independent from Sparta **

I support multiple measurement strategies, see examples for more detailed explanation:
{{gtClass:BlTextElementMeasurementStrategyExamples}}


"
Class {
	#name : #BlTextElement,
	#superclass : #BlElement,
	#instVars : [
		'text',
		'paragraph',
		'selection',
		'baseline',
		'measurement',
		'measurer',
		'defaultFontSize'
	],
	#classVars : [
		'DefaultText'
	],
	#category : #'Bloc-Text-Elements'
}

{ #category : #'class initialization' }
BlTextElement class >> cleanUp [
	self initialize
]

{ #category : #'class initialization' }
BlTextElement class >> initialize [
	DefaultText := 'Text' asRopedText readonly
]

{ #category : #'instance creation' }
BlTextElement class >> text: aBrText [
	^ self new text: aBrText
]

{ #category : #'private - paragraph' }
BlTextElement >> acquireParagraph [
	^ self createTextParagraph
		reset;
		yourself
]

{ #category : #accessing }
BlTextElement >> baseline [
	
	^ baseline
]

{ #category : #accessing }
BlTextElement >> baseline: aTextParagraphBaseline [
	baseline := aTextParagraphBaseline.
	self textChanged
]

{ #category : #layout }
BlTextElement >> baselineOffset [
	^ paragraph
		ifNotNil: [ paragraph baseline y + self padding top ]
		ifNil: [ 0 ]
]

{ #category : #layout }
BlTextElement >> basicMeasureParagraph: aBlTextParagraph [
	measurer measureTextParagraph: aBlTextParagraph of: self
]

{ #category : #layout }
BlTextElement >> computeMaxHeight: anExtentMeasurementSpec [
	<return: #Number>
	| aMaxHeight aHeightSpec aPadding |

	aMaxHeight := self constraints maxHeight.
	aHeightSpec := anExtentMeasurementSpec heightSpec.
	aPadding := self constraints padding.
	
	aHeightSpec isUnspecified
		ifFalse: [ aMaxHeight := aMaxHeight min: aHeightSpec size ].

	aMaxHeight := (aMaxHeight - aPadding height) max: 0.
	
	^ aMaxHeight
]

{ #category : #layout }
BlTextElement >> computeMaxWidth: anExtentMeasurementSpec [
	<return: #Number>
	| aMaxWidth aWidthSpec aPadding |

	aMaxWidth := self constraints maxWidth.
	aWidthSpec := anExtentMeasurementSpec widthSpec.
	aPadding := self constraints padding.
	
	"Unspecified means that layout may take as much space horizontally as it wishes"
	aWidthSpec isUnspecified
		ifFalse: [ aMaxWidth := aMaxWidth min: aWidthSpec size ].

	aMaxWidth := (aMaxWidth - aPadding width) max: 0.
	
	^ aMaxWidth
]

{ #category : #'private - paragraph' }
BlTextElement >> createTextParagraph [
	"Create a text paragraph used to measure and render text"

	<return: #BlTextParagraph>
	^ BlSingleLineTextParagraph new
]

{ #category : #'api - font size' }
BlTextElement >> defaultFontSize: aNumber [
	self defaultFontSizeAttribute: (BlFontSizeDefaultAttribute size: aNumber)
]

{ #category : #private }
BlTextElement >> defaultFontSizeAttribute [
	defaultFontSize ifNil: [ ^ nil ].
	^ (defaultFontSize isKindOf: BlFontSizeDefaultAttribute)
		ifTrue: [ defaultFontSize ]
		ifFalse: [ BlFontSizeDefaultAttribute size: defaultFontSize ]
]

{ #category : #private }
BlTextElement >> defaultFontSizeAttribute: anAttribute [
	self defaultFontSizeAttribute = anAttribute ifTrue: [ ^ self ].
	defaultFontSize := anAttribute.
	self text attribute: anAttribute.
	self textChanged
]

{ #category : #initialization }
BlTextElement >> defaultMeasurer [
	^ BlTextElementHostMeasurer new
]

{ #category : #initialization }
BlTextElement >> defaultText [
	"Return a default text I should be created with"
	<return: #BlText>

	^ DefaultText
]

{ #category : #accessing }
BlTextElement >> defaultTextForeground [
	^ userData ifNotNil: [ userData at: #defaultTextForeground ifAbsent: [ nil ] ]
]

{ #category : #accessing }
BlTextElement >> defaultTextForeground: aPaint [
	aPaint
		ifNil: [ userData
				ifNotNil: [ userData removeKey: #defaultTextForeground ifAbsent: [  ] ] ]
		ifNotNil: [ self userData at: #defaultTextForeground put: aPaint ].
	self textChanged
]

{ #category : #'selection - management' }
BlTextElement >> deselect: aFromIndex to: aToIndex [

	self selection
		deselect: aFromIndex
		to: aToIndex.

	self invalidate
]

{ #category : #'api - text' }
BlTextElement >> editorMeasurement [
	self measurement: BlTextElementEditorMeasurementStrategy uniqueInstance.
	self baseline: BlTextParagraphAscentLooseBaseline uniqueInstance
]

{ #category : #accessing }
BlTextElement >> fontSizeProperty: aProperty [
	| aSize |
	aSize := aProperty fontSize value.
	aProperty isRelativeToDefault
		ifTrue: [ ^ self
				defaultFontSizeAttribute: (BlFontSizeDefaultScaleAttribute scale: aSize / BlFont defaultFontSize) ].
	self defaultFontSize: aSize
]

{ #category : #geometry }
BlTextElement >> indexAtScreenPosition: aPoint [
	<return: #Number>

	^ self paragraph indexAtPosition: aPoint - self padding topLeft
]

{ #category : #initialization }
BlTextElement >> initialize [
	super initialize.

	self tightMeasurement.

	text := self defaultText.
	"Text layout is created during measurement in onMeasure:"
	paragraph := nil.
	measurer := self defaultMeasurer.

	self constraintsDo: [ :c | 
		c horizontal fitContent.
		c vertical fitContent ].

	selection := BlCompositeSelection new
]

{ #category : #'api - text' }
BlTextElement >> labelMeasurement [
	self measurement: BlTextElementLabelMeasurementStrategy uniqueInstance.
	self baseline: BlTextParagraphAscentTightBaseline uniqueInstance
]

{ #category : #layout }
BlTextElement >> measureChildren: anExtentMeasurementSpec [	
	self layout measuredChildren: self do: [ :aChild |
		| aWidthResizer aHeightResizer aWidthSpec aHeightSpec  |
		
		aWidthResizer := aChild constraints horizontal resizer.
		aHeightResizer := aChild constraints vertical resizer.
		
		aWidthResizer isMatchParent
			ifTrue: [ aWidthSpec := BlMeasurementSpec exact: self measuredWidth ]
			ifFalse: [ aWidthSpec := self layout
				measurementSpecFor: anExtentMeasurementSpec widthSpec
				usedSize: 0.0
				resizer: aWidthResizer ].

		aHeightResizer isMatchParent
			ifTrue: [ aHeightSpec := BlMeasurementSpec exact: self measuredHeight ]
			ifFalse: [ aHeightSpec := self layout
				measurementSpecFor: anExtentMeasurementSpec heightSpec
				usedSize: 0.0
				resizer: aHeightResizer ].
	
		aChild measure: aWidthSpec @ aHeightSpec ].
	
	self layout measureIgnored: self with: anExtentMeasurementSpec
]

{ #category : #layout }
BlTextElement >> measureParagraph: anExtentMeasurementSpec [
	"If I am executed it means that measurement specification changed.
	We have to recreate a text layout with new parameters"

	| aMaxWidth aMaxHeight aWidthSpec aHeightSpec aPadding aMeasuredWidth aMeasuredHeight aMeasuredExtent aMeasuredBounds |
	aWidthSpec := anExtentMeasurementSpec widthSpec.
	aHeightSpec := anExtentMeasurementSpec heightSpec.
	aPadding := self constraints padding.

	aMaxWidth := self computeMaxWidth: anExtentMeasurementSpec.
	aMaxHeight := self computeMaxHeight: anExtentMeasurementSpec.

	paragraph
		ifNil: [  "or reuse existing"paragraph := self acquireParagraph ]
		ifNotNil: [ paragraph reset ].	"Create a new text layout"

	paragraph
		baseline: self baseline;
		text: self text;
		defaultTextForeground: self defaultTextForeground;
		maxWidth: aMaxWidth;
		maxHeight: aMaxHeight;
		scale: self globalScale;
		theme: self theme.

	BlFrameTelemetry
		time: [ 'Paragraph measureOn: ' , self class name ]
		during: [ self basicMeasureParagraph: paragraph ].	"text layout is measured at this point"

	aMeasuredBounds := measurement boundsOf: paragraph.
	aMeasuredWidth := aMeasuredBounds width min: aMaxWidth.
	aMeasuredHeight := aMeasuredBounds height min: aMaxHeight.	"If measurement spec is exact I must ignore size measured by textLayout"
	aWidthSpec isExact ifTrue: [ aMeasuredWidth := aWidthSpec size ].
	aHeightSpec isExact ifTrue: [ aMeasuredHeight := aHeightSpec size ].	"Take minimal width and height into account"
	aMeasuredWidth := aMeasuredWidth
			max: self constraints minWidth - aPadding width.
	aMeasuredHeight := aMeasuredHeight
			max: self constraints minHeight - aPadding height.
	aMeasuredExtent := aMeasuredWidth @ aMeasuredHeight.	"Take padding into account"
	aMeasuredExtent := aMeasuredExtent + (aPadding width @ aPadding height).	"Finally set measured extent"
	self measuredExtent: aMeasuredExtent
]

{ #category : #accessing }
BlTextElement >> measurement [
	<return: #BlTextElementMeasurementStrategy>

	^ measurement
]

{ #category : #accessing }
BlTextElement >> measurement: aTextElementMeasurementStrategy [
	measurement := aTextElementMeasurementStrategy.
	self textChanged
]

{ #category : #accessing }
BlTextElement >> measurer [
	^ measurer
]

{ #category : #accessing }
BlTextElement >> measurer: anObject [
	measurer := anObject.
	self textChanged
]

{ #category : #'hooks - session' }
BlTextElement >> onAddedToSceneGraph [
	super onAddedToSceneGraph.
	
	paragraph
		ifNil: [ ^ self ].
		
	paragraph session == Smalltalk session
		ifFalse: [ self textChanged ]
]

{ #category : #layout }
BlTextElement >> onMeasure: anExtentMeasurementSpec [
	self
		assert: [ text isNotNil ]
		description: [ 'Text model must not be nil!' ].

	(self shouldMeasure: anExtentMeasurementSpec)
		ifTrue: [ 
			BlFrameTelemetry
				time: [ 'Measure paragraph: ', self class name ]
				during: [ self measureParagraph: anExtentMeasurementSpec ] ].
	
	BlFrameTelemetry
		time: [ 'Measure children: ', self class name ]
		during: [ self measureChildren: anExtentMeasurementSpec ]
]

{ #category : #'hooks - session' }
BlTextElement >> onSessionChanged: aNewSession [
	super onSessionChanged: aNewSession.
	
	self textChanged
]

{ #category : #'as yet unclassified' }
BlTextElement >> onThemeChanged [
	self textChanged.
	super onThemeChanged
]

{ #category : #'private - paragraph' }
BlTextElement >> paragraph [
	<return: #BlTextParagraph>

	self
		assert: [ self rawParagraph isNotNil ]
		description: [ 'Can not access paragraph if it is nil' ].

	^ self rawParagraph
]

{ #category : #'private - paragraph' }
BlTextElement >> rawParagraph [
	<return: #BlTextParagraph>

	^ paragraph
]

{ #category : #'private - paragraph' }
BlTextElement >> releaseParagraph [
	paragraph ifNil: [ ^ self ].

	paragraph := nil
]

{ #category : #'api - font size' }
BlTextElement >> resetDefaultFontSize [
	defaultFontSize := nil
]

{ #category : #geometry }
BlTextElement >> screenPositionAt: aTextIndex [
	<return: #Point>
	| aScreenPosition |
	
	aScreenPosition := self paragraph positionAt: aTextIndex.
	^ (aScreenPosition x + self padding left) @ ((self height + self padding height) / 2.0)
]

{ #category : #'selection - management' }
BlTextElement >> select: aFromIndex to: aToIndex [

	self selection
		select: aFromIndex
		to: aToIndex.

	self invalidate
]

{ #category : #'selection - management' }
BlTextElement >> selectNone [
	self selection isEmpty
		ifTrue: [ ^ self ].

	self selection removeAll.
	self invalidate
]

{ #category : #'selection - management' }
BlTextElement >> selectSet: aFromIndex to: aToIndex [

	self selection
		removeAll;
		select: aFromIndex
		to: aToIndex.

	self invalidate
]

{ #category : #'selection - management' }
BlTextElement >> selection [
	<return: #BlSelection>
	
	self
		assert: [ selection isNotNil ]
		description: [ 'Selection can not be nil' ].

	^ selection
]

{ #category : #layout }
BlTextElement >> shouldMeasure: anExtentMeasurementSpec [

	<return: #Boolean>
	paragraph ifNil: [ ^ true ].

	paragraph isEmpty ifTrue: [ ^ true ].

	self privatePreviousMeasurementSpec = anExtentMeasurementSpec 
		ifFalse: [ ^ true ].

	paragraph maxWidth = (self computeMaxWidth: anExtentMeasurementSpec) 
		ifFalse: [ ^ true ].

	paragraph maxHeight = (self computeMaxHeight: anExtentMeasurementSpec) 
		ifFalse: [ ^ true ].

	^ false
]

{ #category : #'private - subscriptions' }
BlTextElement >> subscribeToText: aBlText [
	aBlText
		when: BlTextAttributesAdded , BlTextAttributesRemoved
		send: #textChanged
		to: self
]

{ #category : #layout }
BlTextElement >> supportsBaseline [
	<return: #Boolean>

	^ true
]

{ #category : #accessing }
BlTextElement >> text [
	"Return the text I currently represent.
	Note, that I work with immutable text (BrText), so if you want to change or style text
	you have to set manually sending #text: message with new styled text model"
	<return: #BlText>
	
	^ text
]

{ #category : #accessing }
BlTextElement >> text: aBlText [
	"Change a text I represent.
	Note, that aTextModel should be an instance of BrText.
	aTextModel must not be nil"

	self assert: [ aBlText isNotNil ] description: [ 'A text must not be nil' ].

	self
		assert: [ aBlText isKindOf: BlText ]
		description: [ 'A text must be an instance of Text' ].

	text = aBlText ifTrue: [ ^ self ].

	text ifNotNil: [ :anOldText | self unsubscribeFromText: anOldText ].

	text := aBlText.
	self defaultFontSizeAttribute
		ifNotNil: [ :anAttribute | text attribute: anAttribute ].
	self textChanged.

	self subscribeToText: aBlText
]

{ #category : #'change reporting' }
BlTextElement >> textChanged [
	"text layout is no more valid, remove it"
	self releaseParagraph.

	"request redraw and layout"
	self requestLayout.
	self invalidate
]

{ #category : #accessing }
BlTextElement >> textDo: aBlock [
	"Perform a given block with my current text model as an argument and invalidate text"
	aBlock value: self text.
	self textChanged
]

{ #category : #'api - text' }
BlTextElement >> tightMeasurement [
	self measurement: BlTextElementTightMeasurementStrategy uniqueInstance.
	self baseline: BlTextParagraphBoundsBaseline uniqueInstance
]

{ #category : #'private - subscriptions' }
BlTextElement >> unsubscribeFromText: aBlText [
	aBlText unsubscribe: self
]
