Last update from Robert May 12 2015:

In-process update of toolkit plugins to work with DITA-OT 2.0.

Ant file to drive the build is unchanged but copied here to keep with plugins.

To use the DITA 1.3 doctypes, I've copied the SVN directory 
doctypes/src/1.3/dtd/
into the OASIS 1.2 plugin, after deleting the 1.3 directory (thus dtd/ replaces dtd/)
plugins/org.oasis-open.dita.v1_2/dtd/

Code updates so far:
* Updates to remove calls to old Ant targets / XSL templates.
* XHTML build: now getting successful build for all targets.
* CHM build: now getting successful build for all targets.

Known things to test / fix:
* PDF: have not really tested except to see build fails with simple map and transtype pdf_oasis
* CHM (presumably XHTML): topic numbering is off
* CHM: "Examples of keys" is missing child links
* CHM: in "Examples of keys", subtopics have bad titles in the TOC
