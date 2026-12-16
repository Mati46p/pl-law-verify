import PlLaw.Ext

/-! DU/2025/1792: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2025_1792
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/147" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1996/703" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/2011/112" => .obowiazujacy
  | "DU/2017/2203" => .obowiazujacy
  | "DU/2018/647" => .obowiazujacy
  | "DU/2019/55" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1995/439"⟩, ⟨74, "DU/1982/19"⟩, ⟨75, "DU/1982/147"⟩, ⟨76, "DU/1989/163"⟩, ⟨81, "DU/1996/703"⟩, ⟨82, "DU/1997/769"⟩, ⟨84, "DU/1995/439"⟩, ⟨88, "DU/1995/439"⟩, ⟨89, "DU/2011/112"⟩, ⟨90, "DU/2017/2203"⟩, ⟨91, "DU/2018/647"⟩, ⟨92, "DU/1995/439"⟩, ⟨93, "DU/1995/439"⟩, ⟨98, "DU/2019/55"⟩, ⟨125, "DU/1982/19"⟩, ⟨125, "DU/1997/769"⟩, ⟨125, "DU/2019/55"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2025_1792
