import PlLaw.Ext

/-! DU/1996/356: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1996_356
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1981/101" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1996/356" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/1972" => .uchylony
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/1637" => .uchylony
  | "DU/2020/537" => .uchylony
  | "DU/2021/1728" => .obowiazujacy
  | "DU/2021/1834" => .obowiazujacy
  | "DU/2021/2333" => .obowiazujacy
  | "DU/2021/2447" => .obowiazujacy
  | "DU/2021/2448" => .obowiazujacy
  | "DU/2021/575" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2021/1834"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/1996/356"⟩, ⟨1, "DU/2021/1834"⟩, ⟨9, "DU/2021/2447"⟩, ⟨9, "DU/2021/2448"⟩, ⟨9, "DU/1982/214"⟩, ⟨15, "DU/2021/1834"⟩, ⟨15, "DU/1981/101"⟩, ⟨21, "DU/2021/1728"⟩, ⟨21, "DU/2021/2333"⟩, ⟨21, "DU/2018/138"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/1972"⟩, ⟨9, "DU/2020/537"⟩, ⟨15, "DU/2020/1637"⟩, ⟨21, "DU/2021/575"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1996_356
