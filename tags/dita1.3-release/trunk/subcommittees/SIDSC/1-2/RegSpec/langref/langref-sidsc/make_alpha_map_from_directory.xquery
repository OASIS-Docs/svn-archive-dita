(: Generate system of topicheads and topicrefs that group a set of topics within a directory
   alphabetically by title value.

   This query is for use with Saxon 9 as it depends on Saxon's extension to the collection()
   function that lets you use a directory as the collection.
:)

declare function local:getParent($sourcePath as xs:string) as xs:string {
  let $tokens := 
      for $token in tokenize($sourcePath, '/')[position() < last()]
          return $token
  return string-join($tokens, "/")
};

declare function local:analyzePathTokens($sourceTokens as xs:string*, $targetTokens as xs:string*, $resultTokens as xs:string*) as xs:string* {
if (count($sourceTokens) = 0 and count($targetTokens) = 0)
                  then $resultTokens
                  else if (count($sourceTokens) = 0) 
                          then ($resultTokens, $targetTokens)
                          else if (string($sourceTokens[1]) != string($targetTokens[1]))
                                  then local:analyzePathTokens($sourceTokens[position() > 1], $targetTokens, ($resultTokens, '..'))
                                  else local:analyzePathTokens($sourceTokens[position() > 1], $targetTokens[position() > 1], $resultTokens)
};

declare function local:getRelativePath($source as xs:string, $target as xs:string) as xs:string {
    
    let $sourceTokens := tokenize((if (starts-with($source, '/')) then substring-after($source, '/') else $source), '/')
    let $targetTokens := tokenize((if (starts-with($target, '/')) then substring-after($target, '/') else $target), '/')
    return if ((count($sourceTokens) > 0 and 
                count($targetTokens) > 0) and 
               (($sourceTokens[1] != $targetTokens[1]) and 
                (contains($sourceTokens[1], ':') or contains($targetTokens[1], ':'))))
       then $target
       else string-join(local:analyzePathTokens($sourceTokens, $targetTokens, ()), '/')
};

(: This function tries to format a topic's title appropriately when there are 
   subelements. Can be replaced or refined to handle specializations.
 :)
declare function local:formatTitleString($titleElem as element()) as xs:string* {
  if (count($titleElem/element()) = 0) 
     then string($titleElem)
     else for $node in $titleElem/node()
               return typeswitch($node)
                 case $n as element() 
                    return if (count($n/preceding-sibling::*) > 0) then concat('&#x2014;', $n) else string($n)
                 default return $node
};

(: Returns the grouping key for title. :)
declare function local:getGroupingKey($titleElem as element()) as xs:string {
    if (contains($titleElem, ":"))
      then substring(substring-after($titleElem, ":"), 1, 1)
      else substring($titleElem, 1,1)
};

(:=============================================
  Start of query business logic
  ============================================= :)
  
<topichead navtitle="result">
{

let $inputDir := local:getParent(base-uri(.))
let $parentDir := local:getParent($inputDir)

let $docs := collection(concat($inputDir, "?select=*.xml;parser=ro.sync.xml.parser.CatalogEnabledXMLReader"))

let $titleElems := 
    for $doc in $docs
        return $doc/*/*[contains(@class, ' topic/title ')]
    
let $groupKeys := distinct-values(for $elem in $titleElems return local:getGroupingKey($elem))

return 
  for $key in $groupKeys
      order by $key
      return <topichead navtitle="{$key}"> 
      {
        for $elem in $titleElems
            where local:getGroupingKey($elem) = $key
            order by string($elem)
            return <topicref href="{local:getRelativePath($parentDir, document-uri(root($elem)))}" navtitle="{local:formatTitleString($elem)}"/>
      }
      </topichead>
}
</topichead>
 
 
