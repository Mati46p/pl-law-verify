import PlLaw.Ext

/-! DU/1994/3: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1994_3
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1981/122" => .obowiazujacy
  | "DU/1984/268" => .obowiazujacy
  | "DU/1985/170" => .uchylony
  | "DU/1985/99" => .uchylony
  | "DU/1989/154" => .obowiazujacy
  | "DU/1990/191" => .obowiazujacy
  | "DU/1990/253" => .obowiazujacy
  | "DU/1990/297" => .uchylony
  | "DU/1990/385" => .uchylony
  | "DU/1990/504" => .uchylony
  | "DU/1990/541" => .obowiazujacy
  | "DU/1991/127" => .uchylony
  | "DU/1991/151" => .obowiazujacy
  | "DU/1991/194" => .uchylony
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/287" => .obowiazujacy
  | "DU/1991/329" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/446" => .uchylony
  | "DU/1991/464" => .obowiazujacy
  | "DU/1991/80" => .uchylony
  | "DU/1992/20" => .obowiazujacy
  | "DU/1992/254" => .obowiazujacy
  | "DU/1992/314" => .uchylony
  | "DU/1992/85" => .obowiazujacy
  | "DU/1993/180" => .obowiazujacy
  | "DU/1993/212" => .obowiazujacy
  | "DU/1993/29" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1993/342" => .uchylony
  | "DU/1993/431" => .uchylony
  | "DU/1993/629" => .uchylony
  | "DU/1993/82" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/464"⟩, ⟨0, "DU/1993/23"⟩, ⟨0, "DU/1993/29"⟩, ⟨64, "DU/1991/329"⟩, ⟨64, "DU/1991/444"⟩, ⟨64, "DU/1991/464"⟩, ⟨64, "DU/1993/82"⟩, ⟨64, "DU/1993/280"⟩, ⟨64, "DU/1981/122"⟩, ⟨65, "DU/1984/268"⟩, ⟨66, "DU/1991/464"⟩, ⟨66, "DU/1992/254"⟩, ⟨67, "DU/1989/154"⟩, ⟨67, "DU/1990/321"⟩, ⟨67, "DU/1991/425"⟩, ⟨67, "DU/1991/459"⟩, ⟨67, "DU/1993/34"⟩, ⟨72, "DU/1990/191"⟩, ⟨72, "DU/1990/253"⟩, ⟨72, "DU/1990/541"⟩, ⟨72, "DU/1991/151"⟩, ⟨72, "DU/1992/20"⟩, ⟨72, "DU/1993/180"⟩, ⟨73, "DU/1992/254"⟩, ⟨74, "DU/1991/24"⟩, ⟨75, "DU/1991/287"⟩, ⟨75, "DU/1991/425"⟩, ⟨75, "DU/1993/34"⟩, ⟨76, "DU/1991/425"⟩, ⟨76, "DU/1992/113"⟩, ⟨76, "DU/1992/254"⟩, ⟨76, "DU/1993/585"⟩, ⟨77, "DU/1991/444"⟩, ⟨77, "DU/1992/85"⟩, ⟨77, "DU/1992/254"⟩, ⟨95, "DU/1991/464"⟩, ⟨95, "DU/1993/212"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨64, "DU/1991/80"⟩, ⟨65, "DU/1993/431"⟩, ⟨66, "DU/1991/194"⟩, ⟨66, "DU/1985/170"⟩, ⟨67, "DU/1990/297"⟩, ⟨67, "DU/1990/504"⟩, ⟨73, "DU/1990/385"⟩, ⟨73, "DU/1992/314"⟩, ⟨74, "DU/1993/342"⟩, ⟨95, "DU/1991/127"⟩, ⟨95, "DU/1991/446"⟩, ⟨95, "DU/1993/629"⟩, ⟨95, "DU/1985/99"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1994_3
