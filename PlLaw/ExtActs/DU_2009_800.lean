import PlLaw.Ext

/-! DU/2009/800: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_800
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/19" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2008/1656" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2017/60" => .obowiazujacy
  | "DU/2018/2245" => .obowiazujacy
  | "DU/2022/1700" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨10, "DU/2018/2245"⟩, ⟨11, "DU/2017/59"⟩, ⟨12, "DU/2017/59"⟩, ⟨13, "DU/2017/59"⟩, ⟨14, "DU/2017/59"⟩, ⟨15, "DU/2017/59"⟩, ⟨16, "DU/2017/59"⟩, ⟨17, "DU/2017/59"⟩, ⟨18, "DU/2017/59"⟩, ⟨19, "DU/2022/1700"⟩, ⟨20, "DU/1998/887"⟩, ⟨26, "DU/1998/1118"⟩, ⟨29, "DU/1982/19"⟩, ⟨30, "DU/2017/60"⟩, ⟨59, "DU/1982/19"⟩, ⟨71, "DU/1998/887"⟩, ⟨87, "DU/2008/1656"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_800
