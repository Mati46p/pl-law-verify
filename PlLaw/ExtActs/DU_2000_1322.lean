import PlLaw.Ext

/-! DU/2000/1322: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_1322
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/59" => .obowiazujacy
  | "DU/1974/157" => .uchylony
  | "DU/1974/231" => .uchylony
  | "DU/1975/234" => .obowiazujacy
  | "DU/1982/210" => .obowiazujacy
  | "DU/1983/33" => .obowiazujacy
  | "DU/1984/241" => .uchylony
  | "DU/1985/86" => .obowiazujacy
  | "DU/1986/180" => .uchylony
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
  | "DU/1995/417" => .obowiazujacy
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/189" => .obowiazujacy
  | "DU/1996/350" => .obowiazujacy
  | "DU/1996/703" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/471" => .obowiazujacy
  | "DU/1997/643" => .uchylony
  | "DU/1997/752" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/882" => .uchylony
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/940" => .obowiazujacy
  | "DU/1997/944" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/757" => .obowiazujacy
  | "DU/1999/532" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1191" => .uchylony
  | "DU/2000/1314" => .obowiazujacy
  | "DU/2000/269" => .obowiazujacy
  | "DU/2000/552" => .obowiazujacy
  | "DU/2000/665" => .obowiazujacy
  | "DU/2000/852" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1964/59"⟩, ⟨0, "DU/1975/234"⟩, ⟨0, "DU/1990/198"⟩, ⟨0, "DU/1995/417"⟩, ⟨0, "DU/1998/757"⟩, ⟨0, "DU/1999/532"⟩, ⟨6, "DU/1964/296"⟩, ⟨6, "DU/1965/113"⟩, ⟨6, "DU/1975/234"⟩, ⟨6, "DU/1982/82"⟩, ⟨6, "DU/1982/210"⟩, ⟨6, "DU/1983/33"⟩, ⟨6, "DU/1985/86"⟩, ⟨6, "DU/1987/123"⟩, ⟨6, "DU/1990/198"⟩, ⟨6, "DU/1990/306"⟩, ⟨6, "DU/1990/318"⟩, ⟨6, "DU/1991/24"⟩, ⟨6, "DU/1991/92"⟩, ⟨6, "DU/1991/496"⟩, ⟨6, "DU/1993/53"⟩, ⟨6, "DU/1995/417"⟩, ⟨6, "DU/1996/110"⟩, ⟨6, "DU/1996/189"⟩, ⟨6, "DU/1996/350"⟩, ⟨6, "DU/1996/703"⟩, ⟨6, "DU/1997/270"⟩, ⟨6, "DU/1997/348"⟩, ⟨6, "DU/1997/471"⟩, ⟨6, "DU/1997/752"⟩, ⟨6, "DU/1997/769"⟩, ⟨6, "DU/1997/934"⟩, ⟨6, "DU/1997/940"⟩, ⟨6, "DU/1998/668"⟩, ⟨6, "DU/1998/757"⟩, ⟨6, "DU/1999/532"⟩, ⟨6, "DU/2000/269"⟩, ⟨6, "DU/2000/552"⟩, ⟨6, "DU/2000/665"⟩, ⟨6, "DU/2000/1037"⟩, ⟨6, "DU/2000/1314"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1986/180"⟩, ⟨6, "DU/1974/157"⟩, ⟨6, "DU/1974/231"⟩, ⟨6, "DU/1984/241"⟩, ⟨6, "DU/1988/324"⟩, ⟨6, "DU/1989/21"⟩, ⟨6, "DU/1989/175"⟩, ⟨6, "DU/1990/88"⟩, ⟨6, "DU/1990/464"⟩, ⟨6, "DU/1994/509"⟩, ⟨6, "DU/1997/643"⟩, ⟨6, "DU/1997/882"⟩, ⟨6, "DU/1997/944"⟩, ⟨6, "DU/2000/852"⟩, ⟨6, "DU/2000/1191"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_1322
