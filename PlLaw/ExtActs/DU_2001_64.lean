import PlLaw.Ext

/-! DU/2001/64: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_64
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1983/207" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1996/2" => .uchylony
  | "DU/1997/153" => .uchylony
  | "DU/1997/468" => .uchylony
  | "DU/1997/89" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/932" => .uchylony
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/938" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/1063" => .uchylony
  | "DU/1998/1116" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/610" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/756" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1998/929" => .uchylony
  | "DU/1999/1178" => .uchylony
  | "DU/1999/1215" => .obowiazujacy
  | "DU/1999/1236" => .uchylony
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/1256" => .obowiazujacy
  | "DU/1999/360" => .obowiazujacy
  | "DU/1999/399" => .obowiazujacy
  | "DU/1999/439" => .uchylony
  | "DU/1999/483" => .uchylony
  | "DU/1999/636" => .obowiazujacy
  | "DU/1999/700" => .uchylony
  | "DU/1999/777" => .uchylony
  | "DU/1999/802" => .uchylony
  | "DU/1999/95" => .uchylony
  | "DU/2000/1027" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1041" => .obowiazujacy
  | "DU/2000/1104" => .obowiazujacy
  | "DU/2000/118" => .obowiazujacy
  | "DU/2000/1191" => .uchylony
  | "DU/2000/1216" => .uchylony
  | "DU/2000/1228" => .obowiazujacy
  | "DU/2000/1249" => .obowiazujacy
  | "DU/2000/1252" => .obowiazujacy
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/1311" => .uchylony
  | "DU/2000/1316" => .obowiazujacy
  | "DU/2000/1324" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/176" => .uchylony
  | "DU/2000/230" => .uchylony
  | "DU/2000/238" => .obowiazujacy
  | "DU/2000/26" => .obowiazujacy
  | "DU/2000/270" => .uchylony
  | "DU/2000/648" => .obowiazujacy
  | "DU/2000/678" => .obowiazujacy
  | "DU/2000/702" => .obowiazujacy
  | "DU/2000/703" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2000/816" => .obowiazujacy
  | "DU/2000/948" => .obowiazujacy
  | "DU/2001/27" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1998/887"⟩, ⟨0, "DU/1998/1118"⟩, ⟨0, "DU/1999/228"⟩, ⟨0, "DU/1999/636"⟩, ⟨0, "DU/1999/875"⟩, ⟨0, "DU/1999/1256"⟩, ⟨0, "DU/2000/118"⟩, ⟨0, "DU/2000/1041"⟩, ⟨0, "DU/2000/1104"⟩, ⟨0, "DU/2000/1249"⟩, ⟨97, "DU/1997/926"⟩, ⟨97, "DU/2000/1268"⟩, ⟨97, "DU/1983/207"⟩, ⟨98, "DU/2000/703"⟩, ⟨98, "DU/2000/816"⟩, ⟨98, "DU/2000/1104"⟩, ⟨98, "DU/2000/1228"⟩, ⟨98, "DU/2000/1324"⟩, ⟨98, "DU/2001/27"⟩, ⟨98, "DU/1991/350"⟩, ⟨106, "DU/1998/756"⟩, ⟨106, "DU/1998/887"⟩, ⟨106, "DU/1998/1116"⟩, ⟨106, "DU/1999/1255"⟩, ⟨106, "DU/2000/136"⟩, ⟨106, "DU/2000/1041"⟩, ⟨111, "DU/1997/934"⟩, ⟨111, "DU/1998/610"⟩, ⟨111, "DU/1998/668"⟩, ⟨111, "DU/1998/1118"⟩, ⟨111, "DU/1999/1256"⟩, ⟨111, "DU/2000/702"⟩, ⟨119, "DU/1997/938"⟩, ⟨119, "DU/2000/648"⟩, ⟨119, "DU/2000/718"⟩, ⟨119, "DU/2000/1252"⟩, ⟨120, "DU/1997/939"⟩, ⟨120, "DU/1998/1118"⟩, ⟨120, "DU/1999/399"⟩, ⟨120, "DU/2000/1027"⟩, ⟨120, "DU/2000/1037"⟩, ⟨120, "DU/2000/1252"⟩, ⟨120, "DU/2000/1316"⟩, ⟨121, "DU/1998/1118"⟩, ⟨121, "DU/1999/360"⟩, ⟨121, "DU/1999/774"⟩, ⟨121, "DU/1999/801"⟩, ⟨121, "DU/1999/1215"⟩, ⟨121, "DU/2000/26"⟩, ⟨121, "DU/2000/118"⟩, ⟨121, "DU/2000/238"⟩, ⟨121, "DU/2000/678"⟩, ⟨121, "DU/2000/948"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1999/802"⟩, ⟨97, "DU/1997/89"⟩, ⟨97, "DU/1997/932"⟩, ⟨97, "DU/2000/270"⟩, ⟨98, "DU/2000/176"⟩, ⟨98, "DU/2000/270"⟩, ⟨103, "DU/1996/2"⟩, ⟨103, "DU/1999/1178"⟩, ⟨106, "DU/1997/153"⟩, ⟨106, "DU/1997/468"⟩, ⟨106, "DU/1998/929"⟩, ⟨106, "DU/1999/439"⟩, ⟨106, "DU/1999/483"⟩, ⟨106, "DU/1999/700"⟩, ⟨106, "DU/1999/777"⟩, ⟨106, "DU/1999/802"⟩, ⟨106, "DU/1999/1236"⟩, ⟨106, "DU/2000/230"⟩, ⟨106, "DU/2000/1311"⟩, ⟨119, "DU/1998/1063"⟩, ⟨120, "DU/1998/1063"⟩, ⟨120, "DU/1999/95"⟩, ⟨120, "DU/2000/1191"⟩, ⟨120, "DU/2000/1216"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_64
