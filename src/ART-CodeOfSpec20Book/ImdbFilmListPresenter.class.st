"
ImdbFilmListPresenter comment: 'I am a Spec 2 presenter responsible for the main film list view and window setup in the Mini IMDB example. 
Domain film instances are represented by ImdbFilm, and individual film editing is delegated to ImdbFilmPresenter.
-----------------------------
私は Mini IMDB サンプルにおいて、メインの映画一覧ビューとウィンドウの設定を担当する Spec 2 プレゼンターです。
ドメイン上の映画インスタンスは ImdbFilm によって表現され、個々の映画の編集は ImdbFilmPresenter に委譲されます。
"
Class {
	#name : 'ImdbFilmListPresenter',
	#superclass : 'SpPresenter',
	#instVars : [
		'filmList',
		'detail'
	],
	#category : 'ART-CodeOfSpec20Book-Chap03-Imdb',
	#package : 'ART-CodeOfSpec20Book',
	#tag : 'Chap03-Imdb'
}

{ #category : 'actions' }
ImdbFilmListPresenter >> addFilm [
	"protocol: 'actions'"

	| dialog windowPresenter film |
	dialog := ImdbFilmPresenter newApplication: self application.
	windowPresenter := dialog openModal.
	windowPresenter isOk ifFalse: [ ^ self ].
	film := ImdbFilm new
		        name: dialog name;
		        director: dialog director;
		        year: dialog year.
	ImdbFilm addFilm: film.
	self updatePresenter
]

{ #category : 'testing - support' }
ImdbFilmListPresenter >> clickFilmAtIndex: anIndex [
	"protocol: 'testing - support'"

	filmList clickAtIndex: anIndex
]

{ #category : 'initialization' }
ImdbFilmListPresenter >> connectPresenters [
	"protocol: 'initialization'"

	filmList transmitTo: detail
]

{ #category : 'layout' }
ImdbFilmListPresenter >> defaultLayout [
	"protocol: 'layout'"

	^ SpBoxLayout newTopToBottom
		  add: filmList;
		  add: detail;
		  yourself
]

{ #category : 'testing - support' }
ImdbFilmListPresenter >> detail [
	"protocol: 'testing - support'"

	^ detail
]

{ #category : 'testing - support' }
ImdbFilmListPresenter >> filmList [

	^ filmList
]

{ #category : 'initialization' }
ImdbFilmListPresenter >> initializePresenters [
	"protocol: 'initialization'"

	filmList := self newTable
		            addColumn: (SpStringTableColumn title: 'Name' evaluated: #name);
		            addColumn: (SpStringTableColumn title: 'Director' evaluated: #director);
		            addColumn: (SpStringTableColumn title: 'Year' evaluated: #year);
		            yourself.
	detail := self instantiate: ImdbFilmPresenter.
	detail editable: false
]

{ #category : 'initialization' }
ImdbFilmListPresenter >> initializeWindow: aWindowPresenter [

	| addButton toolbar |
	super initializeWindow: aWindowPresenter.
	addButton := self newToolbarButton
		             label: 'Add film';
		             icon: (self iconNamed: #smallAdd);
		             action: [ self addFilm ];
		             yourself.
	toolbar := self newToolbar
		           add: addButton;
		           yourself.
	aWindowPresenter
		title: 'Mini IMDB';
		initialExtent: 600 @ 400;
		toolbar: toolbar
]

{ #category : 'layout' }
ImdbFilmListPresenter >> listOnlyLayout [
	"protocol: 'layouts'"

	^ SpBoxLayout newTopToBottom
		  add: filmList;
		  yourself
]

{ #category : 'initialization' }
ImdbFilmListPresenter >> updatePresenter [

	filmList items: ImdbFilm films
]
