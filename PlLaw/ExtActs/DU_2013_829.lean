import PlLaw.Ext

/-! DU/2013/829: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2013_829
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1971/114" => .obowiazujacy
  | "DU/1982/124" => .obowiazujacy
  | "DU/1982/145" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1991/91" => .obowiazujacy
  | "DU/1997/539" => .obowiazujacy
  | "DU/1997/740" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/882" => .uchylony
  | "DU/1997/884" => .obowiazujacy
  | "DU/1998/1125" => .obowiazujacy
  | "DU/1999/549" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/43" => .obowiazujacy
  | "DU/2002/1069" => .obowiazujacy
  | "DU/2002/110" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2003/1750" => .uchylony
  | "DU/2004/1001" => .uchylony
  | "DU/2004/2268" => .uchylony
  | "DU/2004/2572" => .uchylony
  | "DU/2005/1221" => .uchylony
  | "DU/2005/1365" => .uchylony
  | "DU/2006/857" => .uchylony
  | "DU/2007/850" => .obowiazujacy
  | "DU/2008/1158" => .uchylony
  | "DU/2009/1188" => .uchylony
  | "DU/2009/157" => .obowiazujacy
  | "DU/2009/504" => .obowiazujacy
  | "DU/2010/1287" => .uchylony
  | "DU/2010/593" => .uchylony
  | "DU/2010/65" => .uchylony
  | "DU/2010/651" => .uchylony
  | "DU/2010/857" => .obowiazujacy
  | "DU/2011/1192" => .obowiazujacy
  | "DU/2011/1376" => .uchylony
  | "DU/2011/151" => .obowiazujacy
  | "DU/2011/639" => .uchylony
  | "DU/2011/659" => .obowiazujacy
  | "DU/2011/675" => .uchylony
  | "DU/2011/814" => .obowiazujacy
  | "DU/2012/1265" => .uchylony
  | "DU/2012/1544" => .obowiazujacy
  | "DU/2012/572" => .uchylony
  | "DU/2012/576" => .uchylony
  | "DU/2012/642" => .uchylony
  | "DU/2012/759" => .obowiazujacy
  | "DU/2012/908" => .obowiazujacy
  | "DU/2012/933" => .uchylony
  | "DU/2013/482" => .uchylony
  | "DU/2013/611" => .uchylony
  | "DU/2013/628" => .obowiazujacy
  | "DU/2013/674" => .uchylony
  | "DU/2013/675" => .obowiazujacy
  | "DU/2013/805" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1971/114"⟩, ⟨5, "DU/1982/124"⟩, ⟨51, "DU/1982/145"⟩, ⟨100, "DU/2013/805"⟩, ⟨100, "DU/1989/163"⟩, ⟨113, "DU/1990/462"⟩, ⟨116, "DU/1991/91"⟩, ⟨187, "DU/2012/908"⟩, ⟨187, "DU/1997/539"⟩, ⟨188, "DU/1997/741"⟩, ⟨250, "DU/1997/740"⟩, ⟨278, "DU/1997/884"⟩, ⟨320, "DU/2012/759"⟩, ⟨320, "DU/2012/1544"⟩, ⟨370, "DU/2011/659"⟩, ⟨370, "DU/2011/1192"⟩, ⟨370, "DU/1998/1125"⟩, ⟨373, "DU/1999/549"⟩, ⟨379, "DU/2001/43"⟩, ⟨383, "DU/2002/110"⟩, ⟨393, "DU/2001/1371"⟩, ⟨402, "DU/2002/1112"⟩, ⟨403, "DU/2002/1069"⟩, ⟨407, "DU/2013/675"⟩, ⟨425, "DU/2007/690"⟩, ⟨425, "DU/2009/157"⟩, ⟨426, "DU/2007/850"⟩, ⟨436, "DU/2013/628"⟩, ⟨436, "DU/2009/504"⟩, ⟨440, "DU/2010/857"⟩, ⟨443, "DU/2011/151"⟩, ⟨452, "DU/2011/814"⟩, ⟨498, "DU/1991/425"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2013/482"⟩, ⟨5, "DU/2009/1188"⟩, ⟨51, "DU/2010/65"⟩, ⟨100, "DU/2010/1287"⟩, ⟨113, "DU/2011/675"⟩, ⟨116, "DU/2008/1158"⟩, ⟨187, "DU/2012/642"⟩, ⟨188, "DU/2010/651"⟩, ⟨250, "DU/2005/1221"⟩, ⟨278, "DU/2004/2268"⟩, ⟨320, "DU/2011/1376"⟩, ⟨320, "DU/1997/882"⟩, ⟨370, "DU/2011/639"⟩, ⟨373, "DU/2012/576"⟩, ⟨379, "DU/2006/857"⟩, ⟨393, "DU/2012/1265"⟩, ⟨402, "DU/2012/933"⟩, ⟨406, "DU/2010/593"⟩, ⟨406, "DU/2003/1750"⟩, ⟨407, "DU/2013/674"⟩, ⟨407, "DU/2004/1001"⟩, ⟨421, "DU/2012/572"⟩, ⟨421, "DU/2005/1365"⟩, ⟨436, "DU/2013/611"⟩, ⟨498, "DU/2004/2572"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2013_829
