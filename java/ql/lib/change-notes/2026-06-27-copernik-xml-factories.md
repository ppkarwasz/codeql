---
category: minorAnalysis
---
* Factories returned by the `eu.copernik.xml.factory.XmlFactories` hardening library are now recognized as safely configured.
A new extensible class `SafeXmlFactorySource` was added to `semmle.code.java.security.XmlParsers` for modeling further sources of pre-hardened JAXP factories.
