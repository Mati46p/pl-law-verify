import PlLaw.Ext

/-! DU/2002/1070: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_1070
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/157" => .uchylony
  | "DU/1974/231" => .uchylony
  | "DU/1975/234" => .obowiazujacy
  | "DU/1982/210" => .obowiazujacy
  | "DU/1983/33" => .obowiazujacy
  | "DU/1984/241" => .uchylony
  | "DU/1985/86" => .obowiazujacy
  | "DU/1987/123" => .obowiazujacy
  | "DU/1988/324" => .uchylony
  | "DU/1989/175" => .uchylony
  | "DU/1989/21" => .uchylony
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/306" => .obowiazujacy
  | "DU/1990/318" => .obowiazujacy
  | "DU/1990/464" => .uchylony
  | "DU/1990/88" => .uchylony
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/496" => .obowiazujacy
  | "DU/1991/92" => .obowiazujacy
  | "DU/1993/53" => .obowiazujacy
  | "DU/1994/509" => .uchylony
  | "DU/1994/703" => .uchylony
  | "DU/1995/417" => .obowiazujacy
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/189" => .obowiazujacy
  | "DU/1996/350" => .obowiazujacy
  | "DU/1996/703" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/471" => .obowiazujacy
  | "DU/1997/643" => .uchylony
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/752" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/882" => .uchylony
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/938" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1997/940" => .obowiazujacy
  | "DU/1997/944" => .uchylony
  | "DU/1998/1063" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/669" => .obowiazujacy
  | "DU/1998/757" => .obowiazujacy
  | "DU/1999/532" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1191" => .uchylony
  | "DU/2000/1252" => .obowiazujacy
  | "DU/2000/1314" => .obowiazujacy
  | "DU/2000/1319" => .uchylony
  | "DU/2000/269" => .obowiazujacy
  | "DU/2000/543" => .uchylony
  | "DU/2000/552" => .obowiazujacy
  | "DU/2000/648" => .obowiazujacy
  | "DU/2000/665" => .obowiazujacy
  | "DU/2000/70" => .obowiazujacy
  | "DU/2000/702" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2000/852" => .uchylony
  | "DU/2001/1069" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2001/1368" => .obowiazujacy
  | "DU/2001/1447" => .obowiazujacy
  | "DU/2001/1546" => .obowiazujacy
  | "DU/2001/1784" => .obowiazujacy
  | "DU/2001/1800" => .obowiazujacy
  | "DU/2001/27" => .obowiazujacy
  | "DU/2001/459" => .obowiazujacy
  | "DU/2001/508" => .obowiazujacy
  | "DU/2001/635" => .obowiazujacy
  | "DU/2001/64" => .obowiazujacy
  | "DU/2002/1069" => .obowiazujacy
  | "DU/2002/253" => .obowiazujacy
  | "DU/2002/265" => .obowiazujacy
  | "DU/2002/665" => .uchylony
  | "DU/2002/676" => .obowiazujacy
  | "DU/2002/764" => .obowiazujacy
  | "DU/2002/984" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/940"⟩, ⟨0, "DU/1998/669"⟩, ⟨0, "DU/2000/70"⟩, ⟨0, "DU/2000/702"⟩, ⟨0, "DU/2001/148"⟩, ⟨0, "DU/2001/459"⟩, ⟨45, "DU/1964/296"⟩, ⟨45, "DU/1965/113"⟩, ⟨45, "DU/1975/234"⟩, ⟨45, "DU/1982/82"⟩, ⟨45, "DU/1982/210"⟩, ⟨45, "DU/1983/33"⟩, ⟨45, "DU/1985/86"⟩, ⟨45, "DU/1987/123"⟩, ⟨45, "DU/1990/198"⟩, ⟨45, "DU/1990/306"⟩, ⟨45, "DU/1990/318"⟩, ⟨45, "DU/1991/24"⟩, ⟨45, "DU/1991/92"⟩, ⟨45, "DU/1991/496"⟩, ⟨45, "DU/1993/53"⟩, ⟨45, "DU/1995/417"⟩, ⟨45, "DU/1996/110"⟩, ⟨45, "DU/1996/189"⟩, ⟨45, "DU/1996/350"⟩, ⟨45, "DU/1996/703"⟩, ⟨45, "DU/1997/270"⟩, ⟨45, "DU/1997/348"⟩, ⟨45, "DU/1997/471"⟩, ⟨45, "DU/1997/752"⟩, ⟨45, "DU/1997/769"⟩, ⟨45, "DU/1997/934"⟩, ⟨45, "DU/1997/940"⟩, ⟨45, "DU/1998/668"⟩, ⟨45, "DU/1998/757"⟩, ⟨45, "DU/1999/532"⟩, ⟨45, "DU/2000/269"⟩, ⟨45, "DU/2000/552"⟩, ⟨45, "DU/2000/665"⟩, ⟨45, "DU/2000/1037"⟩, ⟨45, "DU/2000/1314"⟩, ⟨45, "DU/2001/27"⟩, ⟨45, "DU/2001/508"⟩, ⟨45, "DU/2001/635"⟩, ⟨45, "DU/2001/1069"⟩, ⟨45, "DU/2001/1070"⟩, ⟨45, "DU/2001/1353"⟩, ⟨45, "DU/2001/1368"⟩, ⟨45, "DU/2001/1546"⟩, ⟨45, "DU/2002/253"⟩, ⟨45, "DU/2002/265"⟩, ⟨45, "DU/2002/676"⟩, ⟨45, "DU/2002/764"⟩, ⟨45, "DU/2002/1069"⟩, ⟨46, "DU/2001/1447"⟩, ⟨46, "DU/2001/1800"⟩, ⟨46, "DU/2002/253"⟩, ⟨46, "DU/2002/676"⟩, ⟨46, "DU/1997/741"⟩, ⟨49, "DU/1997/938"⟩, ⟨49, "DU/2000/648"⟩, ⟨49, "DU/2000/718"⟩, ⟨49, "DU/2000/1252"⟩, ⟨49, "DU/2001/64"⟩, ⟨49, "DU/2001/1189"⟩, ⟨49, "DU/2001/1784"⟩, ⟨50, "DU/1997/939"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨6, "DU/1994/703"⟩, ⟨45, "DU/1974/157"⟩, ⟨45, "DU/1974/231"⟩, ⟨45, "DU/1984/241"⟩, ⟨45, "DU/1988/324"⟩, ⟨45, "DU/1989/21"⟩, ⟨45, "DU/1989/175"⟩, ⟨45, "DU/1990/88"⟩, ⟨45, "DU/1990/464"⟩, ⟨45, "DU/1994/509"⟩, ⟨45, "DU/1997/643"⟩, ⟨45, "DU/1997/882"⟩, ⟨45, "DU/1997/944"⟩, ⟨45, "DU/2000/852"⟩, ⟨45, "DU/2000/1191"⟩, ⟨45, "DU/2000/1319"⟩, ⟨46, "DU/2000/543"⟩, ⟨46, "DU/2002/984"⟩, ⟨49, "DU/1998/1063"⟩, ⟨50, "DU/2002/665"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_1070
