import PlLaw.Ext

/-! DU/2002/985: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_985
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1967/220" => .uchylony
  | "DU/1983/297" => .uchylony
  | "DU/1984/24" => .obowiazujacy
  | "DU/1988/324" => .uchylony
  | "DU/1989/178" => .obowiazujacy
  | "DU/1990/173" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1991/442" => .uchylony
  | "DU/1995/368" => .uchylony
  | "DU/1995/515" => .obowiazujacy
  | "DU/1996/542" => .obowiazujacy
  | "DU/1997/471" => .obowiazujacy
  | "DU/1997/512" => .uchylony
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/739" => .uchylony
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/971" => .obowiazujacy
  | "DU/1998/1126" => .obowiazujacy
  | "DU/1999/853" => .obowiazujacy
  | "DU/1999/999" => .obowiazujacy
  | "DU/2000/1008" => .uchylony
  | "DU/2000/5" => .uchylony
  | "DU/2000/552" => .obowiazujacy
  | "DU/2000/704" => .uchylony
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1113" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2001/508" => .obowiazujacy
  | "DU/2002/185" => .obowiazujacy
  | "DU/2002/205" => .uchylony
  | "DU/2002/58" => .uchylony
  | "DU/2002/676" => .obowiazujacy
  | "DU/2002/731" => .obowiazujacy
  | "DU/2002/732" => .uchylony
  | "DU/2002/984" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨28, "DU/2002/185"⟩, ⟨28, "DU/2002/676"⟩, ⟨28, "DU/2002/731"⟩, ⟨28, "DU/1990/179"⟩, ⟨59, "DU/1995/515"⟩, ⟨59, "DU/1997/471"⟩, ⟨59, "DU/1997/679"⟩, ⟨59, "DU/1997/971"⟩, ⟨59, "DU/1998/1126"⟩, ⟨59, "DU/1999/853"⟩, ⟨59, "DU/2000/552"⟩, ⟨59, "DU/2001/508"⟩, ⟨59, "DU/2001/1070"⟩, ⟨59, "DU/2001/1113"⟩, ⟨79, "DU/1984/24"⟩, ⟨79, "DU/1989/187"⟩, ⟨79, "DU/1990/173"⟩, ⟨79, "DU/1996/542"⟩, ⟨79, "DU/1997/554"⟩, ⟨79, "DU/1997/770"⟩, ⟨79, "DU/1999/999"⟩, ⟨79, "DU/2001/1198"⟩, ⟨139, "DU/2002/676"⟩, ⟨140, "DU/1989/178"⟩, ⟨140, "DU/1997/554"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨28, "DU/2002/58"⟩, ⟨28, "DU/2002/984"⟩, ⟨59, "DU/1995/368"⟩, ⟨59, "DU/1997/739"⟩, ⟨59, "DU/2000/5"⟩, ⟨59, "DU/2000/704"⟩, ⟨59, "DU/2000/1008"⟩, ⟨59, "DU/2002/984"⟩, ⟨79, "DU/1988/324"⟩, ⟨79, "DU/1991/442"⟩, ⟨87, "DU/1995/368"⟩, ⟨139, "DU/2002/205"⟩, ⟨139, "DU/2002/732"⟩, ⟨139, "DU/2002/984"⟩, ⟨139, "DU/1967/220"⟩, ⟨140, "DU/1983/297"⟩, ⟨140, "DU/1997/512"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_985
