@echo off

REM batch file to create the proper directory structure and content
REM for each DITA 1.3 package.
REM Grammar files still need to ensure proper version, link, and date in headers.
REM NOTE: there are very likely more efficient ways to do this.

echo ---------------------------------------------
echo Batch file to build grammar file packages for OASIS DITA 1.3.
echo Usage:
echo buildgrammar.bat packageNameAndVersion
echo ---------------------------------------------
echo Example: to build open standard copy, use:
echo buildgrammar.bat dita-v1.3-os

IF [%1] == [] GOTO BAD_INPUT
SET filename_prefix=%1
REM Expecting either "-complete" or "" for %2
SET complete=%2

SET baseditapkg=%filename_prefix%-part1-base%complete%-grammars
SET tempbaseditapkg=temp\%baseditapkg%
SET tcditapkg=%filename_prefix%-part2-tech-content%complete%-grammars
SET temptcditapkg=temp\%tcditapkg%
SET allditapkg=%filename_prefix%-part3-all-inclusive%complete%-grammars
SET tempallditapkg=temp\%allditapkg%

mkdir temp
mkdir %tempbaseditapkg%
mkdir %tempbaseditapkg%\dtd
mkdir %tempbaseditapkg%\rng
mkdir %tempbaseditapkg%\schema
mkdir %tempbaseditapkg%\schema-url
mkdir %tempbaseditapkg%\dtd\subjectScheme
mkdir %tempbaseditapkg%\rng\subjectScheme
mkdir %tempbaseditapkg%\schema\subjectScheme
mkdir %tempbaseditapkg%\schema-url\subjectScheme
mkdir %tempbaseditapkg%\dtd\subjectScheme\dtd
mkdir %tempbaseditapkg%\rng\subjectScheme\rng
mkdir %tempbaseditapkg%\schema\subjectScheme\xsd
mkdir %tempbaseditapkg%\schema-url\subjectScheme\xsd

echo Copying files for base package

copy catalog.xml %tempbaseditapkg%\
copy dtd\catalog-base.xml %tempbaseditapkg%\dtd\catalog.xml
xcopy dtd\base %tempbaseditapkg%\dtd\base\ /S /Q
xcopy dtd\ditaval %tempbaseditapkg%\dtd\ditaval\ /S /Q
copy dtd\subjectScheme\catalog-base.xml %tempbaseditapkg%\dtd\subjectScheme\catalog.xml
copy dtd\subjectScheme\dtd\classifyDomain* %tempbaseditapkg%\dtd\subjectScheme\dtd\
copy dtd\subjectScheme\dtd\subject* %tempbaseditapkg%\dtd\subjectScheme\dtd\

copy rng\catalog-base.xml %tempbaseditapkg%\rng\catalog.xml
xcopy rng\base %tempbaseditapkg%\rng\base\ /S /Q
xcopy rng\ditaval %tempbaseditapkg%\rng\ditaval\ /S /Q
copy rng\subjectScheme\catalog-base.xml %tempbaseditapkg%\rng\subjectScheme\catalog.xml
copy rng\subjectScheme\rng\classifyDomain* %tempbaseditapkg%\rng\subjectScheme\rng\
copy rng\subjectScheme\rng\subject* %tempbaseditapkg%\rng\subjectScheme\rng\

copy schema\catalog-base.xml %tempbaseditapkg%\schema\catalog.xml
xcopy schema\base %tempbaseditapkg%\schema\base\ /S /Q
xcopy schema\ditaval %tempbaseditapkg%\schema\ditaval\ /S /Q
copy schema\subjectScheme\catalog-base.xml %tempbaseditapkg%\schema\subjectScheme\catalog.xml
copy schema\subjectScheme\xsd\classifyDomain* %tempbaseditapkg%\schema\subjectScheme\xsd\
copy schema\subjectScheme\xsd\subject* %tempbaseditapkg%\schema\subjectScheme\xsd\

copy schema-url\catalog-base.xml %tempbaseditapkg%\schema-url\catalog.xml
xcopy schema-url\base %tempbaseditapkg%\schema-url\base\ /S /Q
xcopy schema-url\ditaval %tempbaseditapkg%\schema-url\ditaval\ /S /Q
copy schema-url\subjectScheme\catalog-base.xml %tempbaseditapkg%\schema-url\subjectScheme\catalog.xml
copy schema-url\subjectScheme\xsd\classifyDomain* %tempbaseditapkg%\schema-url\subjectScheme\xsd\
copy schema-url\subjectScheme\xsd\subject* %tempbaseditapkg%\schema-url\subjectScheme\xsd\

echo Copying files for technical content package

mkdir %temptcditapkg%
mkdir %temptcditapkg%\dtd
mkdir %temptcditapkg%\rng
mkdir %temptcditapkg%\schema
mkdir %temptcditapkg%\schema-url
mkdir %temptcditapkg%\dtd\subjectScheme
mkdir %temptcditapkg%\rng\subjectScheme
mkdir %temptcditapkg%\schema\subjectScheme
mkdir %temptcditapkg%\schema-url\subjectScheme
mkdir %temptcditapkg%\dtd\subjectScheme\dtd
mkdir %temptcditapkg%\rng\subjectScheme\rng
mkdir %temptcditapkg%\schema\subjectScheme\xsd
mkdir %temptcditapkg%\schema-url\subjectScheme\xsd

