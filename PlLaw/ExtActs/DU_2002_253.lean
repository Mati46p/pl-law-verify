import PlLaw.Ext

/-! DU/2002/253: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_253
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1962/48" => .uchylony
  | "DU/1964/296" => .obowiazujacy
  | "DU/1971/114" => .obowiazujacy
  | "DU/1981/58" => .obowiazujacy
  | "DU/1982/80" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1987/127" => .uchylony
  | "DU/1990/344" => .uchylony
  | "DU/1990/504" => .uchylony
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1991/493" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1994/415" => .uchylony
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1995/433" => .obowiazujacy
  | "DU/1995/446" => .uchylony
  | "DU/2000/1037" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨32, "DU/2000/1037"⟩, ⟨92, "DU/1964/296"⟩, ⟨95, "DU/1971/114"⟩, ⟨96, "DU/1981/58"⟩, ⟨98, "DU/1982/80"⟩, ⟨99, "DU/1985/60"⟩, ⟨139, "DU/1983/173"⟩, ⟨139, "DU/1991/493"⟩, ⟨194, "DU/1991/350"⟩, ⟨195, "DU/1991/444"⟩, ⟨198, "DU/1991/464"⟩, ⟨199, "DU/1992/86"⟩, ⟨203, "DU/1993/34"⟩, ⟨207, "DU/1994/591"⟩, ⟨214, "DU/1994/627"⟩, ⟨253, "DU/1995/433"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨83, "DU/1962/48"⟩, ⟨110, "DU/1987/127"⟩, ⟨160, "DU/1990/344"⟩, ⟨185, "DU/1990/504"⟩, ⟨204, "DU/1994/415"⟩, ⟨254, "DU/1995/446"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_253
