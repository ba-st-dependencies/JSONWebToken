Class {
	#name : 'BaselineOfJSONWebToken',
	#superclass : 'BaselineOf',
	#category : 'BaselineOfJSONWebToken',
	#package : 'BaselineOfJSONWebToken'
}

{ #category : 'baselines' }
BaselineOfJSONWebToken >> baseline: spec [

  <baseline>
  spec for: #pharo do: [
      spec postLoadDoIt: #configureMessageDigestAlgorithms.
      spec baseline: 'NeoJSON' with: [
          spec
            repository: 'github://ba-st-dependencies/NeoJSON:v21';
            loads: 'Deployment'
        ].
      "This baseline doesn't define groups, so list its packages to leave the tests out"
      spec baseline: 'OpenSSL' with: [
          spec
            repository: 'github://ApptiveGrid/OpenSSL-Pharo:openssl_pharo12/src-st';
            loads:
              #( 'OpenSSL-Core' 'OpenSSL-BIO' 'OpenSSL-BigNum' 'OpenSSL-RSA' 'OpenSSL-EVP'
                 'OpenSSL-X509' )
        ].
      spec
        package: 'JSONWebToken-Core' with: [ spec requires: #( 'NeoJSON' ) ];
        package: 'JSONWebToken-Pharo-Core' with: [ spec requires: #( 'JSONWebToken-Core' ) ];
        package: 'JSONWebToken-Core-Tests'
        with: [ spec requires: #( 'JSONWebToken-Core' 'JSONWebToken-Pharo-Core' ) ];
        package: 'JSONWebToken-Pharo-OpenSSL' with: [ spec requires: #( 'Core' 'OpenSSL' ) ];
        package: 'JSONWebToken-OpenSSL' with: [ spec requires: #( 'Core' 'OpenSSL' ) ];
        package: 'JSONWebToken-OpenSSL-Tests'
        with: [ spec requires: #( 'JSONWebToken-OpenSSL' 'JSONWebToken-Pharo-OpenSSL' ) ].
      spec
        group: 'Core' with: #( 'JSONWebToken-Core' 'JSONWebToken-Pharo-Core' );
        group: 'SSL' with: #( 'JSONWebToken-OpenSSL' 'JSONWebToken-Pharo-OpenSSL' );
        group: 'Tests' with: #( 'JSONWebToken-Core-Tests' 'JSONWebToken-OpenSSL-Tests' );
        group: 'default' with: #( 'Core' 'SSL' 'Tests' )
    ]
]

{ #category : 'baselines' }
BaselineOfJSONWebToken >> configureMessageDigestAlgorithms [

  Smalltalk globals
    at: #MessageDigestAlgorithm
    ifPresent: [ :class | class use: [ SHA1 new ] for: class sha1ShortName ]
]
