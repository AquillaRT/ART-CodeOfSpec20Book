"
I represent a film in the Mini IMDB example application.
-----
	私は Mini IMDB サンプルアプリケーションにおける映画を表します。
-----
I am a simple domain model holding a film's name, release year, and director, independent from any Spec presenter or UI logic.
-----
	Spec プレゼンターや UI ロジックから独立したシンプルなドメインモデルであり、映画の名前、公開年、監督を保持します。
-----

Internal Representation and Key Implementation Points.

    Instance Variables
	director:		<String>
	name:			<String>
	year:			<Integer>

"
Class {
	#name : 'ImdbFilm',
	#superclass : 'Object',
	#instVars : [
		'name',
		'year',
		'director'
	],
	#classInstVars : [
		'films'
	],
	#category : 'ART-CodeOfSpec20Book-Chap03-Imdb',
	#package : 'ART-CodeOfSpec20Book',
	#tag : 'Chap03-Imdb'
}

{ #category : 'testing - support' }
ImdbFilm class >> ET [
	"protocol: 'testing - support'"

	^ self new
		  name: 'E.T.';
		  director: 'Steven Spielberg';
		  year: '1982';
		  yourself
]

{ #category : 'testing - support' }
ImdbFilm class >> addET [
	"protocol: 'testing - support'"

	films add: self ET
]

{ #category : 'adding' }
ImdbFilm class >> addFilm: aFilm [

	films add: aFilm
]

{ #category : 'accessing' }
ImdbFilm class >> films [

	^ films ifNil: [ films := OrderedCollection new ]

]

{ #category : 'resetting' }
ImdbFilm class >> reset [
	"protocol: 'resetting'"

	films := OrderedCollection new
]

{ #category : 'accessing' }
ImdbFilm >> director [

	^ director
]

{ #category : 'accessing' }
ImdbFilm >> director: anObject [

	director := anObject
]

{ #category : 'accessing' }
ImdbFilm >> name [

	^ name
]

{ #category : 'accessing' }
ImdbFilm >> name: anObject [

	name := anObject
]

{ #category : 'accessing' }
ImdbFilm >> year [

	^ year
]

{ #category : 'accessing' }
ImdbFilm >> year: anObject [

	year := anObject
]
