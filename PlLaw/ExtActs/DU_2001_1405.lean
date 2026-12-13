import PlLaw.Ext

/-! DU/2001/1405: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_1405
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1981/23" => .uchylony
  | "DU/1983/163" => .obowiazujacy
  | "DU/1985/162" => .uchylony
  | "DU/1991/234" => .obowiazujacy
  | "DU/1995/1" => .uchylony
  | "DU/1996/110" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/651" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/717" => .obowiazujacy
  | "DU/1998/94" => .uchylony
  | "DU/1999/1152" => .obowiazujacy
  | "DU/1999/1256" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2000/1104" => .obowiazujacy
  | "DU/2000/1127" => .obowiazujacy
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/239" => .obowiazujacy
  | "DU/2000/489" => .uchylony
  | "DU/2001/1075" => .obowiazujacy
  | "DU/2001/1080" => .uchylony
  | "DU/2001/1194" => .obowiazujacy
  | "DU/2001/1323" => .obowiazujacy
  | "DU/2001/1349" => .obowiazujacy
  | "DU/2001/1354" => .uchylony
  | "DU/2001/1362" => .uchylony
  | "DU/2001/475" => .uchylony
  | "DU/2001/538" => .obowiazujacy
  | "DU/2001/56" => .uchylony
  | "DU/2001/84" => .uchylony
  | "DU/2001/854" => .uchylony
  | "DU/2001/973" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1998/668"⟩, ⟨0, "DU/1998/717"⟩, ⟨0, "DU/1999/1152"⟩, ⟨0, "DU/2000/239"⟩, ⟨0, "DU/2000/1127"⟩, ⟨0, "DU/2000/1268"⟩, ⟨0, "DU/2001/301"⟩, ⟨0, "DU/2001/538"⟩, ⟨0, "DU/2001/1075"⟩, ⟨0, "DU/2001/1194"⟩, ⟨0, "DU/1974/141"⟩, ⟨27, "DU/1983/163"⟩, ⟨27, "DU/1996/110"⟩, ⟨27, "DU/1998/717"⟩, ⟨28, "DU/1991/234"⟩, ⟨31, "DU/1998/668"⟩, ⟨31, "DU/1998/1118"⟩, ⟨31, "DU/1999/636"⟩, ⟨31, "DU/1999/1256"⟩, ⟨31, "DU/2000/1104"⟩, ⟨31, "DU/2001/1349"⟩, ⟨32, "DU/2001/1323"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1998/94"⟩, ⟨0, "DU/2000/489"⟩, ⟨0, "DU/2001/84"⟩, ⟨0, "DU/2001/1354"⟩, ⟨26, "DU/2001/1362"⟩, ⟨26, "DU/1981/23"⟩, ⟨27, "DU/1985/162"⟩, ⟨28, "DU/2001/854"⟩, ⟨28, "DU/2001/1080"⟩, ⟨31, "DU/1998/651"⟩, ⟨32, "DU/2001/56"⟩, ⟨32, "DU/2001/475"⟩, ⟨32, "DU/2001/973"⟩, ⟨32, "DU/2001/1080"⟩, ⟨32, "DU/1995/1"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_1405
