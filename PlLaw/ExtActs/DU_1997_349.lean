import PlLaw.Ext

/-! DU/1997/349: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_349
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
  | "DU/1989/163" => .obowiazujacy
  | "DU/1989/180" => .obowiazujacy
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/297" => .uchylony
  | "DU/1990/422" => .obowiazujacy
  | "DU/1990/504" => .uchylony
  | "DU/1991/332" => .uchylony
  | "DU/1991/408" => .uchylony
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/446" => .uchylony
  | "DU/1991/464" => .obowiazujacy
  | "DU/1991/492" => .uchylony
  | "DU/1991/512" => .uchylony
  | "DU/1992/101" => .obowiazujacy
  | "DU/1992/254" => .obowiazujacy
  | "DU/1992/85" => .obowiazujacy
  | "DU/1994/1" => .uchylony
  | "DU/1994/3" => .obowiazujacy
  | "DU/1994/415" => .uchylony
  | "DU/1994/600" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1995/299" => .uchylony
  | "DU/1995/426" => .obowiazujacy
  | "DU/1995/504" => .obowiazujacy
  | "DU/1995/713" => .obowiazujacy
  | "DU/1996/189" => .obowiazujacy
  | "DU/1996/268" => .obowiazujacy
  | "DU/1996/409" => .obowiazujacy
  | "DU/1996/43" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/703" => .obowiazujacy
  | "DU/1996/775" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | "DU/1997/272" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/444"⟩, ⟨0, "DU/1992/85"⟩, ⟨0, "DU/1992/254"⟩, ⟨0, "DU/1994/3"⟩, ⟨0, "DU/1994/627"⟩, ⟨0, "DU/1995/713"⟩, ⟨0, "DU/1996/409"⟩, ⟨114, "DU/1995/426"⟩, ⟨114, "DU/1996/189"⟩, ⟨114, "DU/1996/496"⟩, ⟨114, "DU/1996/703"⟩, ⟨115, "DU/1971/114"⟩, ⟨115, "DU/1982/125"⟩, ⟨115, "DU/1983/203"⟩, ⟨115, "DU/1985/60"⟩, ⟨115, "DU/1985/100"⟩, ⟨115, "DU/1986/193"⟩, ⟨115, "DU/1988/135"⟩, ⟨115, "DU/1989/180"⟩, ⟨115, "DU/1990/422"⟩, ⟨115, "DU/1992/101"⟩, ⟨115, "DU/1994/600"⟩, ⟨115, "DU/1995/29"⟩, ⟨115, "DU/1995/310"⟩, ⟨120, "DU/1989/163"⟩, ⟨120, "DU/1989/241"⟩, ⟨120, "DU/1990/198"⟩, ⟨120, "DU/1996/496"⟩, ⟨120, "DU/1996/775"⟩, ⟨121, "DU/1992/254"⟩, ⟨121, "DU/1995/713"⟩, ⟨121, "DU/1996/409"⟩, ⟨121, "DU/1997/72"⟩, ⟨121, "DU/1997/272"⟩, ⟨122, "DU/1995/504"⟩, ⟨122, "DU/1996/268"⟩, ⟨122, "DU/1996/496"⟩, ⟨122, "DU/1996/775"⟩, ⟨122, "DU/1991/464"⟩, ⟨126, "DU/1991/444"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨114, "DU/1991/512"⟩, ⟨114, "DU/1994/1"⟩, ⟨114, "DU/1996/43"⟩, ⟨114, "DU/1997/153"⟩, ⟨115, "DU/1981/124"⟩, ⟨115, "DU/1983/35"⟩, ⟨115, "DU/1984/275"⟩, ⟨115, "DU/1988/324"⟩, ⟨115, "DU/1990/297"⟩, ⟨115, "DU/1990/504"⟩, ⟨115, "DU/1991/332"⟩, ⟨115, "DU/1991/408"⟩, ⟨120, "DU/1991/446"⟩, ⟨121, "DU/1991/492"⟩, ⟨121, "DU/1994/415"⟩, ⟨122, "DU/1995/299"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_349
