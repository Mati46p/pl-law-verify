import PlLaw.Ext

/-! DU/1996/646: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1996_646
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1969/94" => .uchylony
  | "DU/1974/157" => .uchylony
  | "DU/1976/122" => .uchylony
  | "DU/1979/97" => .uchylony
  | "DU/1982/125" => .obowiazujacy
  | "DU/1982/147" => .obowiazujacy
  | "DU/1982/210" => .obowiazujacy
  | "DU/1982/271" => .uchylony
  | "DU/1982/273" => .uchylony
  | "DU/1982/81" => .obowiazujacy
  | "DU/1983/203" => .obowiazujacy
  | "DU/1983/35" => .uchylony
  | "DU/1984/242" => .uchylony
  | "DU/1985/100" => .obowiazujacy
  | "DU/1985/15" => .uchylony
  | "DU/1985/99" => .uchylony
  | "DU/1987/83" => .uchylony
  | "DU/1988/135" => .obowiazujacy
  | "DU/1989/154" => .obowiazujacy
  | "DU/1989/180" => .obowiazujacy
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/422" => .obowiazujacy
  | "DU/1990/464" => .uchylony
  | "DU/1990/84" => .uchylony
  | "DU/1991/422" => .uchylony
  | "DU/1991/464" => .obowiazujacy
  | "DU/1991/496" => .obowiazujacy
  | "DU/1992/101" => .obowiazujacy
  | "DU/1993/78" => .obowiazujacy
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/509" => .uchylony
  | "DU/1994/535" => .obowiazujacy
  | "DU/1994/615" => .uchylony
  | "DU/1994/96" => .uchylony
  | "DU/1995/417" => .obowiazujacy
  | "DU/1995/475" => .obowiazujacy
  | "DU/1995/684" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1993/78"⟩, ⟨0, "DU/1995/334"⟩, ⟨12, "DU/1964/93"⟩, ⟨12, "DU/1971/252"⟩, ⟨12, "DU/1982/81"⟩, ⟨12, "DU/1982/147"⟩, ⟨12, "DU/1982/210"⟩, ⟨12, "DU/1989/11"⟩, ⟨12, "DU/1990/198"⟩, ⟨12, "DU/1990/321"⟩, ⟨12, "DU/1991/464"⟩, ⟨12, "DU/1991/496"⟩, ⟨12, "DU/1993/78"⟩, ⟨12, "DU/1994/388"⟩, ⟨12, "DU/1995/417"⟩, ⟨15, "DU/1982/125"⟩, ⟨15, "DU/1983/203"⟩, ⟨15, "DU/1985/100"⟩, ⟨15, "DU/1988/135"⟩, ⟨15, "DU/1989/154"⟩, ⟨15, "DU/1989/180"⟩, ⟨15, "DU/1990/422"⟩, ⟨15, "DU/1992/101"⟩, ⟨15, "DU/1993/78"⟩, ⟨15, "DU/1995/475"⟩, ⟨21, "DU/1994/535"⟩, ⟨36, "DU/1993/78"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨12, "DU/1976/122"⟩, ⟨12, "DU/1984/242"⟩, ⟨12, "DU/1985/99"⟩, ⟨12, "DU/1990/464"⟩, ⟨12, "DU/1994/96"⟩, ⟨12, "DU/1994/509"⟩, ⟨15, "DU/1969/94"⟩, ⟨15, "DU/1974/157"⟩, ⟨15, "DU/1979/97"⟩, ⟨15, "DU/1982/271"⟩, ⟨15, "DU/1982/273"⟩, ⟨15, "DU/1983/35"⟩, ⟨15, "DU/1985/15"⟩, ⟨15, "DU/1987/83"⟩, ⟨15, "DU/1990/84"⟩, ⟨15, "DU/1994/615"⟩, ⟨21, "DU/1991/422"⟩, ⟨21, "DU/1995/684"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1996_646
