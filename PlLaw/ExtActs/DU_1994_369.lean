import PlLaw.Ext

/-! DU/1994/369: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1994_369
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/210" => .obowiazujacy
  | "DU/1983/176" => .uchylony
  | "DU/1986/192" => .uchylony
  | "DU/1987/181" => .obowiazujacy
  | "DU/1988/324" => .uchylony
  | "DU/1989/12" => .uchylony
  | "DU/1989/21" => .uchylony
  | "DU/1989/22" => .uchylony
  | "DU/1989/33" => .uchylony
  | "DU/1990/36" => .obowiazujacy
  | "DU/1990/464" => .uchylony
  | "DU/1991/373" => .obowiazujacy
  | "DU/1991/480" => .uchylony
  | "DU/1991/496" => .obowiazujacy
  | "DU/1992/359" => .uchylony
  | "DU/1992/360" => .uchylony
  | "DU/1992/406" => .obowiazujacy
  | "DU/1992/455" => .uchylony
  | "DU/1992/74" => .obowiazujacy
  | "DU/1992/85" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/127" => .obowiazujacy
  | "DU/1993/29" => .obowiazujacy
  | "DU/1993/482" => .uchylony
  | "DU/1993/646" => .obowiazujacy
  | "DU/1993/82" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/2" => .uchylony
  | "DU/1994/201" => .uchylony
  | "DU/1994/209" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨4, "DU/1993/29"⟩, ⟨4, "DU/1993/127"⟩, ⟨4, "DU/1993/646"⟩, ⟨6, "DU/1982/210"⟩, ⟨6, "DU/1987/181"⟩, ⟨6, "DU/1990/36"⟩, ⟨6, "DU/1990/87"⟩, ⟨6, "DU/1991/373"⟩, ⟨6, "DU/1991/496"⟩, ⟨6, "DU/1992/85"⟩, ⟨125, "DU/1993/646"⟩, ⟨125, "DU/1994/163"⟩, ⟨125, "DU/1992/86"⟩, ⟨154, "DU/1991/373"⟩, ⟨154, "DU/1992/74"⟩, ⟨154, "DU/1992/406"⟩, ⟨197, "DU/1993/82"⟩, ⟨206, "DU/1993/29"⟩, ⟨206, "DU/1993/127"⟩, ⟨206, "DU/1993/646"⟩, ⟨215, "DU/1993/29"⟩, ⟨219, "DU/1991/373"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨4, "DU/1992/359"⟩, ⟨4, "DU/1989/21"⟩, ⟨6, "DU/1983/176"⟩, ⟨6, "DU/1986/192"⟩, ⟨6, "DU/1988/324"⟩, ⟨6, "DU/1989/12"⟩, ⟨6, "DU/1989/33"⟩, ⟨6, "DU/1991/480"⟩, ⟨125, "DU/1993/482"⟩, ⟨125, "DU/1994/2"⟩, ⟨196, "DU/1994/209"⟩, ⟨206, "DU/1992/359"⟩, ⟨206, "DU/1989/21"⟩, ⟨215, "DU/1992/360"⟩, ⟨215, "DU/1994/2"⟩, ⟨215, "DU/1989/22"⟩, ⟨219, "DU/1990/464"⟩, ⟨219, "DU/1992/455"⟩, ⟨219, "DU/1994/201"⟩, ⟨220, "DU/1994/2"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1994_369
