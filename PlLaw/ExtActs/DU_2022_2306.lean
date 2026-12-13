import PlLaw.Ext

/-! DU/2022/2306: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_2306
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2010/615" => .uchylony
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/1669" => .obowiazujacy
  | "DU/2018/87" => .uchylony
  | "DU/2020/2400" => .uchylony
  | "DU/2020/695" => .obowiazujacy
  | "DU/2021/2232" => .obowiazujacy
  | "DU/2021/2459" => .obowiazujacy
  | "DU/2022/376" => .uchylony
  | "DU/2022/526" => .obowiazujacy
  | "DU/2022/574" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2018/1669"⟩, ⟨3, "DU/2020/695"⟩, ⟨4, "DU/2021/2232"⟩, ⟨4, "DU/2021/2459"⟩, ⟨4, "DU/2022/526"⟩, ⟨5, "DU/2018/1668"⟩, ⟨6, "DU/2018/1668"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨3, "DU/2022/376"⟩, ⟨5, "DU/2022/574"⟩, ⟨5, "DU/2018/87"⟩, ⟨5, "DU/2010/615"⟩, ⟨6, "DU/2020/2400"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_2306
