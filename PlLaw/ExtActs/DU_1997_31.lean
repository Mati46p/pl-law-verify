import PlLaw.Ext

/-! DU/1997/31: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_31
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1961/43" => .uchylony
  | "DU/1967/220" => .uchylony
  | "DU/1969/94" => .uchylony
  | "DU/1969/96" => .uchylony
  | "DU/1974/157" => .uchylony
  | "DU/1979/97" => .uchylony
  | "DU/1982/124" => .obowiazujacy
  | "DU/1982/125" => .obowiazujacy
  | "DU/1982/271" => .uchylony
  | "DU/1982/273" => .uchylony
  | "DU/1983/203" => .obowiazujacy
  | "DU/1983/35" => .uchylony
  | "DU/1985/100" => .obowiazujacy
  | "DU/1985/138" => .uchylony
  | "DU/1985/15" => .uchylony
  | "DU/1985/60" => .obowiazujacy
  | "DU/1987/123" => .obowiazujacy
  | "DU/1987/83" => .uchylony
  | "DU/1988/132" => .obowiazujacy
  | "DU/1988/135" => .obowiazujacy
  | "DU/1988/324" => .uchylony
  | "DU/1989/154" => .obowiazujacy
  | "DU/1989/180" => .obowiazujacy
  | "DU/1989/192" => .obowiazujacy
  | "DU/1989/445" => .uchylony
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/251" => .obowiazujacy
  | "DU/1990/306" => .obowiazujacy
  | "DU/1990/422" => .obowiazujacy
  | "DU/1990/461" => .obowiazujacy
  | "DU/1990/84" => .uchylony
  | "DU/1991/332" => .uchylony
  | "DU/1991/371" => .obowiazujacy
  | "DU/1991/442" => .uchylony
  | "DU/1992/101" => .obowiazujacy
  | "DU/1992/16" => .uchylony
  | "DU/1992/254" => .obowiazujacy
  | "DU/1993/212" => .obowiazujacy
  | "DU/1993/78" => .obowiazujacy
  | "DU/1994/165" => .uchylony
  | "DU/1994/312" => .uchylony
  | "DU/1994/332" => .uchylony
  | "DU/1994/615" => .uchylony
  | "DU/1994/627" => .obowiazujacy
  | "DU/1995/427" => .uchylony
  | "DU/1995/433" => .obowiazujacy
  | "DU/1995/434" => .uchylony
  | "DU/1995/443" => .obowiazujacy
  | "DU/1995/475" => .obowiazujacy
  | "DU/1996/44" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/56" => .obowiazujacy
  | "DU/1996/646" => .obowiazujacy
  | "DU/1996/720" => .obowiazujacy
  | "DU/1996/756" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1989/192"⟩, ⟨4, "DU/1992/174"⟩, ⟨4, "DU/1992/254"⟩, ⟨4, "DU/1996/56"⟩, ⟨4, "DU/1996/496"⟩, ⟨5, "DU/1982/125"⟩, ⟨5, "DU/1983/203"⟩, ⟨5, "DU/1985/100"⟩, ⟨5, "DU/1988/135"⟩, ⟨5, "DU/1989/154"⟩, ⟨5, "DU/1989/180"⟩, ⟨5, "DU/1990/422"⟩, ⟨5, "DU/1992/101"⟩, ⟨5, "DU/1993/78"⟩, ⟨5, "DU/1995/475"⟩, ⟨5, "DU/1996/646"⟩, ⟨6, "DU/1982/124"⟩, ⟨6, "DU/1983/203"⟩, ⟨6, "DU/1985/100"⟩, ⟨6, "DU/1987/123"⟩, ⟨6, "DU/1988/135"⟩, ⟨6, "DU/1989/154"⟩, ⟨6, "DU/1989/180"⟩, ⟨6, "DU/1990/198"⟩, ⟨6, "DU/1990/251"⟩, ⟨6, "DU/1990/306"⟩, ⟨6, "DU/1990/422"⟩, ⟨6, "DU/1991/371"⟩, ⟨6, "DU/1992/101"⟩, ⟨6, "DU/1995/443"⟩, ⟨6, "DU/1995/475"⟩, ⟨6, "DU/1996/720"⟩, ⟨10, "DU/1985/60"⟩, ⟨10, "DU/1988/132"⟩, ⟨10, "DU/1989/192"⟩, ⟨10, "DU/1990/198"⟩, ⟨10, "DU/1993/212"⟩, ⟨10, "DU/1994/627"⟩, ⟨11, "DU/1996/496"⟩, ⟨15, "DU/1990/461"⟩, ⟨16, "DU/1995/433"⟩, ⟨16, "DU/1996/496"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1961/43"⟩, ⟨0, "DU/1983/35"⟩, ⟨0, "DU/1988/324"⟩, ⟨4, "DU/1992/16"⟩, ⟨4, "DU/1994/165"⟩, ⟨4, "DU/1996/44"⟩, ⟨4, "DU/1967/220"⟩, ⟨5, "DU/1969/94"⟩, ⟨5, "DU/1974/157"⟩, ⟨5, "DU/1979/97"⟩, ⟨5, "DU/1982/271"⟩, ⟨5, "DU/1982/273"⟩, ⟨5, "DU/1983/35"⟩, ⟨5, "DU/1985/15"⟩, ⟨5, "DU/1987/83"⟩, ⟨5, "DU/1990/84"⟩, ⟨5, "DU/1994/615"⟩, ⟨6, "DU/1969/96"⟩, ⟨6, "DU/1982/273"⟩, ⟨6, "DU/1985/138"⟩, ⟨6, "DU/1991/442"⟩, ⟨6, "DU/1994/332"⟩, ⟨6, "DU/1994/615"⟩, ⟨6, "DU/1996/756"⟩, ⟨10, "DU/1991/332"⟩, ⟨11, "DU/1994/312"⟩, ⟨11, "DU/1995/427"⟩, ⟨11, "DU/1995/434"⟩, ⟨11, "DU/1989/445"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_31
