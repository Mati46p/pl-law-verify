import PlLaw.Ext

/-! DU/2007/1219: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_1219
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1995/792" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2001/1229" => .uchylony
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/721" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/1399" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/340" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨7, "DU/2003/721"⟩, ⟨8, "DU/2009/340"⟩, ⟨75, "DU/1994/414"⟩, ⟨97, "DU/1995/792"⟩, ⟨98, "DU/2000/1037"⟩, ⟨150, "DU/2008/1227"⟩, ⟨152, "DU/2005/1399"⟩, ⟨156, "DU/2003/1568"⟩, ⟨158, "DU/2002/1112"⟩, ⟨163, "DU/2004/880"⟩, ⟨192, "DU/1994/414"⟩, ⟨215, "DU/1997/741"⟩, ⟨230, "DU/1997/741"⟩, ⟨237, "DU/2002/1270"⟩, ⟨242, "DU/1994/414"⟩, ⟨242, "DU/1960/168"⟩, ⟨243, "DU/1960/168"⟩, ⟨246, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨107, "DU/2004/177"⟩, ⟨223, "DU/2001/1229"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_1219
