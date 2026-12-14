"
I am a baseline to define the structure and dependencies of the FamixTagging project.
"
Class {
	#name : 'BaselineOfFamixTagging',
	#superclass : 'BaselineOf',
	#category : 'BaselineOfFamixTagging',
	#package : 'BaselineOfFamixTagging'
}

{ #category : 'baselines' }
BaselineOfFamixTagging >> baseline: spec [

	<baseline>
	spec for: #common do: [
			self
				materialColor: spec;
				famix: spec.

			spec
				package: 'Famix-Tagging' with: [ spec requires: #( 'Famix' 'MaterialColors' ) ];
				package: 'Famix-Tagging-Code' with: [ spec requires: #( 'FamixTraits' 'Famix-Tagging' ) ];
				package: 'Famix-Tagging-Tests-Generator' with: [ spec requires: #( 'FamixGenerator' ) ];
				package: 'Famix-Tagging-Tests-Entities' with: [ spec requires: #( 'FamixTraits' ) ];
				package: 'Famix-Tagging-Tests' with: [ spec requires: #( 'FamixTestModels' 'Famix-Tagging' 'Famix-Tagging-Code' 'Famix-Tagging-Tests-Entities' ) ].

			spec
				group: 'TaggingMinimal' with: #( 'Famix-Tagging' );
				group: 'Tagging' with: #( 'TaggingMinimal' 'Famix-Tagging-Code' );
				group: 'TaggingTests' with: #( 'Famix-Tagging-Tests' ) ]
]

{ #category : 'dependencies' }
BaselineOfFamixTagging >> famix: spec [

	spec
		baseline: 'Famix' with: [
				spec
					loads: 'Minimal';
					repository: 'github://moosetechnology/Famix:development' ];
		project: 'FamixTraits' copyFrom: 'Famix' with: [ spec loads: 'BasicTraits' ];
		project: 'FamixGenerator' copyFrom: 'Famix' with: [ spec loads: 'Basic' ];
		project: 'FamixTestModels' copyFrom: 'Famix' with: [ spec loads: 'TestModels' ]
]

{ #category : 'dependencies' }
BaselineOfFamixTagging >> materialColor: spec [
	spec
		baseline: 'MaterialColors'
		with: [ spec
				loads: 'Core';
				repository: 'github://DuneSt/MaterialColors:v2.x.x/src' ]
]
