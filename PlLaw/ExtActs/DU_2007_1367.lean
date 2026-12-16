import PlLaw.Ext

/-! DU/2007/1367: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_1367
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1996/561" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2007/1367" => .obowiazujacy
  | "DU/2017/1966" => .uchylony
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/2181" => .uchylony
  | "DU/2020/1086" => .obowiazujacy
  | "DU/2020/1378" => .obowiazujacy
  | "DU/2020/1526" => .uchylony
  | "DU/2020/1565" => .obowiazujacy
  | "DU/2020/1709" => .obowiazujacy
  | "DU/2020/284" => .obowiazujacy
  | "DU/2020/833" => .uchylony
  | "DU/2020/843" => .obowiazujacy
  | "DU/2020/875" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2020/284"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2007/1367"⟩, ⟨1, "DU/2020/284"⟩, ⟨7, "DU/2000/1037"⟩, ⟨8, "DU/2000/1037"⟩, ⟨10, "DU/2020/284"⟩, ⟨10, "DU/2020/875"⟩, ⟨10, "DU/2020/1709"⟩, ⟨10, "DU/1996/561"⟩, ⟨11, "DU/1996/561"⟩, ⟨12, "DU/1996/561"⟩, ⟨13, "DU/1996/561"⟩, ⟨24, "DU/1996/561"⟩, ⟨25, "DU/1996/561"⟩, ⟨27, "DU/1996/561"⟩, ⟨30, "DU/1996/561"⟩, ⟨35, "DU/2020/843"⟩, ⟨35, "DU/2020/1086"⟩, ⟨35, "DU/2020/1378"⟩, ⟨35, "DU/2020/1565"⟩, ⟨35, "DU/1997/348"⟩, ⟨45, "DU/2000/1037"⟩, ⟨48, "DU/2000/1037"⟩, ⟨49, "DU/1996/561"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/1966"⟩, ⟨7, "DU/2020/1526"⟩, ⟨10, "DU/2019/2181"⟩, ⟨35, "DU/2020/833"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_1367
