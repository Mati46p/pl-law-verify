import PlLaw.Ext

/-! DU/2000/552: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_552
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/157" => .uchylony
  | "DU/1974/231" => .uchylony
  | "DU/1975/234" => .obowiazujacy
  | "DU/1981/101" => .obowiazujacy
  | "DU/1982/210" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1983/33" => .obowiazujacy
  | "DU/1984/241" => .uchylony
  | "DU/1985/262" => .uchylony
  | "DU/1985/86" => .obowiazujacy
  | "DU/1985/98" => .uchylony
  | "DU/1987/123" => .obowiazujacy
  | "DU/1988/324" => .uchylony
  | "DU/1989/175" => .uchylony
  | "DU/1989/178" => .obowiazujacy
  | "DU/1989/21" => .uchylony
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/306" => .obowiazujacy
  | "DU/1990/318" => .obowiazujacy
  | "DU/1990/344" => .uchylony
  | "DU/1990/464" => .uchylony
  | "DU/1990/88" => .uchylony
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/443" => .obowiazujacy
  | "DU/1991/471" => .uchylony
  | "DU/1991/496" => .obowiazujacy
  | "DU/1991/92" => .obowiazujacy
  | "DU/1993/1" => .uchylony
  | "DU/1993/53" => .obowiazujacy
  | "DU/1994/509" => .uchylony
  | "DU/1995/163" => .uchylony
  | "DU/1995/368" => .uchylony
  | "DU/1995/417" => .obowiazujacy
  | "DU/1995/515" => .obowiazujacy
  | "DU/1995/701" => .obowiazujacy
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/189" => .obowiazujacy
  | "DU/1996/350" => .obowiazujacy
  | "DU/1996/402" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/62" => .uchylony
  | "DU/1996/622" => .obowiazujacy
  | "DU/1996/647" => .uchylony
  | "DU/1996/703" => .obowiazujacy
  | "DU/1996/74" => .uchylony
  | "DU/1997/272" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/43" => .obowiazujacy
  | "DU/1997/469" => .uchylony
  | "DU/1997/471" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/643" => .uchylony
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/685" => .uchylony
  | "DU/1997/734" => .obowiazujacy
  | "DU/1997/739" => .uchylony
  | "DU/1997/752" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/775" => .obowiazujacy
  | "DU/1997/882" => .uchylony
  | "DU/1997/883" => .uchylony
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/940" => .obowiazujacy
  | "DU/1997/944" => .uchylony
  | "DU/1997/971" => .obowiazujacy
  | "DU/1998/1014" => .uchylony
  | "DU/1998/1015" => .uchylony
  | "DU/1998/1016" => .obowiazujacy
  | "DU/1998/1060" => .obowiazujacy
  | "DU/1998/1065" => .obowiazujacy
  | "DU/1998/1126" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/577" => .uchylony
  | "DU/1998/578" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/757" => .obowiazujacy
  | "DU/1999/1178" => .uchylony
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/483" => .uchylony
  | "DU/1999/532" => .obowiazujacy
  | "DU/1999/778" => .obowiazujacy
  | "DU/1999/853" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/268" => .obowiazujacy
  | "DU/2000/269" => .obowiazujacy
  | "DU/2000/306" => .obowiazujacy
  | "DU/2000/483" => .obowiazujacy
  | "DU/2000/5" => .uchylony
  | "DU/2000/550" => .uchylony
  | "DU/2000/69" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1998/668"⟩, ⟨0, "DU/2000/69"⟩, ⟨0, "DU/1987/123"⟩, ⟨27, "DU/1964/296"⟩, ⟨27, "DU/1965/113"⟩, ⟨27, "DU/1975/234"⟩, ⟨27, "DU/1982/82"⟩, ⟨27, "DU/1982/210"⟩, ⟨27, "DU/1983/33"⟩, ⟨27, "DU/1985/86"⟩, ⟨27, "DU/1987/123"⟩, ⟨27, "DU/1990/198"⟩, ⟨27, "DU/1990/306"⟩, ⟨27, "DU/1990/318"⟩, ⟨27, "DU/1991/24"⟩, ⟨27, "DU/1991/92"⟩, ⟨27, "DU/1991/496"⟩, ⟨27, "DU/1993/53"⟩, ⟨27, "DU/1995/417"⟩, ⟨27, "DU/1996/110"⟩, ⟨27, "DU/1996/189"⟩, ⟨27, "DU/1996/350"⟩, ⟨27, "DU/1996/703"⟩, ⟨27, "DU/1997/270"⟩, ⟨27, "DU/1997/348"⟩, ⟨27, "DU/1997/471"⟩, ⟨27, "DU/1997/752"⟩, ⟨27, "DU/1997/769"⟩, ⟨27, "DU/1997/934"⟩, ⟨27, "DU/1997/940"⟩, ⟨27, "DU/1998/668"⟩, ⟨27, "DU/1998/757"⟩, ⟨27, "DU/1999/532"⟩, ⟨27, "DU/2000/269"⟩, ⟨28, "DU/1981/101"⟩, ⟨28, "DU/1982/214"⟩, ⟨28, "DU/1987/123"⟩, ⟨28, "DU/1989/178"⟩, ⟨28, "DU/1991/443"⟩, ⟨28, "DU/1995/701"⟩, ⟨28, "DU/1996/350"⟩, ⟨28, "DU/1996/496"⟩, ⟨28, "DU/1998/1016"⟩, ⟨28, "DU/1998/1065"⟩, ⟨28, "DU/1999/1255"⟩, ⟨28, "DU/2000/69"⟩, ⟨29, "DU/1996/261"⟩, ⟨29, "DU/1996/496"⟩, ⟨29, "DU/1996/622"⟩, ⟨29, "DU/1997/43"⟩, ⟨29, "DU/1997/679"⟩, ⟨29, "DU/1997/686"⟩, ⟨29, "DU/1997/734"⟩, ⟨29, "DU/1997/775"⟩, ⟨29, "DU/1998/1126"⟩, ⟨29, "DU/2000/306"⟩, ⟨29, "DU/1990/95"⟩, ⟨30, "DU/1997/272"⟩, ⟨30, "DU/1997/554"⟩, ⟨30, "DU/1997/769"⟩, ⟨30, "DU/1997/934"⟩, ⟨30, "DU/1999/1255"⟩, ⟨30, "DU/2000/483"⟩, ⟨33, "DU/1995/515"⟩, ⟨33, "DU/1997/471"⟩, ⟨33, "DU/1997/679"⟩, ⟨33, "DU/1997/971"⟩, ⟨33, "DU/1998/1126"⟩, ⟨33, "DU/1999/853"⟩, ⟨35, "DU/1998/576"⟩, ⟨35, "DU/1998/1060"⟩, ⟨35, "DU/1998/1126"⟩, ⟨35, "DU/2000/136"⟩, ⟨35, "DU/2000/306"⟩, ⟨36, "DU/1999/778"⟩, ⟨36, "DU/2000/136"⟩, ⟨36, "DU/2000/268"⟩, ⟨37, "DU/1998/578"⟩, ⟨37, "DU/2000/136"⟩, ⟨37, "DU/2000/306"⟩, ⟨38, "DU/1987/123"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1991/471"⟩, ⟨0, "DU/1999/483"⟩, ⟨27, "DU/1974/157"⟩, ⟨27, "DU/1974/231"⟩, ⟨27, "DU/1984/241"⟩, ⟨27, "DU/1988/324"⟩, ⟨27, "DU/1989/21"⟩, ⟨27, "DU/1989/175"⟩, ⟨27, "DU/1990/88"⟩, ⟨27, "DU/1990/464"⟩, ⟨27, "DU/1994/509"⟩, ⟨27, "DU/1997/643"⟩, ⟨27, "DU/1997/882"⟩, ⟨27, "DU/1997/944"⟩, ⟨28, "DU/1985/98"⟩, ⟨28, "DU/1985/262"⟩, ⟨28, "DU/1993/1"⟩, ⟨28, "DU/1995/163"⟩, ⟨28, "DU/1996/402"⟩, ⟨28, "DU/1996/647"⟩, ⟨28, "DU/1997/469"⟩, ⟨28, "DU/1997/883"⟩, ⟨29, "DU/1996/74"⟩, ⟨29, "DU/1998/1014"⟩, ⟨30, "DU/1996/62"⟩, ⟨30, "DU/1997/685"⟩, ⟨30, "DU/1998/1015"⟩, ⟨30, "DU/1999/483"⟩, ⟨30, "DU/1999/1178"⟩, ⟨30, "DU/1990/344"⟩, ⟨33, "DU/1995/368"⟩, ⟨33, "DU/1997/739"⟩, ⟨33, "DU/2000/5"⟩, ⟨34, "DU/1997/643"⟩, ⟨35, "DU/1998/1014"⟩, ⟨35, "DU/2000/550"⟩, ⟨36, "DU/1998/577"⟩, ⟨36, "DU/2000/550"⟩, ⟨37, "DU/1998/1014"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_552
