import PlLaw.Ext

/-! DU/1996/496: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1996_496
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1958/39" => .uchylony
  | "DU/1960/64" => .uchylony
  | "DU/1962/48" => .uchylony
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/230" => .uchylony
  | "DU/1981/101" => .obowiazujacy
  | "DU/1981/122" => .obowiazujacy
  | "DU/1981/23" => .uchylony
  | "DU/1982/145" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1982/271" => .uchylony
  | "DU/1982/52" => .uchylony
  | "DU/1983/173" => .obowiazujacy
  | "DU/1985/49" => .obowiazujacy
  | "DU/1985/91" => .obowiazujacy
  | "DU/1985/99" => .uchylony
  | "DU/1986/70" => .uchylony
  | "DU/1987/202" => .uchylony
  | "DU/1988/2" => .uchylony
  | "DU/1989/158" => .uchylony
  | "DU/1989/163" => .obowiazujacy
  | "DU/1989/21" => .uchylony
  | "DU/1989/22" => .uchylony
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/180" => .uchylony
  | "DU/1990/191" => .obowiazujacy
  | "DU/1990/298" => .uchylony
  | "DU/1990/504" => .uchylony
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/18" => .uchylony
  | "DU/1991/260" => .uchylony
  | "DU/1991/266" => .obowiazujacy
  | "DU/1991/28" => .uchylony
  | "DU/1991/335" => .obowiazujacy
  | "DU/1991/351" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1991/442" => .uchylony
  | "DU/1991/464" => .obowiazujacy
  | "DU/1992/341" => .uchylony
  | "DU/1992/428" => .obowiazujacy
  | "DU/1993/211" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1993/598" => .uchylony
  | "DU/1993/82" => .obowiazujacy
  | "DU/1994/369" => .uchylony
  | "DU/1994/398" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/415" => .uchylony
  | "DU/1994/600" => .obowiazujacy
  | "DU/1994/703" => .uchylony
  | "DU/1994/96" => .uchylony
  | "DU/1995/163" => .uchylony
  | "DU/1995/433" => .obowiazujacy
  | "DU/1996/190" => .uchylony
  | "DU/1996/283" => .uchylony
  | "DU/1996/32" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨44, "DU/1981/101"⟩, ⟨48, "DU/1981/122"⟩, ⟨104, "DU/1964/93"⟩, ⟨110, "DU/1982/19"⟩, ⟨118, "DU/1982/145"⟩, ⟨124, "DU/1982/214"⟩, ⟨133, "DU/1983/173"⟩, ⟨142, "DU/1985/49"⟩, ⟨149, "DU/1985/91"⟩, ⟨183, "DU/1989/163"⟩, ⟨235, "DU/1990/95"⟩, ⟨307, "DU/1990/179"⟩, ⟨311, "DU/1990/191"⟩, ⟨361, "DU/1991/266"⟩, ⟨364, "DU/1991/335"⟩, ⟨373, "DU/1991/351"⟩, ⟨378, "DU/1991/400"⟩, ⟨417, "DU/1991/464"⟩, ⟨454, "DU/1992/428"⟩, ⟨455, "DU/1993/34"⟩, ⟨456, "DU/1993/82"⟩, ⟨457, "DU/1993/211"⟩, ⟨465, "DU/1994/398"⟩, ⟨471, "DU/1994/414"⟩, ⟨483, "DU/1994/600"⟩, ⟨505, "DU/1995/433"⟩, ⟨544, "DU/1996/32"⟩, ⟨566, "DU/1989/163"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨6, "DU/1958/39"⟩, ⟨19, "DU/1960/64"⟩, ⟨24, "DU/1962/48"⟩, ⟨41, "DU/1974/230"⟩, ⟨43, "DU/1981/23"⟩, ⟨111, "DU/1982/52"⟩, ⟨132, "DU/1982/271"⟩, ⟨150, "DU/1985/99"⟩, ⟨160, "DU/1986/70"⟩, ⟨164, "DU/1987/202"⟩, ⟨165, "DU/1988/2"⟩, ⟨169, "DU/1989/21"⟩, ⟨177, "DU/1989/22"⟩, ⟨178, "DU/1989/158"⟩, ⟨246, "DU/1990/180"⟩, ⟨312, "DU/1990/298"⟩, ⟨344, "DU/1990/504"⟩, ⟨350, "DU/1991/18"⟩, ⟨356, "DU/1991/28"⟩, ⟨358, "DU/1991/260"⟩, ⟨413, "DU/1991/442"⟩, ⟨453, "DU/1992/341"⟩, ⟨458, "DU/1993/598"⟩, ⟨461, "DU/1994/96"⟩, ⟨464, "DU/1994/369"⟩, ⟨476, "DU/1994/415"⟩, ⟨488, "DU/1990/298"⟩, ⟨494, "DU/1994/703"⟩, ⟨504, "DU/1995/163"⟩, ⟨545, "DU/1996/190"⟩, ⟨546, "DU/1996/283"⟩, ⟨554, "DU/1990/180"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1996_496
