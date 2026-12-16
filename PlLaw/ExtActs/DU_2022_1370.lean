import PlLaw.Ext

/-! DU/2022/1370: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_1370
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2004/76" => .obowiazujacy
  | "DU/2009/975" => .uchylony
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/1324" => .uchylony
  | "DU/2022/1370" => .obowiazujacy
  | "DU/2022/2651" => .uchylony
  | "DU/2023/412" => .obowiazujacy
  | "DU/2023/588" => .obowiazujacy
  | "DU/2023/775" => .uchylony
  | "DU/2023/803" => .obowiazujacy
  | "DU/2023/885" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2022/1370"⟩, ⟨0, "DU/2000/718"⟩, ⟨1, "DU/2023/412"⟩, ⟨2, "DU/2023/588"⟩, ⟨4, "DU/2022/1370"⟩, ⟨5, "DU/2023/412"⟩, ⟨6, "DU/2023/588"⟩, ⟨105, "DU/2004/76"⟩, ⟨114, "DU/2004/76"⟩, ⟨119, "DU/2023/803"⟩, ⟨119, "DU/1960/168"⟩, ⟨233, "DU/2004/76"⟩, ⟨324, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨105, "DU/2023/885"⟩, ⟨119, "DU/2023/775"⟩, ⟨324, "DU/2022/2651"⟩, ⟨353, "DU/2020/1324"⟩, ⟨353, "DU/2009/975"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_1370
