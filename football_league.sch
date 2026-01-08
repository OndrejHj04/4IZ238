<?xml version="1.0" encoding="UTF-8"?>
<sch:schema xmlns:sch="http://purl.oclc.org/dsdl/schematron" queryBinding="xslt2"
    xmlns:sqf="http://www.schematron-quickfix.com/validator/process">
    
    <sch:ns prefix="cfl" uri="http://hajo01.cz/czech-football-league"/>
    
    <sch:pattern>
      <sch:rule context="cfl:team">
        <sch:assert test="cfl:players/cfl:player[@pid = current()/cfl:captain/@pid]">
        Kapitán (pid=<sch:value-of select="cfl:captain/@pid"/>) musí být hráčem týmu <sch:value-of select="cfl:name"/>.
        </sch:assert>
      </sch:rule>
      
      <sch:rule context="cfl:founded">
        <sch:assert test=". &lt;= year-from-date(current-date())">
          Rok založení (<sch:value-of select="."/>) nemůže být v budoucnosti.
        </sch:assert>
      </sch:rule>
    </sch:pattern>
    
</sch:schema>