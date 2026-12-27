Class {
	#name : 'ImdbFilmPresenter',
	#superclass : 'SpPresenter',
	#instVars : [
		'nameText',
		'directorText',
		'yearNumber'
	],
	#category : 'ART-CodeOfSpec20Book-Chap03-Imdb',
	#package : 'ART-CodeOfSpec20Book',
	#tag : 'Chap03-Imdb'
}

{ #category : 'layout' }
ImdbFilmPresenter >> defaultLayout [
	"protocol: 'layout'"

	^ SpGridLayout build: [ :builder |
		builder
			beColumnNotHomogeneous;
			column: 2 expand: true;
			add: 'Name'; add: nameText; nextRow;
			add: 'Director'; add: directorText; nextRow;
			add: 'Year'; add: yearNumber ]

]

{ #category : 'accessing' }
ImdbFilmPresenter >> director [

	^ directorText text
]

{ #category : 'private' }
ImdbFilmPresenter >> editable: aBoolean [
	"protocol: 'accessing'"

	nameText editable: aBoolean.
	directorText editable: aBoolean.
	yearNumber editable: aBoolean
]

{ #category : 'initialization' }
ImdbFilmPresenter >> initializeDialogWindow: aDialogPresenter [
	"protocol: 'initialization'"

	aDialogPresenter centered.
	aDialogPresenter
		addButton: 'Cancel' do: [ :button | button close ];
		addButton: 'Save Film' do: [ :button |
				button beOk; close ]
]

{ #category : 'initialization' }
ImdbFilmPresenter >> initializePresenters [
	"protocol: 'initialization'"

	nameText := self newTextInput.
	directorText := self newTextInput.
	yearNumber := self newNumberInput
		              rangeMinimum: 1900 maximum: Year current year;
		              yourself
]

{ #category : 'initialization' }
ImdbFilmPresenter >> initializeWindow: aWindowPresenter [

	aWindowPresenter
		title: 'Film';
		initialExtent: 400 @ 250
]

{ #category : 'accessing' }
ImdbFilmPresenter >> name [

	^ nameText text
]

{ #category : 'accessing - model' }
ImdbFilmPresenter >> setModel: aFilm [
	"protocol: 'accessing'"

	aFilm
		ifNil: [
				nameText text: ''.
				directorText text: ''.
				yearNumber number: '' ]
		ifNotNil: [
				nameText text: aFilm name.
				directorText text: aFilm director.
				yearNumber number: aFilm year ]
]

{ #category : 'accessing' }
ImdbFilmPresenter >> year [

	^ yearNumber text
]
