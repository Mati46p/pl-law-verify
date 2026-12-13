import PlLaw.Ext

/-! DU/2018/2126: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_2126
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2017/1778" => .uchylony
  | "DU/2017/2157" => .uchylony
  | "DU/2017/2175" => .obowiazujacy
  | "DU/2017/2491" => .obowiazujacy
  | "DU/2017/869" => .uchylony
  | "DU/2018/106" => .obowiazujacy
  | "DU/2018/1291" => .obowiazujacy
  | "DU/2018/1382" => .uchylony
  | "DU/2018/1509" => .uchylony
  | "DU/2018/1544" => .obowiazujacy
  | "DU/2018/1629" => .obowiazujacy
  | "DU/2018/650" => .obowiazujacy
  | "DU/2018/771" => .obowiazujacy
  | "DU/2018/800" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/350"⟩, ⟨48, "DU/2017/2491"⟩, ⟨48, "DU/2018/106"⟩, ⟨48, "DU/2018/650"⟩, ⟨48, "DU/2018/771"⟩, ⟨48, "DU/2018/1629"⟩, ⟨48, "DU/1995/702"⟩, ⟨51, "DU/1997/926"⟩, ⟨58, "DU/1998/887"⟩, ⟨59, "DU/2017/2175"⟩, ⟨59, "DU/2018/650"⟩, ⟨59, "DU/2018/1291"⟩, ⟨59, "DU/2018/1629"⟩, ⟨59, "DU/1998/930"⟩, ⟨72, "DU/2018/1544"⟩, ⟨72, "DU/2010/1427"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/1509"⟩, ⟨48, "DU/2017/869"⟩, ⟨51, "DU/2018/800"⟩, ⟨58, "DU/2017/1778"⟩, ⟨59, "DU/2017/2157"⟩, ⟨72, "DU/2018/1382"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_2126
