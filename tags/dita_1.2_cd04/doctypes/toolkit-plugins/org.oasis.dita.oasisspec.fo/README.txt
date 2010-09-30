OASIS specification template plugin

provides the formatting described at http://docs.oasis-open.org/templates/ for use in OASIS specifications.

This plugin is managed on the OASIS DITA TC SVN repository.

This plugin borrows heavily from another plugin, org.oasis.dita.ditaspec.fo, which is available for the "white paper" template. It was created by Tony Self.

==================================
Version history

v1 - initial creation (seth park)



==================================
Known issues



==================================
User instructions



==================================
Implementor notes:

add:

<param name="customization.dir"
        location="${spec.fo.plugin.dir}/Customization"/>

to
 
./build_dita_spec2pdf_base.xml 

 
