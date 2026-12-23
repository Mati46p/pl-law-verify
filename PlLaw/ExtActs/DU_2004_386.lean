import PlLaw.Ext

/-! DU/2004/386: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_386
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1990/223" => .uchylony
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/810" => .uchylony
  | "DU/2001/83" => .uchylony
  | "DU/2004/535" => .obowiazujacy
  | "DU/2004/76" => .obowiazujacy
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2006/127" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2022/1370" => .obowiazujacy
  | "DU/2023/412" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨22, "DU/1960/168"⟩, ⟨24, "DU/1960/168"⟩, ⟨81, "DU/2016/1947"⟩, ⟨280, "DU/2006/1225"⟩, ⟨280, "DU/2006/127"⟩, ⟨306, "DU/2019/2019"⟩, ⟨324, "DU/2022/1370"⟩, ⟨324, "DU/2004/76"⟩, ⟨325, "DU/2023/412"⟩, ⟨379, "DU/2004/76"⟩, ⟨470, "DU/2004/535"⟩, ⟨471, "DU/2004/535"⟩, ⟨474, "DU/2004/535"⟩, ⟨475, "DU/2004/535"⟩, ⟨476, "DU/2004/535"⟩, ⟨488, "DU/2001/1148"⟩, ⟨506, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨514, "DU/1990/223"⟩, ⟨515, "DU/2001/83"⟩, ⟨516, "DU/2001/810"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_386
