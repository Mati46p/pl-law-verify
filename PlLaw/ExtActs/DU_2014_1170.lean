import PlLaw.Ext

/-! DU/2014/1170: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_1170
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/19" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1994/535" => .obowiazujacy
  | "DU/2001/1450" => .uchylony
  | "DU/2002/225" => .uchylony
  | "DU/2011/1375" => .uchylony
  | "DU/2013/262" => .uchylony
  | "DU/2014/191" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/1991/425"⟩, ⟨13, "DU/1994/535"⟩, ⟨44, "DU/1982/19"⟩, ⟨51, "DU/1982/19"⟩, ⟨52, "DU/1982/19"⟩, ⟨55, "DU/1982/19"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨13, "DU/2011/1375"⟩, ⟨44, "DU/2014/191"⟩, ⟨107, "DU/2013/262"⟩, ⟨107, "DU/2001/1450"⟩, ⟨128, "DU/2002/225"⟩, ⟨130, "DU/2002/225"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_1170
