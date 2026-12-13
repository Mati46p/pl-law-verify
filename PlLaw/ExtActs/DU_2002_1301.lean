import PlLaw.Ext

/-! DU/2002/1301: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_1301
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1967/220" => .uchylony
  | "DU/1981/154" => .uchylony
  | "DU/1982/18" => .uchylony
  | "DU/1982/272" => .uchylony
  | "DU/1982/273" => .uchylony
  | "DU/1983/297" => .uchylony
  | "DU/1984/24" => .obowiazujacy
  | "DU/1988/324" => .uchylony
  | "DU/1989/10" => .obowiazujacy
  | "DU/1989/178" => .obowiazujacy
  | "DU/1990/173" => .obowiazujacy
  | "DU/1991/442" => .uchylony
  | "DU/1992/27" => .uchylony
  | "DU/1993/82" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/368" => .uchylony
  | "DU/1995/515" => .obowiazujacy
  | "DU/1995/791" => .obowiazujacy
  | "DU/1996/542" => .obowiazujacy
  | "DU/1996/56" => .obowiazujacy
  | "DU/1997/471" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/739" => .uchylony
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/944" => .uchylony
  | "DU/1997/971" => .obowiazujacy
  | "DU/1998/1126" => .obowiazujacy
  | "DU/1999/853" => .obowiazujacy
  | "DU/1999/95" => .uchylony
  | "DU/1999/999" => .obowiazujacy
  | "DU/2000/1008" => .uchylony
  | "DU/2000/5" => .uchylony
  | "DU/2000/552" => .obowiazujacy
  | "DU/2000/704" => .uchylony
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1113" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2001/1800" => .obowiazujacy
  | "DU/2001/508" => .obowiazujacy
  | "DU/2002/1177" => .uchylony
  | "DU/2002/1271" => .obowiazujacy
  | "DU/2002/205" => .uchylony
  | "DU/2002/676" => .obowiazujacy
  | "DU/2002/732" => .uchylony
  | "DU/2002/984" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨87, "DU/1984/24"⟩, ⟨87, "DU/1989/187"⟩, ⟨87, "DU/1990/173"⟩, ⟨87, "DU/1996/542"⟩, ⟨87, "DU/1997/554"⟩, ⟨87, "DU/1997/770"⟩, ⟨87, "DU/1999/999"⟩, ⟨87, "DU/2001/1198"⟩, ⟨87, "DU/2002/1271"⟩, ⟨95, "DU/1995/515"⟩, ⟨95, "DU/1997/471"⟩, ⟨95, "DU/1997/679"⟩, ⟨95, "DU/1997/971"⟩, ⟨95, "DU/1998/1126"⟩, ⟨95, "DU/1999/853"⟩, ⟨95, "DU/2000/552"⟩, ⟨95, "DU/2001/508"⟩, ⟨95, "DU/2001/1070"⟩, ⟨95, "DU/2001/1113"⟩, ⟨203, "DU/2002/676"⟩, ⟨214, "DU/1993/82"⟩, ⟨214, "DU/1994/591"⟩, ⟨214, "DU/1995/791"⟩, ⟨214, "DU/1989/10"⟩, ⟨215, "DU/1996/56"⟩, ⟨215, "DU/1996/474"⟩, ⟨215, "DU/1997/770"⟩, ⟨215, "DU/2001/1353"⟩, ⟨215, "DU/2001/1800"⟩, ⟨217, "DU/1989/178"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨87, "DU/1988/324"⟩, ⟨87, "DU/1991/442"⟩, ⟨95, "DU/1995/368"⟩, ⟨95, "DU/1997/739"⟩, ⟨95, "DU/2000/5"⟩, ⟨95, "DU/2000/704"⟩, ⟨95, "DU/2000/1008"⟩, ⟨95, "DU/2002/984"⟩, ⟨95, "DU/2002/1177"⟩, ⟨203, "DU/2002/205"⟩, ⟨203, "DU/2002/732"⟩, ⟨203, "DU/2002/984"⟩, ⟨203, "DU/1967/220"⟩, ⟨214, "DU/1992/27"⟩, ⟨215, "DU/1997/944"⟩, ⟨215, "DU/1999/95"⟩, ⟨217, "DU/1981/154"⟩, ⟨217, "DU/1982/18"⟩, ⟨218, "DU/1982/18"⟩, ⟨218, "DU/1982/272"⟩, ⟨218, "DU/1983/297"⟩, ⟨219, "DU/1982/273"⟩, ⟨219, "DU/1983/297"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_1301
