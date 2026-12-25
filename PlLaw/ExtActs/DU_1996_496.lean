import PlLaw.Ext

/-! DU/1996/496: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1996_496
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1958/39" => .uchylony
  | "DU/1960/168" => .obowiazujacy
  | "DU/1960/311" => .uchylony
  | "DU/1960/64" => .uchylony
  | "DU/1962/48" => .uchylony
  | "DU/1967/220" => .uchylony
  | "DU/1974/230" => .uchylony
  | "DU/1980/6" => .uchylony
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
  | "DU/1987/178" => .uchylony
  | "DU/1987/202" => .uchylony
  | "DU/1988/2" => .uchylony
  | "DU/1989/158" => .uchylony
  | "DU/1989/163" => .obowiazujacy
  | "DU/1989/21" => .uchylony
  | "DU/1989/22" => .uchylony
  | "DU/1989/445" => .uchylony
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/180" => .uchylony
  | "DU/1990/191" => .obowiazujacy
  | "DU/1990/298" => .uchylony
  | "DU/1990/462" => .obowiazujacy
  | "DU/1990/504" => .uchylony
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/155" => .uchylony
  | "DU/1991/18" => .uchylony
  | "DU/1991/260" => .uchylony
  | "DU/1991/266" => .obowiazujacy
  | "DU/1991/28" => .uchylony
  | "DU/1991/335" => .obowiazujacy
  | "DU/1991/351" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1991/442" => .uchylony
  | "DU/1991/452" => .uchylony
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
  | "DU/1994/627" => .obowiazujacy
  | "DU/1994/703" => .uchylony
  | "DU/1994/96" => .uchylony
  | "DU/1995/163" => .uchylony
  | "DU/1995/433" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1996/190" => .uchylony
  | "DU/1996/283" => .uchylony
  | "DU/1996/32" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨14, "DU/1960/168"⟩, ⟨37, "DU/1981/101"⟩, ⟨38, "DU/1981/122"⟩, ⟨70, "DU/1982/19"⟩, ⟨77, "DU/1982/145"⟩, ⟨82, "DU/1982/214"⟩, ⟨91, "DU/1983/173"⟩, ⟨95, "DU/1985/49"⟩, ⟨98, "DU/1985/91"⟩, ⟨131, "DU/1989/163"⟩, ⟨150, "DU/1990/95"⟩, ⟨165, "DU/1990/179"⟩, ⟨169, "DU/1990/191"⟩, ⟨183, "DU/1990/462"⟩, ⟨203, "DU/1991/266"⟩, ⟨206, "DU/1991/335"⟩, ⟨215, "DU/1991/351"⟩, ⟨220, "DU/1991/400"⟩, ⟨226, "DU/1991/425"⟩, ⟨243, "DU/1991/464"⟩, ⟨262, "DU/1992/428"⟩, ⟨263, "DU/1993/34"⟩, ⟨264, "DU/1993/82"⟩, ⟨265, "DU/1993/211"⟩, ⟨273, "DU/1994/398"⟩, ⟨279, "DU/1994/414"⟩, ⟨291, "DU/1994/600"⟩, ⟨298, "DU/1994/627"⟩, ⟨311, "DU/1995/433"⟩, ⟨322, "DU/1995/654"⟩, ⟨329, "DU/1996/32"⟩, ⟨356, "DU/1981/122"⟩, ⟨360, "DU/1989/163"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨6, "DU/1958/39"⟩, ⟨13, "DU/1960/64"⟩, ⟨17, "DU/1960/311"⟩, ⟨18, "DU/1962/48"⟩, ⟨28, "DU/1967/220"⟩, ⟨34, "DU/1974/230"⟩, ⟨35, "DU/1980/6"⟩, ⟨36, "DU/1981/23"⟩, ⟨71, "DU/1982/52"⟩, ⟨90, "DU/1982/271"⟩, ⟨99, "DU/1985/99"⟩, ⟨109, "DU/1986/70"⟩, ⟨110, "DU/1987/178"⟩, ⟨113, "DU/1987/202"⟩, ⟨114, "DU/1988/2"⟩, ⟨117, "DU/1989/21"⟩, ⟨125, "DU/1989/22"⟩, ⟨126, "DU/1989/158"⟩, ⟨132, "DU/1989/445"⟩, ⟨161, "DU/1990/180"⟩, ⟨170, "DU/1990/298"⟩, ⟨187, "DU/1990/504"⟩, ⟨192, "DU/1991/18"⟩, ⟨198, "DU/1991/28"⟩, ⟨199, "DU/1991/155"⟩, ⟨200, "DU/1991/260"⟩, ⟨239, "DU/1991/442"⟩, ⟨240, "DU/1991/452"⟩, ⟨261, "DU/1992/341"⟩, ⟨266, "DU/1993/598"⟩, ⟨269, "DU/1994/96"⟩, ⟨272, "DU/1994/369"⟩, ⟨284, "DU/1994/415"⟩, ⟨302, "DU/1994/703"⟩, ⟨310, "DU/1995/163"⟩, ⟨330, "DU/1996/190"⟩, ⟨331, "DU/1996/283"⟩, ⟨344, "DU/1990/180"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1996_496
