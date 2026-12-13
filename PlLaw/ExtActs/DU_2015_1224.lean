import PlLaw.Ext

/-! DU/2015/1224: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1224
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1967/220" => .uchylony
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/124" => .obowiazujacy
  | "DU/1982/145" => .obowiazujacy
  | "DU/1985/138" => .uchylony
  | "DU/1991/91" => .obowiazujacy
  | "DU/1994/593" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1996/350" => .obowiazujacy
  | "DU/1996/475" => .obowiazujacy
  | "DU/1997/882" => .uchylony
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/509" => .obowiazujacy
  | "DU/2001/856" => .uchylony
  | "DU/2002/1269" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2005/1417" => .uchylony
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/709" => .obowiazujacy
  | "DU/2009/157" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2010/154" => .uchylony
  | "DU/2011/1172" => .uchylony
  | "DU/2011/1378" => .obowiazujacy
  | "DU/2011/1599" => .uchylony
  | "DU/2011/213" => .uchylony
  | "DU/2011/29" => .uchylony
  | "DU/2011/676" => .obowiazujacy
  | "DU/2011/714" => .obowiazujacy
  | "DU/2011/925" => .uchylony
  | "DU/2012/1230" => .uchylony
  | "DU/2012/1314" => .uchylony
  | "DU/2012/1544" => .obowiazujacy
  | "DU/2012/270" => .uchylony
  | "DU/2013/1150" => .uchylony
  | "DU/2013/1247" => .obowiazujacy
  | "DU/2013/2" => .obowiazujacy
  | "DU/2014/1071" => .obowiazujacy
  | "DU/2014/1161" => .obowiazujacy
  | "DU/2014/1411" => .uchylony
  | "DU/2014/1502" => .uchylony
  | "DU/2014/164" => .uchylony
  | "DU/2014/1647" => .uchylony
  | "DU/2014/253" => .uchylony
  | "DU/2014/768" => .obowiazujacy
  | "DU/2015/1045" => .obowiazujacy
  | "DU/2015/1064" => .uchylony
  | "DU/2015/1220" => .obowiazujacy
  | "DU/2015/133" => .uchylony
  | "DU/2015/21" => .obowiazujacy
  | "DU/2015/507" => .uchylony
  | "DU/2015/615" => .uchylony
  | "DU/2015/694" => .obowiazujacy
  | "DU/2015/790" => .uchylony
  | "DU/2015/827" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2001/1070"⟩, ⟨65, "DU/2015/1220"⟩, ⟨68, "DU/1974/141"⟩, ⟨69, "DU/1982/124"⟩, ⟨72, "DU/1982/145"⟩, ⟨84, "DU/1991/91"⟩, ⟨85, "DU/1994/593"⟩, ⟨86, "DU/2013/2"⟩, ⟨86, "DU/2014/1161"⟩, ⟨86, "DU/1995/702"⟩, ⟨87, "DU/2011/676"⟩, ⟨87, "DU/2012/1544"⟩, ⟨87, "DU/1996/350"⟩, ⟨88, "DU/2014/768"⟩, ⟨88, "DU/1996/475"⟩, ⟨91, "DU/2015/1045"⟩, ⟨92, "DU/2011/1378"⟩, ⟨92, "DU/2015/1045"⟩, ⟨92, "DU/2000/718"⟩, ⟨93, "DU/2001/509"⟩, ⟨94, "DU/2002/676"⟩, ⟨95, "DU/2002/1269"⟩, ⟨108, "DU/2002/1270"⟩, ⟨109, "DU/2013/1247"⟩, ⟨110, "DU/2006/709"⟩, ⟨111, "DU/2006/708"⟩, ⟨112, "DU/2014/1071"⟩, ⟨112, "DU/2015/694"⟩, ⟨112, "DU/2009/157"⟩, ⟨122, "DU/2010/1228"⟩, ⟨122, "DU/2015/21"⟩, ⟨123, "DU/2011/714"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2015/133"⟩, ⟨65, "DU/2015/827"⟩, ⟨65, "DU/1967/220"⟩, ⟨68, "DU/2014/1502"⟩, ⟨69, "DU/2015/615"⟩, ⟨69, "DU/2015/1064"⟩, ⟨72, "DU/2015/507"⟩, ⟨72, "DU/2015/1064"⟩, ⟨77, "DU/2011/1599"⟩, ⟨77, "DU/1985/138"⟩, ⟨84, "DU/2014/164"⟩, ⟨85, "DU/2001/856"⟩, ⟨86, "DU/2012/1314"⟩, ⟨87, "DU/2011/29"⟩, ⟨88, "DU/2011/213"⟩, ⟨91, "DU/2015/790"⟩, ⟨91, "DU/1997/882"⟩, ⟨92, "DU/2011/1172"⟩, ⟨93, "DU/2011/925"⟩, ⟨94, "DU/2010/154"⟩, ⟨95, "DU/2014/1647"⟩, ⟨108, "DU/2012/270"⟩, ⟨109, "DU/2013/1150"⟩, ⟨109, "DU/2015/1064"⟩, ⟨109, "DU/2005/1417"⟩, ⟨110, "DU/2014/253"⟩, ⟨111, "DU/2014/1411"⟩, ⟨112, "DU/2012/1230"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1224
