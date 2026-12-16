import PlLaw.Ext

/-! DU/2015/378: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_378
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1989/104" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2007/427" => .obowiazujacy
  | "DU/2009/619" => .obowiazujacy
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2023/412" => .obowiazujacy
  | "DU/2024/1672" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨17, "DU/2022/1079"⟩, ⟨26, "DU/1989/104"⟩, ⟨30, "DU/1989/104"⟩, ⟨47, "DU/1989/104"⟩, ⟨149, "DU/2022/1079"⟩, ⟨162, "DU/2002/1270"⟩, ⟨171, "DU/1960/168"⟩, ⟨181, "DU/2006/1658"⟩, ⟨232, "DU/2023/412"⟩, ⟨232, "DU/2022/1079"⟩, ⟨394, "DU/2022/1079"⟩, ⟨407, "DU/1960/168"⟩, ⟨409, "DU/1960/168"⟩, ⟨410, "DU/1960/168"⟩, ⟨412, "DU/2002/1270"⟩, ⟨442, "DU/2002/1270"⟩, ⟨453, "DU/2023/412"⟩, ⟨453, "DU/1960/168"⟩, ⟨453, "DU/2002/1270"⟩, ⟨462, "DU/2007/427"⟩, ⟨462, "DU/2009/619"⟩, ⟨465, "DU/2024/1672"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_378
