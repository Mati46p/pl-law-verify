import PlLaw.Ext

/-! DU/2001/43: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_43
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1950/108" => .uchylony
  | "DU/1952/182" => .uchylony
  | "DU/1960/163" => .uchylony
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/230" => .uchylony
  | "DU/1980/6" => .uchylony
  | "DU/1983/201" => .uchylony
  | "DU/1988/324" => .uchylony
  | "DU/1989/139" => .uchylony
  | "DU/1989/192" => .obowiazujacy
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/222" => .uchylony
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/335" => .obowiazujacy
  | "DU/1993/183" => .uchylony
  | "DU/1994/96" => .uchylony
  | "DU/1995/243" => .obowiazujacy
  | "DU/1996/113" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1997/1078" => .uchylony
  | "DU/1997/299" => .uchylony
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/680" => .uchylony
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/885" => .uchylony
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/577" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1999/1106" => .uchylony
  | "DU/1999/1178" => .uchylony
  | "DU/1999/778" => .obowiazujacy
  | "DU/1999/928" => .uchylony
  | "DU/2000/1157" => .uchylony
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2000/117" => .obowiazujacy
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/1314" => .obowiazujacy
  | "DU/2000/1321" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/268" => .obowiazujacy
  | "DU/2000/489" => .uchylony
  | "DU/2000/550" => .uchylony
  | "DU/2000/718" => .obowiazujacy
  | "DU/2000/816" => .obowiazujacy
  | "DU/2000/839" => .uchylony
  | "DU/2000/852" => .uchylony
  | "DU/2000/960" => .uchylony
  | "DU/2000/991" => .uchylony
  | "DU/2001/18" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨17, "DU/1964/93"⟩, ⟨399, "DU/1989/192"⟩, ⟨399, "DU/1990/198"⟩, ⟨399, "DU/1991/131"⟩, ⟨399, "DU/1991/335"⟩, ⟨399, "DU/1995/243"⟩, ⟨399, "DU/1996/496"⟩, ⟨399, "DU/1997/554"⟩, ⟨399, "DU/1998/668"⟩, ⟨399, "DU/2000/136"⟩, ⟨399, "DU/2000/1268"⟩, ⟨400, "DU/1996/639"⟩, ⟨400, "DU/1997/769"⟩, ⟨400, "DU/1998/668"⟩, ⟨400, "DU/2000/117"⟩, ⟨400, "DU/2000/1268"⟩, ⟨401, "DU/2000/136"⟩, ⟨401, "DU/2000/718"⟩, ⟨401, "DU/2000/816"⟩, ⟨401, "DU/2000/1158"⟩, ⟨401, "DU/2000/1314"⟩, ⟨401, "DU/2001/18"⟩, ⟨401, "DU/1997/943"⟩, ⟨402, "DU/1999/778"⟩, ⟨402, "DU/2000/136"⟩, ⟨402, "DU/2000/268"⟩, ⟨402, "DU/2000/718"⟩, ⟨402, "DU/2000/1321"⟩, ⟨426, "DU/1989/192"⟩, ⟨426, "DU/1997/943"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨399, "DU/1974/230"⟩, ⟨399, "DU/1980/6"⟩, ⟨399, "DU/1983/201"⟩, ⟨399, "DU/1989/139"⟩, ⟨399, "DU/1990/222"⟩, ⟨399, "DU/1993/183"⟩, ⟨399, "DU/1994/96"⟩, ⟨399, "DU/1997/299"⟩, ⟨399, "DU/1997/885"⟩, ⟨399, "DU/2000/991"⟩, ⟨399, "DU/2000/1157"⟩, ⟨400, "DU/1996/113"⟩, ⟨400, "DU/1997/680"⟩, ⟨400, "DU/1997/1078"⟩, ⟨400, "DU/1999/1106"⟩, ⟨400, "DU/1999/1178"⟩, ⟨400, "DU/2000/839"⟩, ⟨401, "DU/1999/928"⟩, ⟨401, "DU/2000/489"⟩, ⟨401, "DU/2000/550"⟩, ⟨401, "DU/2000/852"⟩, ⟨402, "DU/1998/577"⟩, ⟨402, "DU/2000/550"⟩, ⟨403, "DU/2000/960"⟩, ⟨426, "DU/1952/182"⟩, ⟨426, "DU/1960/163"⟩, ⟨426, "DU/1988/324"⟩, ⟨426, "DU/1950/108"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_43
