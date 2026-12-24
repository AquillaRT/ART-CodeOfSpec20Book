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

	super setUp.
	presenter := ImdbFilmListPresenter new
]

{ #category : 'running' }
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
