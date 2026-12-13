import PlLaw.Ext

/-! DU/2002/1069: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_1069
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/157" => .uchylony
  | "DU/1974/231" => .uchylony
  | "DU/1975/234" => .obowiazujacy
  | "DU/1982/124" => .obowiazujacy
  | "DU/1982/145" => .obowiazujacy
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
  | "DU/1991/253" => .uchylony
  | "DU/1991/496" => .obowiazujacy
  | "DU/1991/92" => .obowiazujacy
  | "DU/1993/53" => .obowiazujacy
  | "DU/1994/509" => .uchylony
  | "DU/1995/417" => .obowiazujacy
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/189" => .obowiazujacy
  | "DU/1996/350" => .obowiazujacy
  | "DU/1996/703" => .obowiazujacy
  | "DU/1997/143" => .uchylony
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/471" => .obowiazujacy
  | "DU/1997/643" => .uchylony
  | "DU/1997/752" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/782" => .obowiazujacy
  | "DU/1997/882" => .uchylony
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/940" => .obowiazujacy
  | "DU/1997/944" => .uchylony
  | "DU/1998/1063" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/757" => .obowiazujacy
  | "DU/1999/1178" => .uchylony
  | "DU/1999/484" => .obowiazujacy
  | "DU/1999/532" => .obowiazujacy
  | "DU/1999/853" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1191" => .uchylony
  | "DU/2000/1314" => .obowiazujacy
  | "DU/2000/1319" => .uchylony
  | "DU/2000/269" => .obowiazujacy
  | "DU/2000/552" => .obowiazujacy
  | "DU/2000/665" => .obowiazujacy
  | "DU/2000/852" => .uchylony
  | "DU/2001/1069" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2001/1368" => .obowiazujacy
  | "DU/2001/1546" => .obowiazujacy
  | "DU/2001/27" => .obowiazujacy
  | "DU/2001/508" => .obowiazujacy
  | "DU/2001/635" => .obowiazujacy
  | "DU/2002/1058" => .uchylony
  | "DU/2002/1059" => .uchylony
  | "DU/2002/253" => .obowiazujacy
  | "DU/2002/265" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2002/764" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨31, "DU/1982/124"⟩, ⟨31, "DU/1982/145"⟩, ⟨47, "DU/1982/124"⟩, ⟨89, "DU/1982/124"⟩, ⟨165, "DU/1964/296"⟩, ⟨165, "DU/1965/113"⟩, ⟨165, "DU/1975/234"⟩, ⟨165, "DU/1982/82"⟩, ⟨165, "DU/1982/210"⟩, ⟨165, "DU/1983/33"⟩, ⟨165, "DU/1985/86"⟩, ⟨165, "DU/1987/123"⟩, ⟨165, "DU/1990/198"⟩, ⟨165, "DU/1990/306"⟩, ⟨165, "DU/1990/318"⟩, ⟨165, "DU/1991/24"⟩, ⟨165, "DU/1991/92"⟩, ⟨165, "DU/1991/496"⟩, ⟨165, "DU/1993/53"⟩, ⟨165, "DU/1995/417"⟩, ⟨165, "DU/1996/110"⟩, ⟨165, "DU/1996/189"⟩, ⟨165, "DU/1996/350"⟩, ⟨165, "DU/1996/703"⟩, ⟨165, "DU/1997/270"⟩, ⟨165, "DU/1997/348"⟩, ⟨165, "DU/1997/471"⟩, ⟨165, "DU/1997/752"⟩, ⟨165, "DU/1997/769"⟩, ⟨165, "DU/1997/934"⟩, ⟨165, "DU/1997/940"⟩, ⟨165, "DU/1998/668"⟩, ⟨165, "DU/1998/757"⟩, ⟨165, "DU/1999/532"⟩, ⟨165, "DU/2000/269"⟩, ⟨165, "DU/2000/552"⟩, ⟨165, "DU/2000/665"⟩, ⟨165, "DU/2000/1037"⟩, ⟨165, "DU/2000/1314"⟩, ⟨165, "DU/2001/27"⟩, ⟨165, "DU/2001/508"⟩, ⟨165, "DU/2001/635"⟩, ⟨165, "DU/2001/1069"⟩, ⟨165, "DU/2001/1070"⟩, ⟨165, "DU/2001/1353"⟩, ⟨165, "DU/2001/1368"⟩, ⟨165, "DU/2001/1546"⟩, ⟨165, "DU/2002/253"⟩, ⟨165, "DU/2002/265"⟩, ⟨165, "DU/2002/676"⟩, ⟨165, "DU/2002/764"⟩, ⟨168, "DU/1982/124"⟩, ⟨177, "DU/1982/145"⟩, ⟨186, "DU/1997/471"⟩, ⟨186, "DU/1997/782"⟩, ⟨186, "DU/1999/853"⟩, ⟨189, "DU/1999/484"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨31, "DU/2002/1058"⟩, ⟨31, "DU/2002/1059"⟩, ⟨165, "DU/1974/157"⟩, ⟨165, "DU/1974/231"⟩, ⟨165, "DU/1984/241"⟩, ⟨165, "DU/1988/324"⟩, ⟨165, "DU/1989/21"⟩, ⟨165, "DU/1989/175"⟩, ⟨165, "DU/1990/88"⟩, ⟨165, "DU/1990/464"⟩, ⟨165, "DU/1994/509"⟩, ⟨165, "DU/1997/643"⟩, ⟨165, "DU/1997/882"⟩, ⟨165, "DU/1997/944"⟩, ⟨165, "DU/2000/852"⟩, ⟨165, "DU/2000/1191"⟩, ⟨165, "DU/2000/1319"⟩, ⟨168, "DU/2002/1058"⟩, ⟨177, "DU/2002/1059"⟩, ⟨189, "DU/1997/143"⟩, ⟨189, "DU/1998/1063"⟩, ⟨189, "DU/1999/1178"⟩, ⟨189, "DU/1991/253"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_1069
