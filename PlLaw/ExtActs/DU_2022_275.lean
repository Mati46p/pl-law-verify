import PlLaw.Ext

/-! DU/2022/275: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_275
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1999/549" => .obowiazujacy
  | "DU/2002/1007" => .obowiazujacy
  | "DU/2019/1214" => .obowiazujacy
  | "DU/2020/204" => .uchylony
  | "DU/2020/955" => .uchylony
  | "DU/2021/255" => .obowiazujacy
  | "DU/2021/694" => .obowiazujacy
  | "DU/2022/202" => .obowiazujacy
  | "DU/2022/268" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2021/255"⟩, ⟨0, "DU/2021/694"⟩, ⟨0, "DU/2022/202"⟩, ⟨5, "DU/1999/549"⟩, ⟨6, "DU/2002/1007"⟩, ⟨7, "DU/2019/1214"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨5, "DU/2020/955"⟩, ⟨6, "DU/2020/204"⟩, ⟨7, "DU/2022/268"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_275
