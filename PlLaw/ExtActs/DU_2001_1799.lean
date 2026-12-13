import PlLaw.Ext

/-! DU/2001/1799: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_1799
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/385" => .uchylony
  | "DU/1992/254" => .obowiazujacy
  | "DU/1992/314" => .uchylony
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/3" => .obowiazujacy
  | "DU/1994/509" => .uchylony
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/593" => .obowiazujacy
  | "DU/1995/2" => .uchylony
  | "DU/1995/221" => .uchylony
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/34" => .uchylony
  | "DU/1996/492" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | "DU/1997/590" => .uchylony
  | "DU/1997/661" => .obowiazujacy
  | "DU/1997/754" => .uchylony
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1997/945" => .uchylony
  | "DU/1998/1014" => .uchylony
  | "DU/1998/1112" => .uchylony
  | "DU/1998/1115" => .obowiazujacy
  | "DU/1998/310" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/669" => .obowiazujacy
  | "DU/1998/715" => .obowiazujacy
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/360" => .obowiazujacy
  | "DU/1999/485" => .uchylony
  | "DU/1999/778" => .obowiazujacy
  | "DU/1999/929" => .uchylony
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1041" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2000/1191" => .uchylony
  | "DU/2000/1216" => .uchylony
  | "DU/2000/1251" => .uchylony
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/1314" => .obowiazujacy
  | "DU/2000/1315" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/239" => .obowiazujacy
  | "DU/2000/270" => .uchylony
  | "DU/2000/306" => .obowiazujacy
  | "DU/2000/550" => .uchylony
  | "DU/2000/69" => .obowiazujacy
  | "DU/2000/702" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1080" => .uchylony
  | "DU/2001/1082" => .uchylony
  | "DU/2001/1116" => .obowiazujacy
  | "DU/2001/1129" => .obowiazujacy
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2001/1193" => .uchylony
  | "DU/2001/1351" => .obowiazujacy
  | "DU/2001/1368" => .obowiazujacy
  | "DU/2001/1383" => .obowiazujacy
  | "DU/2001/1623" => .obowiazujacy
  | "DU/2001/1784" => .obowiazujacy
  | "DU/2001/45" => .obowiazujacy
  | "DU/2001/497" => .obowiazujacy
  | "DU/2001/499" => .uchylony
  | "DU/2001/856" => .uchylony
  | "DU/2001/924" => .obowiazujacy
  | "DU/2001/961" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1999/1255"⟩, ⟨0, "DU/2000/239"⟩, ⟨0, "DU/2001/924"⟩, ⟨0, "DU/2001/1784"⟩, ⟨4, "DU/2000/306"⟩, ⟨4, "DU/2001/924"⟩, ⟨7, "DU/1999/360"⟩, ⟨7, "DU/1999/778"⟩, ⟨7, "DU/1999/1255"⟩, ⟨7, "DU/2000/69"⟩, ⟨7, "DU/2000/136"⟩, ⟨7, "DU/2000/1041"⟩, ⟨7, "DU/2000/1315"⟩, ⟨7, "DU/2001/497"⟩, ⟨7, "DU/2001/961"⟩, ⟨7, "DU/2001/1070"⟩, ⟨7, "DU/2001/1116"⟩, ⟨7, "DU/2001/1368"⟩, ⟨7, "DU/2001/1623"⟩, ⟨15, "DU/1992/254"⟩, ⟨15, "DU/1994/3"⟩, ⟨15, "DU/1994/163"⟩, ⟨15, "DU/1994/591"⟩, ⟨15, "DU/1996/110"⟩, ⟨15, "DU/1997/661"⟩, ⟨15, "DU/1997/770"⟩, ⟨15, "DU/1997/943"⟩, ⟨15, "DU/1998/668"⟩, ⟨15, "DU/1998/1115"⟩, ⟨15, "DU/2000/1268"⟩, ⟨15, "DU/2000/1314"⟩, ⟨15, "DU/2001/924"⟩, ⟨15, "DU/2001/1129"⟩, ⟨15, "DU/2001/1383"⟩, ⟨18, "DU/1997/770"⟩, ⟨18, "DU/2001/45"⟩, ⟨19, "DU/1994/593"⟩, ⟨20, "DU/2000/1268"⟩, ⟨20, "DU/2001/1116"⟩, ⟨20, "DU/1996/492"⟩, ⟨21, "DU/1998/669"⟩, ⟨21, "DU/1998/715"⟩, ⟨21, "DU/2000/702"⟩, ⟨21, "DU/2000/1037"⟩, ⟨21, "DU/2000/1099"⟩, ⟨21, "DU/2000/1315"⟩, ⟨21, "DU/2001/1189"⟩, ⟨21, "DU/2001/1351"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2001/1080"⟩, ⟨7, "DU/1998/1014"⟩, ⟨7, "DU/1999/485"⟩, ⟨7, "DU/2000/550"⟩, ⟨7, "DU/2000/1251"⟩, ⟨7, "DU/2001/499"⟩, ⟨7, "DU/2001/1082"⟩, ⟨15, "DU/1990/385"⟩, ⟨15, "DU/1992/314"⟩, ⟨15, "DU/1994/509"⟩, ⟨15, "DU/1996/34"⟩, ⟨15, "DU/1997/153"⟩, ⟨15, "DU/1997/590"⟩, ⟨15, "DU/1998/310"⟩, ⟨15, "DU/2001/1193"⟩, ⟨18, "DU/1995/2"⟩, ⟨18, "DU/1995/221"⟩, ⟨18, "DU/1998/1112"⟩, ⟨18, "DU/2001/1080"⟩, ⟨19, "DU/2001/856"⟩, ⟨20, "DU/1999/929"⟩, ⟨21, "DU/1997/754"⟩, ⟨21, "DU/1997/945"⟩, ⟨21, "DU/2000/270"⟩, ⟨21, "DU/2000/1191"⟩, ⟨21, "DU/2000/1216"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_1799
