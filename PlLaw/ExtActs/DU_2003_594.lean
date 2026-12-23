import PlLaw.Ext

/-! DU/2003/594: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_594
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1997/940" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/226" => .obowiazujacy
  | "DU/2011/1386" => .obowiazujacy
  | "DU/2016/1202" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2019/1572" => .obowiazujacy
  | "DU/2025/1846" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/1997/939"⟩, ⟨10, "DU/2019/1572"⟩, ⟨12, "DU/1997/939"⟩, ⟨14, "DU/1997/939"⟩, ⟨14, "DU/2011/1386"⟩, ⟨19, "DU/1997/939"⟩, ⟨28, "DU/1997/939"⟩, ⟨29, "DU/1997/939"⟩, ⟨30, "DU/2010/226"⟩, ⟨31, "DU/2025/1846"⟩, ⟨32, "DU/2003/535"⟩, ⟨35, "DU/1997/939"⟩, ⟨44, "DU/2004/1546"⟩, ⟨52, "DU/1997/484"⟩, ⟨55, "DU/2016/2259"⟩, ⟨56, "DU/2016/2259"⟩, ⟨57, "DU/2016/2259"⟩, ⟨58, "DU/2016/2259"⟩, ⟨58, "DU/1997/939"⟩, ⟨59, "DU/2004/1546"⟩, ⟨60, "DU/2016/1202"⟩, ⟨61, "DU/2016/2259"⟩, ⟨62, "DU/2004/1546"⟩, ⟨62, "DU/2007/331"⟩, ⟨65, "DU/2006/1119"⟩, ⟨66, "DU/2011/1386"⟩, ⟨67, "DU/1997/939"⟩, ⟨70, "DU/2011/1386"⟩, ⟨77, "DU/2005/1538"⟩, ⟨80, "DU/1997/939"⟩, ⟨83, "DU/2011/1386"⟩, ⟨88, "DU/1997/484"⟩, ⟨89, "DU/1997/939"⟩, ⟨121, "DU/2009/1240"⟩, ⟨123, "DU/2009/1240"⟩, ⟨128, "DU/1997/939"⟩, ⟨148, "DU/1997/940"⟩, ⟨198, "DU/1997/939"⟩, ⟨218, "DU/2016/1202"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_594
