import PlLaw.Ext

/-! DU/1997/152: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_152
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1934/32" => .uchylony
  | "DU/1934/976" => .uchylony
  | "DU/1938/628" => .uchylony
  | "DU/1947/104" => .obowiazujacy
  | "DU/1950/458" => .uchylony
  | "DU/1956/61" => .uchylony
  | "DU/1960/168" => .obowiazujacy
  | "DU/1969/94" => .uchylony
  | "DU/1974/157" => .uchylony
  | "DU/1979/97" => .uchylony
  | "DU/1982/125" => .obowiazujacy
  | "DU/1982/271" => .uchylony
  | "DU/1982/273" => .uchylony
  | "DU/1983/203" => .obowiazujacy
  | "DU/1983/35" => .uchylony
  | "DU/1985/100" => .obowiazujacy
  | "DU/1985/15" => .uchylony
  | "DU/1987/83" => .uchylony
  | "DU/1988/135" => .obowiazujacy
  | "DU/1989/154" => .obowiazujacy
  | "DU/1989/158" => .uchylony
  | "DU/1989/180" => .obowiazujacy
  | "DU/1990/120" => .uchylony
  | "DU/1990/422" => .obowiazujacy
  | "DU/1990/84" => .uchylony
  | "DU/1991/452" => .uchylony
  | "DU/1992/101" => .obowiazujacy
  | "DU/1993/211" => .obowiazujacy
  | "DU/1993/68" => .uchylony
  | "DU/1993/78" => .obowiazujacy
  | "DU/1994/615" => .uchylony
  | "DU/1995/475" => .obowiazujacy
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/646" => .obowiazujacy
  | "DU/1997/31" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨261, "DU/1960/168"⟩, ⟨269, "DU/1982/125"⟩, ⟨269, "DU/1983/203"⟩, ⟨269, "DU/1985/100"⟩, ⟨269, "DU/1988/135"⟩, ⟨269, "DU/1989/154"⟩, ⟨269, "DU/1989/180"⟩, ⟨269, "DU/1990/422"⟩, ⟨269, "DU/1992/101"⟩, ⟨269, "DU/1993/78"⟩, ⟨269, "DU/1995/475"⟩, ⟨269, "DU/1996/646"⟩, ⟨269, "DU/1997/31"⟩, ⟨272, "DU/1996/496"⟩, ⟨275, "DU/1993/211"⟩, ⟨275, "DU/1996/496"⟩, ⟨289, "DU/1947/104"⟩, ⟨290, "DU/1950/489"⟩, ⟨290, "DU/1993/78"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨269, "DU/1969/94"⟩, ⟨269, "DU/1974/157"⟩, ⟨269, "DU/1979/97"⟩, ⟨269, "DU/1982/271"⟩, ⟨269, "DU/1982/273"⟩, ⟨269, "DU/1983/35"⟩, ⟨269, "DU/1985/15"⟩, ⟨269, "DU/1987/83"⟩, ⟨269, "DU/1990/84"⟩, ⟨269, "DU/1994/615"⟩, ⟨272, "DU/1989/158"⟩, ⟨272, "DU/1990/120"⟩, ⟨275, "DU/1991/452"⟩, ⟨275, "DU/1993/68"⟩, ⟨289, "DU/1934/32"⟩, ⟨289, "DU/1934/976"⟩, ⟨289, "DU/1938/628"⟩, ⟨289, "DU/1989/158"⟩, ⟨290, "DU/1950/458"⟩, ⟨290, "DU/1956/61"⟩, ⟨290, "DU/1989/158"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_152
