/** Provides models for the `eu.copernik.xml` XML hardening library. */
overlay[local?]
module;

private import java
private import semmle.code.java.security.XmlParsers

/**
 * A call to one of the `eu.copernik.xml.factory.XmlFactories.newXxxFactory()` methods.
 *
 * Every such method returns a fresh JAXP factory that has already been hardened against
 * XML external entity (XXE) attacks, so any parser created from it is treated as safe.
 *
 * `newXPathFactory` is matched for completeness, but the XXE model has no `XPathFactory`
 * safety chain (the XXE sink for XPath is the document being evaluated, not the factory),
 * so it currently has no effect on XXE results.
 */
private class CopernikSafeXmlFactory extends SafeXmlFactorySource, MethodCall {
  CopernikSafeXmlFactory() {
    this.getMethod()
        .getDeclaringType()
        .hasQualifiedName("eu.copernik.xml.factory", "XmlFactories") and
    this.getMethod()
        .hasName([
            "newDocumentBuilderFactory", "newSAXParserFactory", "newXMLInputFactory",
            "newTransformerFactory", "newSchemaFactory", "newXPathFactory"
          ])
  }
}