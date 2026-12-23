import PlLaw.Ext

/-! DU/2004/895: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_895
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/131" => .obowiazujacy
  | "DU/1995/243" => .obowiazujacy
  | "DU/2000/1156" => .uchylony
  | "DU/2001/1085" => .obowiazujacy
  | "DU/2001/1197" => .obowiazujacy
  | "DU/2001/1368" => .obowiazujacy
  | "DU/2001/1545" => .obowiazujacy
  | "DU/2001/43" => .obowiazujacy
  | "DU/2002/1361" => .uchylony
  | "DU/2002/1672" => .uchylony
  | "DU/2002/2060" => .obowiazujacy
  | "DU/2002/365" => .obowiazujacy
  | "DU/2003/1502" => .uchylony
  | "DU/2003/1652" => .obowiazujacy
  | "DU/2003/1936" => .obowiazujacy
  | "DU/2003/2049" => .obowiazujacy
  | "DU/2003/2277" => .obowiazujacy
  | "DU/2003/2278" => .uchylony
  | "DU/2004/41" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2002/2060"⟩, ⟨0, "DU/2003/1936"⟩, ⟨0, "DU/2004/41"⟩, ⟨36, "DU/2003/1652"⟩, ⟨36, "DU/2004/41"⟩, ⟨36, "DU/1991/131"⟩, ⟨39, "DU/1995/243"⟩, ⟨39, "DU/2001/1197"⟩, ⟨39, "DU/2001/1368"⟩, ⟨45, "DU/2001/43"⟩, ⟨45, "DU/2001/1085"⟩, ⟨45, "DU/2003/2049"⟩, ⟨45, "DU/2004/41"⟩, ⟨48, "DU/2001/1545"⟩, ⟨48, "DU/2002/365"⟩, ⟨48, "DU/2003/2277"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2000/1156"⟩, ⟨0, "DU/2003/2278"⟩, ⟨36, "DU/2003/1502"⟩, ⟨39, "DU/2000/1156"⟩, ⟨39, "DU/2002/1361"⟩, ⟨45, "DU/2002/1672"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_895
