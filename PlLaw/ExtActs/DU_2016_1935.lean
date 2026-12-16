import PlLaw.Ext

/-! DU/2016/1935: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_1935
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2006/1077" => .obowiazujacy
  | "DU/2015/1166" => .obowiazujacy
  | "DU/2015/1259" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2015/233" => .uchylony
  | "DU/2015/978" => .obowiazujacy
  | "DU/2016/1578" => .uchylony
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/1907" => .uchylony
  | "DU/2016/7" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2001/1371"⟩, ⟨30, "DU/2016/1579"⟩, ⟨30, "DU/2000/1037"⟩, ⟨31, "DU/2006/1077"⟩, ⟨32, "DU/2015/978"⟩, ⟨32, "DU/2015/1166"⟩, ⟨32, "DU/2015/1259"⟩, ⟨32, "DU/2015/1844"⟩, ⟨32, "DU/2003/535"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/1907"⟩, ⟨30, "DU/2016/1578"⟩, ⟨31, "DU/2016/7"⟩, ⟨32, "DU/2015/233"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1935
