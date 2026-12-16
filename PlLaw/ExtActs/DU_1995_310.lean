import PlLaw.Ext

/-! DU/1995/310: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1995_310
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
  | "DU/1989/408" => .uchylony
  | "DU/1990/149" => .uchylony
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/297" => .uchylony
  | "DU/1990/422" => .obowiazujacy
  | "DU/1990/504" => .uchylony
  | "DU/1991/128" => .uchylony
  | "DU/1991/179" => .obowiazujacy
  | "DU/1991/293" => .uchylony
  | "DU/1991/321" => .uchylony
  | "DU/1991/332" => .uchylony
  | "DU/1991/408" => .uchylony
  | "DU/1991/451" => .uchylony
  | "DU/1991/452" => .uchylony
  | "DU/1991/457" => .uchylony
  | "DU/1991/460" => .uchylony
  | "DU/1992/101" => .obowiazujacy
  | "DU/1993/127" => .obowiazujacy
  | "DU/1993/212" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1993/646" => .obowiazujacy
  | "DU/1994/600" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1994/96" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1993/34"⟩, ⟨64, "DU/1971/114"⟩, ⟨64, "DU/1982/125"⟩, ⟨64, "DU/1983/203"⟩, ⟨64, "DU/1985/60"⟩, ⟨64, "DU/1985/100"⟩, ⟨64, "DU/1986/193"⟩, ⟨64, "DU/1988/135"⟩, ⟨64, "DU/1989/180"⟩, ⟨64, "DU/1990/422"⟩, ⟨64, "DU/1992/101"⟩, ⟨64, "DU/1994/600"⟩, ⟨64, "DU/1995/29"⟩, ⟨65, "DU/1990/198"⟩, ⟨65, "DU/1991/179"⟩, ⟨65, "DU/1993/127"⟩, ⟨65, "DU/1993/212"⟩, ⟨65, "DU/1993/646"⟩, ⟨65, "DU/1994/627"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1990/504"⟩, ⟨0, "DU/1991/293"⟩, ⟨0, "DU/1991/451"⟩, ⟨64, "DU/1981/124"⟩, ⟨64, "DU/1983/35"⟩, ⟨64, "DU/1984/275"⟩, ⟨64, "DU/1988/324"⟩, ⟨64, "DU/1990/297"⟩, ⟨64, "DU/1990/504"⟩, ⟨64, "DU/1991/332"⟩, ⟨64, "DU/1991/408"⟩, ⟨65, "DU/1988/324"⟩, ⟨65, "DU/1990/149"⟩, ⟨65, "DU/1990/504"⟩, ⟨65, "DU/1991/128"⟩, ⟨65, "DU/1991/321"⟩, ⟨65, "DU/1991/452"⟩, ⟨65, "DU/1991/457"⟩, ⟨65, "DU/1991/460"⟩, ⟨65, "DU/1994/96"⟩, ⟨70, "DU/1989/408"⟩, ⟨70, "DU/1990/504"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1995_310
