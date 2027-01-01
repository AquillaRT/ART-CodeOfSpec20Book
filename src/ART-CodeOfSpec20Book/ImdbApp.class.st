"
I am the application class for the Mini IMDB example built with Spec 2.0.
-----
	私は Spec 2.0 で構築する Mini IMDB サンプル用のアプリケーションクラスです。
-----
I manage the application state, multiple windows, UI backend (Morphic or GTK), and shared properties or styles used across the presenters of the Mini IMDB film management app.
-----
	アプリケーションの状態、複数ウィンドウ、UI バックエンド（Morphic またはGTK）、
	および映画管理アプリのプレゼンター間で共有されるプロパティやスタイルを管理します。
"
Class {
	#name : 'ImdbApp',
	#superclass : 'SpApplication',
	#category : 'ART-CodeOfSpec20Book-Chap03-Imdb',
	#package : 'ART-CodeOfSpec20Book',
	#tag : 'Chap03-Imdb'
}

{ #category : 'initialization' }
ImdbApp >> initialize [
	"protocol: 'initialization'"

	super initialize.
	self useBackend: #Morphic with: ImdbConfiguration new
]
