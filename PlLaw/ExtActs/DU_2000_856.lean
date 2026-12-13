import PlLaw.Ext

/-! DU/2000/856: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_856
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/230" => .uchylony
  | "DU/1980/6" => .uchylony
  | "DU/1982/13" => .obowiazujacy
  | "DU/1983/201" => .uchylony
  | "DU/1989/10" => .obowiazujacy
  | "DU/1989/139" => .uchylony
  | "DU/1989/192" => .obowiazujacy
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/222" => .uchylony
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/335" => .obowiazujacy
  | "DU/1992/27" => .uchylony
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/183" => .uchylony
  | "DU/1993/82" => .obowiazujacy
  | "DU/1994/196" => .uchylony
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/96" => .uchylony
  | "DU/1995/243" => .obowiazujacy
  | "DU/1995/446" => .uchylony
  | "DU/1995/791" => .obowiazujacy
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1997/296" => .uchylony
  | "DU/1997/299" => .uchylony
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/592" => .uchylony
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/885" => .uchylony
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/1178" => .uchylony
  | "DU/1999/1256" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/1999/802" => .uchylony
  | "DU/2000/118" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/550" => .uchylony
  | "DU/2000/654" => .uchylony
  | "DU/2000/700" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨13, "DU/1993/82"⟩, ⟨13, "DU/1994/591"⟩, ⟨13, "DU/1995/791"⟩, ⟨13, "DU/1989/10"⟩, ⟨15, "DU/1996/496"⟩, ⟨15, "DU/1996/622"⟩, ⟨15, "DU/1997/770"⟩, ⟨15, "DU/1998/668"⟩, ⟨15, "DU/2000/136"⟩, ⟨15, "DU/2000/718"⟩, ⟨16, "DU/1989/192"⟩, ⟨16, "DU/1990/198"⟩, ⟨16, "DU/1991/131"⟩, ⟨16, "DU/1991/335"⟩, ⟨16, "DU/1995/243"⟩, ⟨16, "DU/1996/496"⟩, ⟨16, "DU/1997/554"⟩, ⟨16, "DU/1998/668"⟩, ⟨16, "DU/2000/136"⟩, ⟨33, "DU/2000/700"⟩, ⟨33, "DU/1992/86"⟩, ⟨34, "DU/1982/13"⟩, ⟨41, "DU/1998/887"⟩, ⟨41, "DU/1998/1118"⟩, ⟨41, "DU/1999/228"⟩, ⟨41, "DU/1999/636"⟩, ⟨41, "DU/1999/875"⟩, ⟨41, "DU/1999/1256"⟩, ⟨41, "DU/2000/118"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨13, "DU/1992/27"⟩, ⟨15, "DU/1994/196"⟩, ⟨15, "DU/1995/446"⟩, ⟨15, "DU/1997/296"⟩, ⟨15, "DU/1997/592"⟩, ⟨15, "DU/1997/885"⟩, ⟨15, "DU/1999/1178"⟩, ⟨15, "DU/2000/550"⟩, ⟨15, "DU/1980/6"⟩, ⟨16, "DU/1974/230"⟩, ⟨16, "DU/1980/6"⟩, ⟨16, "DU/1983/201"⟩, ⟨16, "DU/1989/139"⟩, ⟨16, "DU/1990/222"⟩, ⟨16, "DU/1993/183"⟩, ⟨16, "DU/1994/96"⟩, ⟨16, "DU/1997/299"⟩, ⟨16, "DU/1997/885"⟩, ⟨33, "DU/2000/654"⟩, ⟨41, "DU/1999/802"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_856
