Class {
	#name : 'ImdbFilmTest',
	#superclass : 'TestCase',
	#category : 'ART-CodeOfSpec20Book-Chap03-Imdb-Tests',
	#package : 'ART-CodeOfSpec20Book',
	#tag : 'Chap03-Imdb-Tests'
}

{ #category : 'tests' }
ImdbFilmTest >> testCreationAndAccessors [

	| film |
	film := ImdbFilm new
		        name: 'Blade Runner';
		        director: 'Ridley Scott';
		        year: 1982;
		        yourself.
	self assert: film name equals: 'Blade Runner'.
	self assert: film director equals: 'Ridley Scott'.
	self assert: film year equals: 1982
]

{ #category : 'tests' }
ImdbFilmTest >> testFilmsInitialCollection [

	self assert: (ImdbFilm films isKindOf: Collection)
]
