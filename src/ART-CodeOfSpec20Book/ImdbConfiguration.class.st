"
A Morphic-specific configuration for the IMDb Spec 2.0 application.

It registers custom styling rules (such as the .customLabel style class) via #customStyleSheet and applies them during #configure: using #addStyleSheetFromString:.

------------------------------
IMDb の Spec 2.0 アプリケーション向けの、Morphic 固有の構成クラスです。

#customStyleSheet を通じてカスタムスタイルルール（.customLabel スタイルクラスなど）を登録し、
#configure: の実行時に #addStyleSheetFromString: を使って適用します。

"
Class {
	#name : 'ImdbConfiguration',
	#superclass : 'SpMorphicConfiguration',
	#category : 'ART-CodeOfSpec20Book-Chap03-Imdb',
	#package : 'ART-CodeOfSpec20Book',
	#tag : 'Chap03-Imdb'
}

{ #category : 'configuring' }
ImdbConfiguration >> configure: anApplication [
	"protocol: 'configuring'"

	super configure: anApplication.
	self addStyleSheetFromString: self customStyleSheet
]

{ #category : 'styles' }
ImdbConfiguration >> customStyleSheet [
	"protocol: 'styles'"

	^ '
.application [
.customLabel [ Font { #color: #red } ] ]'
]
