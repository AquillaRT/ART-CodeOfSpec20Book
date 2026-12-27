Class {
	#name : 'ImdbFilmListPresenterTest',
	#superclass : 'TestCase',
	#instVars : [
		'presenter'
	],
	#category : 'ART-CodeOfSpec20Book-Chap03-Imdb-Tests',
	#package : 'ART-CodeOfSpec20Book',
	#tag : 'Chap03-Imdb-Tests'
}

{ #category : 'running' }
ImdbFilmListPresenterTest >> setUp [
	"protocol: 'running'"

	super setUp.
	ImdbFilm reset.
	ImdbFilm addET.
	presenter := ImdbFilmListPresenter new
]

{ #category : 'running' }
ImdbFilmListPresenterTest >> tearDown [
	"protocol: 'running'"

	presenter ifNotNil: [ presenter delete ].
	super tearDown

]

{ #category : 'tests' }
ImdbFilmListPresenterTest >> testDefaultLayout [

	| layout |
	layout := presenter defaultLayout.
	self assert: (layout isKindOf: SpBoxLayout)
]

{ #category : 'tests' }
ImdbFilmListPresenterTest >> testInitializePresentersCreatesThreeColumnsTable [

	| table |
	table := presenter instVarNamed: #filmList. "※ アクセサがあるならそちらを使う"
	self assert: (table isKindOf: SpTablePresenter).
	self assert: table columns size equals: 3.
	self assert: (table columns collect: #title) asArray equals: #( 'Name' 'Director' 'Year' )
]

{ #category : 'tests' }
ImdbFilmListPresenterTest >> testListIsSingleSelection [
	"protocol: 'tests'"
	presenter open.
	self deny: presenter filmList isMultipleSelection

]

{ #category : 'tests' }
ImdbFilmListPresenterTest >> testNoSelectionClearsDetails [
	"protocol: 'tests'"

	| name |
	"Arrange"
	presenter open.
	"Act"
	presenter clickFilmAtIndex: 1.
	"Assert"
	name := presenter detail name.
	self deny: name isEmpty.
	self assert: presenter filmList listSize equals: 1.
	presenter clickFilmAtIndex: 2.
	self assert: presenter detail name equals: ''
]

{ #category : 'tests' }
ImdbFilmListPresenterTest >> testWhenSelectingOneFilmThenDetailIsUpdated [
	"protocol: 'tests'"

	| detail |
	"Arrange"
	presenter open.
	detail := presenter detail.
	self assert: detail name isEmpty.
	"Act"
	presenter clickFilmAtIndex: 1.
	"Assert"
	self deny: detail name isEmpty
]
