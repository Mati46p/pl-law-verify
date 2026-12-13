import PlLaw.Ext

/-! DU/2001/1801: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_1801
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1967/220" => .uchylony
  | "DU/1970/134" => .uchylony
  | "DU/1992/16" => .uchylony
  | "DU/1992/254" => .obowiazujacy
  | "DU/1994/165" => .uchylony
  | "DU/1996/44" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/56" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | "DU/1997/31" => .obowiazujacy
  | "DU/1997/468" => .uchylony
  | "DU/1997/495" => .uchylony
  | "DU/1997/55" => .uchylony
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/678" => .obowiazujacy
  | "DU/1997/688" => .uchylony
  | "DU/1997/753" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/944" => .uchylony
  | "DU/1998/1114" => .uchylony
  | "DU/1998/1116" => .obowiazujacy
  | "DU/1998/1117" => .obowiazujacy
  | "DU/1998/756" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1998/929" => .uchylony
  | "DU/1999/1236" => .uchylony
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/439" => .uchylony
  | "DU/1999/483" => .uchylony
  | "DU/1999/500" => .uchylony
  | "DU/1999/700" => .uchylony
  | "DU/1999/777" => .uchylony
  | "DU/1999/802" => .uchylony
  | "DU/2000/1041" => .obowiazujacy
  | "DU/2000/1156" => .uchylony
  | "DU/2000/1311" => .uchylony
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/230" => .uchylony
  | "DU/2001/1050" => .uchylony
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2001/1194" => .obowiazujacy
  | "DU/2001/1207" => .uchylony
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2001/1382" => .obowiazujacy
  | "DU/2001/1383" => .obowiazujacy
  | "DU/2001/1796" => .obowiazujacy
  | "DU/2001/1800" => .obowiazujacy
  | "DU/2001/506" => .obowiazujacy
  | "DU/2001/539" => .obowiazujacy
  | "DU/2001/64" => .obowiazujacy
  | "DU/2001/877" => .obowiazujacy
  | "DU/2001/925" => .uchylony
  | "DU/2001/961" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1992/174"⟩, ⟨0, "DU/1992/254"⟩, ⟨0, "DU/1996/56"⟩, ⟨0, "DU/1996/496"⟩, ⟨0, "DU/1997/31"⟩, ⟨0, "DU/1997/554"⟩, ⟨0, "DU/1997/770"⟩, ⟨0, "DU/1998/961"⟩, ⟨0, "DU/2000/136"⟩, ⟨0, "DU/2001/506"⟩, ⟨0, "DU/2001/877"⟩, ⟨0, "DU/2001/1189"⟩, ⟨0, "DU/2001/1194"⟩, ⟨0, "DU/2001/1353"⟩, ⟨0, "DU/2001/1800"⟩, ⟨4, "DU/1997/678"⟩, ⟨4, "DU/1997/753"⟩, ⟨4, "DU/1997/770"⟩, ⟨4, "DU/1998/1117"⟩, ⟨4, "DU/1999/7"⟩, ⟨4, "DU/2001/1800"⟩, ⟨5, "DU/1998/756"⟩, ⟨5, "DU/1998/887"⟩, ⟨5, "DU/1998/1116"⟩, ⟨5, "DU/1999/1255"⟩, ⟨5, "DU/2000/136"⟩, ⟨5, "DU/2000/1041"⟩, ⟨5, "DU/2001/64"⟩, ⟨5, "DU/2001/539"⟩, ⟨5, "DU/2001/961"⟩, ⟨5, "DU/2001/1382"⟩, ⟨5, "DU/2001/1796"⟩, ⟨13, "DU/2001/961"⟩, ⟨13, "DU/2001/1796"⟩, ⟨25, "DU/2001/1382"⟩, ⟨31, "DU/2001/1383"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1992/16"⟩, ⟨0, "DU/1994/165"⟩, ⟨0, "DU/1996/44"⟩, ⟨0, "DU/1997/153"⟩, ⟨0, "DU/1997/495"⟩, ⟨0, "DU/1997/944"⟩, ⟨0, "DU/1998/1114"⟩, ⟨0, "DU/1999/500"⟩, ⟨0, "DU/2000/1156"⟩, ⟨0, "DU/2001/925"⟩, ⟨0, "DU/1967/220"⟩, ⟨4, "DU/1997/55"⟩, ⟨4, "DU/1997/688"⟩, ⟨4, "DU/1997/944"⟩, ⟨4, "DU/2001/925"⟩, ⟨4, "DU/1970/134"⟩, ⟨5, "DU/1997/153"⟩, ⟨5, "DU/1997/468"⟩, ⟨5, "DU/1998/929"⟩, ⟨5, "DU/1999/439"⟩, ⟨5, "DU/1999/483"⟩, ⟨5, "DU/1999/700"⟩, ⟨5, "DU/1999/777"⟩, ⟨5, "DU/1999/802"⟩, ⟨5, "DU/1999/1236"⟩, ⟨5, "DU/2000/230"⟩, ⟨5, "DU/2000/1311"⟩, ⟨5, "DU/2001/1050"⟩, ⟨18, "DU/2001/1207"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_1801
