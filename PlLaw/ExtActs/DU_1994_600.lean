import PlLaw.Ext

/-! DU/1994/600: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1994_600
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1920/178" => .obowiazujacy
  | "DU/1933/202" => .uchylony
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
  | "DU/1988/325" => .uchylony
  | "DU/1990/297" => .uchylony
  | "DU/1990/298" => .uchylony
  | "DU/1990/422" => .obowiazujacy
  | "DU/1990/498" => .uchylony
  | "DU/1990/504" => .uchylony
  | "DU/1991/253" => .uchylony
  | "DU/1991/31" => .obowiazujacy
  | "DU/1991/332" => .uchylony
  | "DU/1991/408" => .uchylony
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/480" => .uchylony
  | "DU/1992/101" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨107, "DU/1990/466"⟩, ⟨107, "DU/1920/178"⟩, ⟨108, "DU/1971/114"⟩, ⟨108, "DU/1982/125"⟩, ⟨108, "DU/1983/203"⟩, ⟨108, "DU/1985/60"⟩, ⟨108, "DU/1985/100"⟩, ⟨108, "DU/1986/193"⟩, ⟨108, "DU/1988/135"⟩, ⟨108, "DU/1990/422"⟩, ⟨108, "DU/1992/101"⟩, ⟨109, "DU/1991/31"⟩, ⟨109, "DU/1991/444"⟩, ⟨109, "DU/1992/86"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨107, "DU/1933/202"⟩, ⟨107, "DU/1988/325"⟩, ⟨108, "DU/1981/124"⟩, ⟨108, "DU/1983/35"⟩, ⟨108, "DU/1984/275"⟩, ⟨108, "DU/1988/324"⟩, ⟨108, "DU/1990/297"⟩, ⟨108, "DU/1990/504"⟩, ⟨108, "DU/1991/332"⟩, ⟨108, "DU/1991/408"⟩, ⟨111, "DU/1990/298"⟩, ⟨111, "DU/1990/498"⟩, ⟨111, "DU/1991/253"⟩, ⟨111, "DU/1991/480"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1994_600
