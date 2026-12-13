import PlLaw.Ext

/-! DU/2000/1228: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_1228
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1971/114" => .obowiazujacy
  | "DU/1981/124" => .uchylony
  | "DU/1982/125" => .obowiazujacy
  | "DU/1983/203" => .obowiazujacy
  | "DU/1983/35" => .uchylony
  | "DU/1984/275" => .uchylony
  | "DU/1985/100" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1986/193" => .obowiazujacy
  | "DU/1988/135" => .obowiazujacy
  | "DU/1988/324" => .uchylony
  | "DU/1989/180" => .obowiazujacy
  | "DU/1990/297" => .uchylony
  | "DU/1990/422" => .obowiazujacy
  | "DU/1990/504" => .uchylony
  | "DU/1991/332" => .uchylony
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/408" => .uchylony
  | "DU/1992/101" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/600" => .obowiazujacy
  | "DU/1995/475" => .obowiazujacy
  | "DU/1996/496" => .obowiazujacy
  | "DU/1997/349" => .obowiazujacy
  | "DU/1997/369" => .uchylony
  | "DU/1997/539" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/661" => .obowiazujacy
  | "DU/1997/677" => .uchylony
  | "DU/1997/724" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/779" => .obowiazujacy
  | "DU/1997/884" => .obowiazujacy
  | "DU/1997/942" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/717" => .obowiazujacy
  | "DU/1999/1178" => .uchylony
  | "DU/1999/931" => .obowiazujacy
  | "DU/2000/1100" => .uchylony
  | "DU/2000/1104" => .obowiazujacy
  | "DU/2000/176" => .uchylony
  | "DU/2000/270" => .uchylony
  | "DU/2000/271" => .uchylony
  | "DU/2000/654" => .uchylony
  | "DU/2000/700" => .obowiazujacy
  | "DU/2000/703" => .obowiazujacy
  | "DU/2000/816" => .obowiazujacy
  | "DU/2000/852" => .uchylony
  | "DU/2000/855" => .uchylony
  | "DU/2000/958" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1994/600"⟩, ⟨0, "DU/1996/496"⟩, ⟨0, "DU/1997/770"⟩, ⟨0, "DU/1998/668"⟩, ⟨34, "DU/1971/114"⟩, ⟨34, "DU/1982/125"⟩, ⟨34, "DU/1983/203"⟩, ⟨34, "DU/1985/60"⟩, ⟨34, "DU/1985/100"⟩, ⟨34, "DU/1986/193"⟩, ⟨34, "DU/1988/135"⟩, ⟨34, "DU/1989/180"⟩, ⟨34, "DU/1990/422"⟩, ⟨34, "DU/1992/101"⟩, ⟨34, "DU/1994/600"⟩, ⟨34, "DU/1995/29"⟩, ⟨34, "DU/1995/310"⟩, ⟨34, "DU/1995/475"⟩, ⟨34, "DU/1997/349"⟩, ⟨34, "DU/1997/539"⟩, ⟨34, "DU/1997/602"⟩, ⟨34, "DU/1997/661"⟩, ⟨34, "DU/1997/724"⟩, ⟨34, "DU/1997/779"⟩, ⟨34, "DU/1997/884"⟩, ⟨34, "DU/1998/717"⟩, ⟨34, "DU/1999/931"⟩, ⟨35, "DU/2000/703"⟩, ⟨35, "DU/2000/816"⟩, ⟨35, "DU/2000/1104"⟩, ⟨35, "DU/1991/350"⟩, ⟨38, "DU/2000/700"⟩, ⟨38, "DU/2000/958"⟩, ⟨38, "DU/1992/86"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨34, "DU/1981/124"⟩, ⟨34, "DU/1983/35"⟩, ⟨34, "DU/1984/275"⟩, ⟨34, "DU/1988/324"⟩, ⟨34, "DU/1990/297"⟩, ⟨34, "DU/1990/504"⟩, ⟨34, "DU/1991/332"⟩, ⟨34, "DU/1991/408"⟩, ⟨34, "DU/1997/369"⟩, ⟨34, "DU/1997/677"⟩, ⟨34, "DU/1997/942"⟩, ⟨34, "DU/1999/1178"⟩, ⟨34, "DU/2000/271"⟩, ⟨34, "DU/2000/852"⟩, ⟨34, "DU/2000/855"⟩, ⟨35, "DU/2000/176"⟩, ⟨35, "DU/2000/270"⟩, ⟨38, "DU/2000/654"⟩, ⟨38, "DU/2000/1100"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_1228
