import PlLaw.Ext

/-! DU/2000/985: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_985
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1984/24" => .obowiazujacy
  | "DU/1988/324" => .uchylony
  | "DU/1990/173" => .obowiazujacy
  | "DU/1990/297" => .uchylony
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/442" => .uchylony
  | "DU/1991/473" => .uchylony
  | "DU/1996/386" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/542" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1996/74" => .uchylony
  | "DU/1997/43" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/734" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/775" => .obowiazujacy
  | "DU/1998/1014" => .uchylony
  | "DU/1998/1060" => .obowiazujacy
  | "DU/1998/1126" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/1998/602" => .uchylony
  | "DU/1999/412" => .obowiazujacy
  | "DU/1999/999" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/306" => .obowiazujacy
  | "DU/2000/550" => .uchylony
  | "DU/2000/552" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/1998/1060"⟩, ⟨17, "DU/1996/261"⟩, ⟨17, "DU/1996/496"⟩, ⟨17, "DU/1996/622"⟩, ⟨17, "DU/1997/43"⟩, ⟨17, "DU/1997/679"⟩, ⟨17, "DU/1997/686"⟩, ⟨17, "DU/1997/734"⟩, ⟨17, "DU/1997/775"⟩, ⟨17, "DU/1998/1126"⟩, ⟨17, "DU/2000/306"⟩, ⟨17, "DU/2000/552"⟩, ⟨17, "DU/2000/718"⟩, ⟨17, "DU/1990/95"⟩, ⟨18, "DU/1998/578"⟩, ⟨18, "DU/2000/136"⟩, ⟨18, "DU/2000/306"⟩, ⟨18, "DU/2000/552"⟩, ⟨18, "DU/2000/718"⟩, ⟨19, "DU/1998/576"⟩, ⟨19, "DU/1998/1060"⟩, ⟨19, "DU/1998/1126"⟩, ⟨19, "DU/2000/136"⟩, ⟨19, "DU/2000/306"⟩, ⟨19, "DU/2000/718"⟩, ⟨125, "DU/1999/412"⟩, ⟨125, "DU/2000/136"⟩, ⟨152, "DU/1984/24"⟩, ⟨152, "DU/1989/187"⟩, ⟨152, "DU/1990/173"⟩, ⟨152, "DU/1996/542"⟩, ⟨152, "DU/1997/554"⟩, ⟨152, "DU/1997/770"⟩, ⟨152, "DU/1999/999"⟩, ⟨153, "DU/1964/93"⟩, ⟨283, "DU/1996/261"⟩, ⟨283, "DU/1996/496"⟩, ⟨283, "DU/1996/622"⟩, ⟨283, "DU/1997/43"⟩, ⟨283, "DU/1997/679"⟩, ⟨283, "DU/1997/686"⟩, ⟨283, "DU/1997/734"⟩, ⟨283, "DU/1997/775"⟩, ⟨283, "DU/1998/1126"⟩, ⟨283, "DU/2000/306"⟩, ⟨283, "DU/2000/552"⟩, ⟨283, "DU/2000/718"⟩, ⟨283, "DU/1990/95"⟩, ⟨289, "DU/1998/576"⟩, ⟨289, "DU/1998/1060"⟩, ⟨289, "DU/1998/1126"⟩, ⟨289, "DU/2000/136"⟩, ⟨289, "DU/2000/306"⟩, ⟨289, "DU/2000/718"⟩, ⟨294, "DU/1998/578"⟩, ⟨294, "DU/2000/136"⟩, ⟨294, "DU/2000/306"⟩, ⟨294, "DU/2000/552"⟩, ⟨294, "DU/2000/718"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨3, "DU/1998/602"⟩, ⟨17, "DU/1996/74"⟩, ⟨17, "DU/1998/1014"⟩, ⟨18, "DU/1998/1014"⟩, ⟨19, "DU/1998/1014"⟩, ⟨19, "DU/2000/550"⟩, ⟨125, "DU/1990/297"⟩, ⟨152, "DU/1988/324"⟩, ⟨152, "DU/1991/442"⟩, ⟨283, "DU/1996/74"⟩, ⟨283, "DU/1998/1014"⟩, ⟨289, "DU/1998/1014"⟩, ⟨289, "DU/2000/550"⟩, ⟨294, "DU/1998/1014"⟩, ⟨299, "DU/1996/386"⟩, ⟨299, "DU/1991/473"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_985
