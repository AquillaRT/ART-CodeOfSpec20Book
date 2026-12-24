Class {
	#name : 'ImdbFilmListPresenter',
	#superclass : 'SpPresenter',
	#instVars : [
		'filmList'
	],
	#category : 'ART-CodeOfSpec20Book-Chap03-Imdb',
	#package : 'ART-CodeOfSpec20Book',
	#tag : 'Chap03-Imdb'
}

{ #category : 'layout' }
ImdbFilmListPresenter >> defaultLayout [

	^ SpBoxLayout newTopToBottom
		  add: filmList;
		  yourself
]

{ #category : 'initialization' }
ImdbFilmListPresenter >> initializePresenters [

	filmList := self newTable
		            addColumn: (SpStringTableColumn title: 'Name' evaluated: #name);
		            addColumn: (SpStringTableColumn title: 'Director' evaluated: #director);
		            addColumn: (SpStringTableColumn title: 'Year' evaluated: #year);
		            yourself
]

{ #category : 'initialization' }
ImdbFilmListPresenter >> updatePresenter [

	filmList items: ImdbFilm films
]
