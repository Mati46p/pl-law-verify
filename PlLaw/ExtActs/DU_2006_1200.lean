import PlLaw.Ext

/-! DU/2006/1200: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_1200
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/2001/25" => .obowiazujacy
  | "DU/2001/43" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2004/293" => .uchylony
  | "DU/2004/622" => .obowiazujacy
  | "DU/2006/1199" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2016/542" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨16, "DU/2018/646"⟩, ⟨19, "DU/2001/25"⟩, ⟨22, "DU/2006/1199"⟩, ⟨23, "DU/2006/1199"⟩, ⟨33, "DU/2006/1199"⟩, ⟨35, "DU/2015/478"⟩, ⟨36, "DU/2015/478"⟩, ⟨41, "DU/1997/602"⟩, ⟨42, "DU/1997/602"⟩, ⟨51, "DU/2016/542"⟩, ⟨55, "DU/2006/1199"⟩, ⟨57, "DU/2006/1199"⟩, ⟨58, "DU/2006/1199"⟩, ⟨59, "DU/2001/43"⟩, ⟨64, "DU/2009/11"⟩, ⟨65, "DU/2009/11"⟩, ⟨123, "DU/2001/627"⟩, ⟨164, "DU/2004/622"⟩, ⟨216, "DU/2001/25"⟩, ⟨217, "DU/2018/1668"⟩, ⟨221, "DU/2009/11"⟩, ⟨222, "DU/2009/11"⟩, ⟨271, "DU/2001/25"⟩, ⟨272, "DU/2001/25"⟩, ⟨286, "DU/2018/646"⟩, ⟨294, "DU/1997/348"⟩, ⟨403, "DU/2002/1204"⟩, ⟨471, "DU/2018/646"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨585, "DU/2004/293"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_1200
