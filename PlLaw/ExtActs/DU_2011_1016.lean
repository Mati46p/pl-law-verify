import PlLaw.Ext

/-! DU/2011/1016: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_1016
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1967/220" => .uchylony
  | "DU/1983/173" => .obowiazujacy
  | "DU/1983/207" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/178" => .uchylony
  | "DU/1991/31" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/740" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/884" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/1178" => .uchylony
  | "DU/1999/930" => .obowiazujacy
  | "DU/2001/353" => .obowiazujacy
  | "DU/2001/43" => .obowiazujacy
  | "DU/2001/628" => .uchylony
  | "DU/2002/110" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1178" => .obowiazujacy
  | "DU/2002/1671" => .uchylony
  | "DU/2003/1188" => .uchylony
  | "DU/2003/1299" => .uchylony
  | "DU/2003/1750" => .uchylony
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/1205" => .obowiazujacy
  | "DU/2004/1207" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2004/1807" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/2268" => .uchylony
  | "DU/2004/2416" => .uchylony
  | "DU/2004/2681" => .uchylony
  | "DU/2004/386" => .obowiazujacy
  | "DU/2004/76" => .obowiazujacy
  | "DU/2004/94" => .uchylony
  | "DU/2004/962" => .uchylony
  | "DU/2005/1221" => .uchylony
  | "DU/2005/1468" => .uchylony
  | "DU/2005/1494" => .uchylony
  | "DU/2005/1495" => .uchylony
  | "DU/2005/60" => .uchylony
  | "DU/2005/908" => .uchylony
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2006/1539" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2006/379" => .obowiazujacy
  | "DU/2006/696" => .uchylony
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/857" => .uchylony
  | "DU/2006/992" => .uchylony
  | "DU/2007/1033" => .obowiazujacy
  | "DU/2007/1378" => .obowiazujacy
  | "DU/2007/1702" => .uchylony
  | "DU/2007/271" => .uchylony
  | "DU/2007/277" => .uchylony
  | "DU/2007/343" => .obowiazujacy
  | "DU/2007/589" => .obowiazujacy
  | "DU/2007/661" => .obowiazujacy
  | "DU/2007/765" => .uchylony
  | "DU/2008/1027" => .uchylony
  | "DU/2008/1056" => .obowiazujacy
  | "DU/2008/1159" => .uchylony
  | "DU/2008/1368" => .obowiazujacy
  | "DU/2008/1656" => .obowiazujacy
  | "DU/2008/274" => .obowiazujacy
  | "DU/2008/415" => .uchylony
  | "DU/2008/849" => .uchylony
  | "DU/2009/11" => .obowiazujacy
  | "DU/2009/1241" => .obowiazujacy
  | "DU/2009/1323" => .uchylony
  | "DU/2009/1585" => .uchylony
  | "DU/2009/666" => .obowiazujacy
  | "DU/2009/68" => .uchylony
  | "DU/2009/7" => .uchylony
  | "DU/2009/768" => .uchylony
  | "DU/2009/799" => .obowiazujacy
  | "DU/2010/1014" => .obowiazujacy
  | "DU/2010/1243" => .uchylony
  | "DU/2010/1447" => .uchylony
  | "DU/2010/1486" => .obowiazujacy
  | "DU/2010/189" => .uchylony
  | "DU/2010/530" => .obowiazujacy
  | "DU/2010/593" => .uchylony
  | "DU/2010/613" => .uchylony
  | "DU/2010/857" => .obowiazujacy
  | "DU/2010/914" => .uchylony
  | "DU/2011/1015" => .obowiazujacy
  | "DU/2011/112" => .obowiazujacy
  | "DU/2011/235" => .obowiazujacy
  | "DU/2011/398" => .obowiazujacy
  | "DU/2011/458" => .obowiazujacy
  | "DU/2011/622" => .obowiazujacy
  | "DU/2011/626" => .uchylony
  | "DU/2011/675" => .uchylony
  | "DU/2011/677" => .obowiazujacy
  | "DU/2011/690" => .uchylony
  | "DU/2011/698" => .uchylony
  | "DU/2011/721" => .uchylony
  | "DU/2011/764" => .obowiazujacy
  | "DU/2011/780" => .obowiazujacy
  | "DU/2011/808" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2011/897" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1995/702"⟩, ⟨42, "DU/1983/173"⟩, ⟨43, "DU/2011/398"⟩, ⟨43, "DU/2011/458"⟩, ⟨43, "DU/2011/887"⟩, ⟨43, "DU/1983/207"⟩, ⟨46, "DU/1990/179"⟩, ⟨47, "DU/2011/677"⟩, ⟨47, "DU/2011/1015"⟩, ⟨47, "DU/1990/462"⟩, ⟨48, "DU/1991/31"⟩, ⟨52, "DU/1991/400"⟩, ⟨53, "DU/1995/439"⟩, ⟨54, "DU/1997/602"⟩, ⟨58, "DU/1997/740"⟩, ⟨59, "DU/1997/776"⟩, ⟨62, "DU/1997/934"⟩, ⟨63, "DU/1997/884"⟩, ⟨64, "DU/1997/926"⟩, ⟨65, "DU/1998/887"⟩, ⟨72, "DU/1999/930"⟩, ⟨74, "DU/2001/43"⟩, ⟨75, "DU/2001/353"⟩, ⟨77, "DU/2002/110"⟩, ⟨78, "DU/2002/1112"⟩, ⟨81, "DU/2002/1178"⟩, ⟨89, "DU/2003/2255"⟩, ⟨90, "DU/2004/76"⟩, ⟨97, "DU/2004/386"⟩, ⟨99, "DU/2004/1205"⟩, ⟨100, "DU/2004/1207"⟩, ⟨111, "DU/2004/2135"⟩, ⟨122, "DU/2007/661"⟩, ⟨122, "DU/2011/622"⟩, ⟨143, "DU/2006/379"⟩, ⟨143, "DU/2011/622"⟩, ⟨144, "DU/2006/708"⟩, ⟨145, "DU/2006/1225"⟩, ⟨151, "DU/2006/1539"⟩, ⟨151, "DU/2008/1056"⟩, ⟨151, "DU/2008/1368"⟩, ⟨151, "DU/2009/11"⟩, ⟨152, "DU/2006/1635"⟩, ⟨155, "DU/2007/343"⟩, ⟨156, "DU/2007/589"⟩, ⟨157, "DU/2007/1033"⟩, ⟨157, "DU/2011/622"⟩, ⟨158, "DU/2007/1378"⟩, ⟨159, "DU/2008/274"⟩, ⟨159, "DU/2011/398"⟩, ⟨160, "DU/2009/11"⟩, ⟨163, "DU/2008/1656"⟩, ⟨163, "DU/2011/398"⟩, ⟨163, "DU/2011/808"⟩, ⟨166, "DU/2009/666"⟩, ⟨166, "DU/2011/897"⟩, ⟨171, "DU/2009/799"⟩, ⟨171, "DU/2010/1486"⟩, ⟨172, "DU/2009/1241"⟩, ⟨174, "DU/2010/530"⟩, ⟨177, "DU/2010/857"⟩, ⟨177, "DU/2010/1014"⟩, ⟨178, "DU/2011/112"⟩, ⟨182, "DU/2011/235"⟩, ⟨182, "DU/2011/764"⟩, ⟨184, "DU/2011/780"⟩, ⟨185, "DU/2011/897"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2004/2681"⟩, ⟨41, "DU/2004/2416"⟩, ⟨41, "DU/1967/220"⟩, ⟨42, "DU/2011/698"⟩, ⟨43, "DU/2009/768"⟩, ⟨46, "DU/2007/277"⟩, ⟨47, "DU/2011/675"⟩, ⟨48, "DU/2010/613"⟩, ⟨51, "DU/1991/178"⟩, ⟨52, "DU/2009/68"⟩, ⟨54, "DU/2005/908"⟩, ⟨58, "DU/2005/1221"⟩, ⟨59, "DU/2011/721"⟩, ⟨62, "DU/2010/189"⟩, ⟨63, "DU/2004/2268"⟩, ⟨64, "DU/2005/60"⟩, ⟨65, "DU/2009/1585"⟩, ⟨72, "DU/2007/765"⟩, ⟨73, "DU/1999/1178"⟩, ⟨74, "DU/2006/857"⟩, ⟨76, "DU/2010/1243"⟩, ⟨76, "DU/2001/628"⟩, ⟨78, "DU/2006/696"⟩, ⟨82, "DU/2002/1671"⟩, ⟨83, "DU/2008/1159"⟩, ⟨83, "DU/2003/1188"⟩, ⟨87, "DU/2007/271"⟩, ⟨87, "DU/2003/1299"⟩, ⟨88, "DU/2010/593"⟩, ⟨88, "DU/2003/1750"⟩, ⟨89, "DU/2006/992"⟩, ⟨91, "DU/2008/849"⟩, ⟨91, "DU/2004/94"⟩, ⟨97, "DU/2007/1702"⟩, ⟨98, "DU/2004/962"⟩, ⟨103, "DU/2008/415"⟩, ⟨103, "DU/2004/1001"⟩, ⟨104, "DU/2010/1447"⟩, ⟨104, "DU/2004/1807"⟩, ⟨108, "DU/2004/1800"⟩, ⟨111, "DU/2008/1027"⟩, ⟨122, "DU/2005/1494"⟩, ⟨126, "DU/2005/1495"⟩, ⟨142, "DU/2005/1468"⟩, ⟨145, "DU/2010/914"⟩, ⟨158, "DU/2009/7"⟩, ⟨160, "DU/2011/626"⟩, ⟨160, "DU/2011/690"⟩, ⟨173, "DU/2009/1323"⟩, ⟨183, "DU/2011/690"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_1016
