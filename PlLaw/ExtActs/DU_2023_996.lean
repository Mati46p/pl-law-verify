import PlLaw.Ext

/-! DU/2023/996: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_996
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/939" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2022/2324" => .uchylony
  | "DU/2022/2339" => .obowiazujacy
  | "DU/2022/2640" => .obowiazujacy
  | "DU/2022/2707" => .obowiazujacy
  | "DU/2022/924" => .uchylony
  | "DU/2022/931" => .uchylony
  | "DU/2023/180" => .obowiazujacy
  | "DU/2023/556" => .obowiazujacy
  | "DU/2023/588" => .obowiazujacy
  | "DU/2023/615" => .uchylony
  | "DU/2023/641" => .obowiazujacy
  | "DU/2023/658" => .obowiazujacy
  | "DU/2023/760" => .obowiazujacy
  | "DU/2023/825" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2004/535"⟩, ⟨1, "DU/2022/2339"⟩, ⟨1, "DU/2022/2640"⟩, ⟨1, "DU/2022/2707"⟩, ⟨1, "DU/2023/180"⟩, ⟨1, "DU/2023/825"⟩, ⟨1, "DU/1997/939"⟩, ⟨2, "DU/2012/855"⟩, ⟨3, "DU/2023/556"⟩, ⟨3, "DU/2023/588"⟩, ⟨3, "DU/2023/641"⟩, ⟨3, "DU/2023/658"⟩, ⟨3, "DU/2023/760"⟩, ⟨3, "DU/2016/1947"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/931"⟩, ⟨1, "DU/2022/2324"⟩, ⟨2, "DU/2022/924"⟩, ⟨3, "DU/2023/615"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_996
