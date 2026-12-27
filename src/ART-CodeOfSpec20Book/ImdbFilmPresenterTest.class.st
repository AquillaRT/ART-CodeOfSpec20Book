Class {
	#name : 'ImdbFilmPresenterTest',
	#superclass : 'TestCase',
	#category : 'ART-CodeOfSpec20Book-Chap03-Imdb-Tests',
	#package : 'ART-CodeOfSpec20Book',
	#tag : 'Chap03-Imdb-Tests'
}

{ #category : 'tests' }
ImdbFilmPresenterTest >> testDefaultLayout [
	"protocol: 'tests'"

	| layout |
	layout := ImdbFilmPresenter new defaultLayout.
	self assert: (layout isKindOf: SpGridLayout)
]
