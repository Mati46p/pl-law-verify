import PlLaw.Ext

/-! DU/2023/760: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_760
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/60" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2018/2161" => .obowiazujacy
  | "DU/2022/2201" => .uchylony
  | "DU/2022/2483" => .uchylony
  | "DU/2022/2707" => .obowiazujacy
  | "DU/2022/988" => .uchylony
  | "DU/2023/556" => .obowiazujacy
  | "DU/2023/588" => .obowiazujacy
  | "DU/2023/615" => .uchylony
  | "DU/2023/641" => .obowiazujacy
  | "DU/2023/645" => .uchylony
  | "DU/2023/658" => .obowiazujacy
  | "DU/2023/747" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1985/60"⟩, ⟨138, "DU/2022/2707"⟩, ⟨138, "DU/1994/627"⟩, ⟨151, "DU/1997/602"⟩, ⟨152, "DU/2001/1371"⟩, ⟨160, "DU/2023/556"⟩, ⟨160, "DU/2023/588"⟩, ⟨160, "DU/2023/641"⟩, ⟨160, "DU/2023/658"⟩, ⟨160, "DU/2016/1947"⟩, ⟨161, "DU/2018/2161"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/645"⟩, ⟨138, "DU/2022/2483"⟩, ⟨151, "DU/2022/988"⟩, ⟨152, "DU/2022/2201"⟩, ⟨160, "DU/2023/615"⟩, ⟨161, "DU/2023/747"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_760
