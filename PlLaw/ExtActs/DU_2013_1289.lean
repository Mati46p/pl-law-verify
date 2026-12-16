import PlLaw.Ext

/-! DU/2013/1289: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2013_1289
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2013/1289" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2021/2157" => .uchylony
  | "DU/2022/2651" => .uchylony
  | "DU/2022/479" => .uchylony
  | "DU/2023/1059" => .obowiazujacy
  | "DU/2023/556" => .obowiazujacy
  | "DU/2023/775" => .uchylony
  | "DU/2023/803" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/556"⟩, ⟨0, "DU/2023/1059"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2013/1289"⟩, ⟨1, "DU/2023/556"⟩, ⟨1, "DU/2023/1059"⟩, ⟨28, "DU/1966/151"⟩, ⟨29, "DU/2023/803"⟩, ⟨29, "DU/1960/168"⟩, ⟨290, "DU/1960/168"⟩, ⟨307, "DU/1997/926"⟩, ⟨309, "DU/1997/926"⟩, ⟨333, "DU/1997/926"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/2157"⟩, ⟨28, "DU/2022/479"⟩, ⟨29, "DU/2023/775"⟩, ⟨307, "DU/2022/2651"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2013_1289
