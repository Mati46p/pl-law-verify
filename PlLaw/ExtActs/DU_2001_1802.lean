import PlLaw.Ext

/-! DU/2001/1802: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_1802
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1995/18" => .uchylony
  | "DU/1997/1042" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/538" => .uchylony
  | "DU/1997/604" => .obowiazujacy
  | "DU/1998/1112" => .uchylony
  | "DU/1998/1126" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1999/1042" => .obowiazujacy
  | "DU/1999/1255" => .obowiazujacy
  | "DU/2000/1041" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2000/1252" => .obowiazujacy
  | "DU/2000/131" => .uchylony
  | "DU/2000/1316" => .obowiazujacy
  | "DU/2000/1323" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/489" => .uchylony
  | "DU/2000/852" => .uchylony
  | "DU/2000/948" => .obowiazujacy
  | "DU/2000/958" => .obowiazujacy
  | "DU/2001/1194" => .obowiazujacy
  | "DU/2001/1321" => .uchylony
  | "DU/2001/1800" => .obowiazujacy
  | "DU/2001/27" => .obowiazujacy
  | "DU/2001/41" => .uchylony
  | "DU/2001/44" => .obowiazujacy
  | "DU/2001/499" => .uchylony
  | "DU/2001/601" => .obowiazujacy
  | "DU/2001/786" => .uchylony
  | "DU/2001/804" => .uchylony
  | "DU/2001/813" => .uchylony
  | "DU/2001/857" => .uchylony
  | "DU/2001/925" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2000/958"⟩, ⟨0, "DU/2000/1252"⟩, ⟨0, "DU/2000/1316"⟩, ⟨1, "DU/1997/348"⟩, ⟨1, "DU/1997/1042"⟩, ⟨1, "DU/1998/594"⟩, ⟨1, "DU/1998/668"⟩, ⟨1, "DU/1998/1126"⟩, ⟨1, "DU/1999/980"⟩, ⟨1, "DU/1999/1042"⟩, ⟨1, "DU/1999/1255"⟩, ⟨1, "DU/2000/555"⟩, ⟨1, "DU/2000/1099"⟩, ⟨1, "DU/2001/1800"⟩, ⟨6, "DU/1997/604"⟩, ⟨16, "DU/2000/136"⟩, ⟨16, "DU/2000/1041"⟩, ⟨16, "DU/2000/1323"⟩, ⟨16, "DU/2001/1194"⟩, ⟨17, "DU/2001/1800"⟩, ⟨26, "DU/2000/948"⟩, ⟨26, "DU/2001/1086"⟩, ⟨27, "DU/2001/27"⟩, ⟨27, "DU/2001/601"⟩, ⟨39, "DU/2001/44"⟩, ⟨52, "DU/2001/27"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2000/131"⟩, ⟨0, "DU/1995/18"⟩, ⟨1, "DU/2000/489"⟩, ⟨6, "DU/2001/857"⟩, ⟨11, "DU/1998/1112"⟩, ⟨11, "DU/2001/41"⟩, ⟨17, "DU/2000/852"⟩, ⟨17, "DU/2001/1321"⟩, ⟨40, "DU/2001/499"⟩, ⟨40, "DU/2001/786"⟩, ⟨46, "DU/2001/804"⟩, ⟨46, "DU/2001/925"⟩, ⟨49, "DU/2001/813"⟩, ⟨52, "DU/1997/538"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_1802
