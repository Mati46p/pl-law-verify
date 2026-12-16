import PlLaw.Ext

/-! DU/1996/475: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1996_475
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2002/1069" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2016/65" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2025/1882" => .obowiazujacy
  | "DU/2026/176" => .obowiazujacy
  | "DU/2026/846" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/1997/926"⟩, ⟨6, "DU/1997/926"⟩, ⟨9, "DU/1997/926"⟩, ⟨10, "DU/1997/926"⟩, ⟨46, "DU/2016/65"⟩, ⟨105, "DU/1960/168"⟩, ⟨135, "DU/1960/168"⟩, ⟨144, "DU/1997/926"⟩, ⟨160, "DU/1997/553"⟩, ⟨160, "DU/1997/776"⟩, ⟨164, "DU/1960/168"⟩, ⟨180, "DU/1997/553"⟩, ⟨202, "DU/2018/1668"⟩, ⟨203, "DU/2002/1679"⟩, ⟨323, "DU/2018/646"⟩, ⟨324, "DU/2002/1069"⟩, ⟨325, "DU/1994/591"⟩, ⟨325, "DU/2020/2320"⟩, ⟨360, "DU/1997/926"⟩, ⟨397, "DU/1964/93"⟩, ⟨591, "DU/1964/296"⟩, ⟨614, "DU/1997/555"⟩, ⟨651, "DU/2025/1882"⟩, ⟨656, "DU/2026/176"⟩, ⟨716, "DU/2026/846"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1996_475
