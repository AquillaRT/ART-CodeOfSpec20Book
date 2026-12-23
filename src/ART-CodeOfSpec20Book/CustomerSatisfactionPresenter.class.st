"
A simple Spec 2.0 presenter for collecting customer satisfaction feedback via three buttons (happy, neutral, bad) and displaying a status label.

	Example:
		(CustomerSatisfactionPresenter new open)
"
Class {
	#name : 'CustomerSatisfactionPresenter',
	#superclass : 'SpPresenter',
	#instVars : [
		'buttonHappy',
		'buttonNeutral',
		'buttonBad',
		'result'
	],
	#category : 'ART-CodeOfSpec20Book',
	#package : 'ART-CodeOfSpec20Book'
}

{ #category : 'initialization' }
CustomerSatisfactionPresenter >> connectPresenters [
	"protocol: 'initialization'"
	buttonHappy action: [ result label: buttonHappy label ].
	buttonNeutral action: [ result label: buttonNeutral label ].
	buttonBad action: [ result label: buttonBad label ]

]

{ #category : 'layout' }
CustomerSatisfactionPresenter >> defaultLayout [
	"protocol: 'layout'"
	^ SpBoxLayout newTopToBottom
		add: (SpBoxLayout newLeftToRight
			add: buttonHappy;
			add: buttonNeutral;
			add: buttonBad;
			yourself);
		add: result;
		yourself
]

{ #category : 'initialization' }
CustomerSatisfactionPresenter >> initializePresenters [
	"protocol: 'initialization'"

	result := self newLabel.
	buttonHappy := self newButton.
	buttonNeutral := self newButton.
	buttonBad := self newButton .
	
	result label: 'Please give us your feedback.'.
	buttonHappy
		label: 'Happy';
		icon: (self iconNamed: #thumbsUp).
	buttonNeutral
		label: 'Neutral';
		icon: (self iconNamed: #user).
	buttonBad
		label: 'Bad';
		icon: (self iconNamed: #thumbsDown)
]

{ #category : 'initialization' }
CustomerSatisfactionPresenter >> initializeWindow: aWindowPresenter [

	super initializeWindow: aWindowPresenter.
	aWindowPresenter
		title: 'Customer Satisfaction Survey';
		initialExtent: 400 @ 100
]
