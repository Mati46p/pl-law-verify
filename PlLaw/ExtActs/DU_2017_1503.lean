import PlLaw.Ext

/-! DU/2017/1503: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_1503
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1990/223" => .uchylony
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/810" => .uchylony
  | "DU/2001/83" => .uchylony
  | "DU/2004/177" => .uchylony
  | "DU/2004/535" => .obowiazujacy
  | "DU/2004/76" => .obowiazujacy
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨77, "DU/2016/1947"⟩, ⟨261, "DU/2006/1225"⟩, ⟨307, "DU/2004/76"⟩, ⟨359, "DU/2004/76"⟩, ⟨450, "DU/2004/535"⟩, ⟨451, "DU/2004/535"⟩, ⟨455, "DU/2004/535"⟩, ⟨456, "DU/2004/535"⟩, ⟨457, "DU/2004/535"⟩, ⟨470, "DU/2001/1148"⟩, ⟨474, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨288, "DU/2004/177"⟩, ⟨482, "DU/1990/223"⟩, ⟨483, "DU/2001/83"⟩, ⟨484, "DU/2001/810"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_1503