copy catalog.xml %temptcditapkg%\
copy dtd\catalog-technical-content.xml %temptcditapkg%\dtd\catalog.xml
xcopy dtd\base %temptcditapkg%\dtd\base\ /S /Q
xcopy dtd\ditaval %temptcditapkg%\dtd\ditaval\ /S /Q
copy dtd\subjectScheme\catalog.xml %temptcditapkg%\dtd\subjectScheme\catalog.xml
xcopy dtd\subjectScheme\dtd %temptcditapkg%\dtd\subjectScheme\dtd\ /S /Q
xcopy dtd\bookmap %temptcditapkg%\dtd\bookmap\ /S /Q
xcopy dtd\machineryIndustry %temptcditapkg%\dtd\machineryIndustry\ /S /Q
xcopy dtd\technicalContent %temptcditapkg%\dtd\technicalContent\ /S /Q
xcopy dtd\xnal %temptcditapkg%\dtd\xnal\ /S /Q

copy rng\catalog-technical-content.xml %temptcditapkg%\rng\catalog.xml
xcopy rng\base %temptcditapkg%\rng\base\ /S /Q
xcopy rng\ditaval %temptcditapkg%\rng\ditaval\ /S /Q
copy rng\subjectScheme\catalog.xml %temptcditapkg%\rng\subjectScheme\catalog.xml
xcopy rng\subjectScheme\rng %temptcditapkg%\rng\subjectScheme\rng\ /S /Q
xcopy rng\bookmap %temptcditapkg%\rng\bookmap\ /S /Q
xcopy rng\machineryIndustry %temptcditapkg%\rng\machineryIndustry\ /S /Q
xcopy rng\technicalContent %temptcditapkg%\rng\technicalContent\ /S /Q
xcopy rng\xnal %temptcditapkg%\rng\xnal\ /S /Q

copy schema\catalog-technical-content.xml %temptcditapkg%\schema\catalog.xml
xcopy schema\base %temptcditapkg%\schema\base\ /S /Q
xcopy schema\ditaval %temptcditapkg%\schema\ditaval\ /S /Q
copy schema\subjectScheme\catalog.xml %temptcditapkg%\schema\subjectScheme\catalog.xml
xcopy schema\subjectScheme\xsd %temptcditapkg%\schema\subjectScheme\xsd\ /S /Q
xcopy schema\bookmap %temptcditapkg%\schema\bookmap\ /S /Q
xcopy schema\machineryIndustry %temptcditapkg%\schema\machineryIndustry\ /S /Q
xcopy schema\technicalContent %temptcditapkg%\schema\technicalContent\ /S /Q
xcopy schema\xnal %temptcditapkg%\schema\xnal\ /S /Q

copy schema-url\catalog-technical-content.xml %temptcditapkg%\schema-url\catalog.xml
xcopy schema-url\base %temptcditapkg%\schema-url\base\ /S /Q
xcopy schema-url\ditaval %temptcditapkg%\schema-url\ditaval\ /S /Q
copy schema-url\subjectScheme\catalog.xml %temptcditapkg%\schema-url\subjectScheme\catalog.xml
xcopy schema-url\subjectScheme\xsd %temptcditapkg%\schema-url\subjectScheme\xsd\ /S /Q
xcopy schema-url\bookmap %temptcditapkg%\schema-url\bookmap\ /S /Q
xcopy schema-url\machineryIndustry %temptcditapkg%\schema-url\machineryIndustry\ /S /Q
xcopy schema-url\technicalContent %temptcditapkg%\schema-url\technicalContent\ /S /Q
xcopy schema-url\xnal %temptcditapkg%\schema-url\xnal\ /S /Q

echo Copying files for all inclusive package

mkdir %tempallditapkg%
xcopy %temptcditapkg% %tempallditapkg%\ /S /Q

del %tempallditapkg%\dtd\catalog.xml
copy dtd\catalog-all-inclusive.xml %tempallditapkg%\dtd\catalog.xml
del %tempallditapkg%\rng\catalog.xml
copy rng\catalog-all-inclusive.xml %tempallditapkg%\rng\catalog.xml
del %tempallditapkg%\schema\catalog.xml
copy schema\catalog-all-inclusive.xml %tempallditapkg%\schema\catalog.xml
del %tempallditapkg%\schema-url\catalog.xml
copy schema-url\catalog-all-inclusive.xml %tempallditapkg%\schema-url\catalog.xml

xcopy dtd\learning %tempallditapkg%\dtd\learning\ /S /Q
xcopy rng\learning %tempallditapkg%\rng\learning\ /S /Q
xcopy schema\learning %tempallditapkg%\schema\learning\ /S /Q
xcopy schema-url\learning %tempallditapkg%\schema-url\learning\ /S /Q

GOTO FINISH_OFF

:BAD_INPUT

echo ***********************************************
echo ***********************************************
echo Missing name of package, such as "dita-v1.3-os"

:FINISH_OFF
