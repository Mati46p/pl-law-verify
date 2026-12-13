import PlLaw.Ext

/-! DU/1994/324: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1994_324
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1945/279" => .obowiazujacy
  | "DU/1947/316" => .uchylony
  | "DU/1950/87" => .obowiazujacy
  | "DU/1952/172" => .uchylony
  | "DU/1957/3" => .uchylony
  | "DU/1969/95" => .uchylony
  | "DU/1985/99" => .uchylony
  | "DU/1989/155" => .obowiazujacy
  | "DU/1990/191" => .obowiazujacy
  | "DU/1990/253" => .obowiazujacy
  | "DU/1990/297" => .uchylony
  | "DU/1990/504" => .uchylony
  | "DU/1990/541" => .obowiazujacy
  | "DU/1991/127" => .uchylony
  | "DU/1991/151" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1991/446" => .uchylony
  | "DU/1991/464" => .obowiazujacy
  | "DU/1992/20" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/180" => .obowiazujacy
  | "DU/1993/212" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1993/482" => .uchylony
  | "DU/1993/629" => .uchylony
  | "DU/1993/646" => .obowiazujacy
  | "DU/1994/118" => .uchylony
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/2" => .uchylony
  | "DU/1994/285" => .obowiazujacy
  | "DU/1994/3" => .obowiazujacy
  | "DU/1994/96" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨47, "DU/1989/155"⟩, ⟨47, "DU/1990/321"⟩, ⟨47, "DU/1991/425"⟩, ⟨47, "DU/1993/34"⟩, ⟨56, "DU/1993/646"⟩, ⟨56, "DU/1994/163"⟩, ⟨56, "DU/1992/86"⟩, ⟨87, "DU/1950/87"⟩, ⟨87, "DU/1950/111"⟩, ⟨89, "DU/1945/279"⟩, ⟨90, "DU/1991/464"⟩, ⟨90, "DU/1993/212"⟩, ⟨95, "DU/1990/191"⟩, ⟨95, "DU/1990/253"⟩, ⟨95, "DU/1990/541"⟩, ⟨95, "DU/1991/151"⟩, ⟨95, "DU/1992/20"⟩, ⟨95, "DU/1993/180"⟩, ⟨95, "DU/1994/3"⟩, ⟨95, "DU/1994/285"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨47, "DU/1990/297"⟩, ⟨47, "DU/1990/504"⟩, ⟨56, "DU/1993/482"⟩, ⟨56, "DU/1994/2"⟩, ⟨80, "DU/1952/172"⟩, ⟨80, "DU/1957/3"⟩, ⟨87, "DU/1969/95"⟩, ⟨90, "DU/1991/127"⟩, ⟨90, "DU/1991/446"⟩, ⟨90, "DU/1993/629"⟩, ⟨90, "DU/1994/96"⟩, ⟨90, "DU/1994/118"⟩, ⟨90, "DU/1985/99"⟩, ⟨101, "DU/1947/316"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1994_324
