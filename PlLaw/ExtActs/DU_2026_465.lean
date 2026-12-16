import PlLaw.Ext

/-! DU/2026/465: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2026_465
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1993/211" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2000/443" => .obowiazujacy
  | "DU/2001/1545" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2003/1152" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2014/1533" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/649" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | "DU/2026/465" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨27, "DU/2001/1545"⟩, ⟨28, "DU/2002/1112"⟩, ⟨29, "DU/2002/1112"⟩, ⟨32, "DU/2002/1112"⟩, ⟨34, "DU/2002/1112"⟩, ⟨36, "DU/2014/1533"⟩, ⟨37, "DU/1960/168"⟩, ⟨49, "DU/2024/1221"⟩, ⟨52, "DU/2022/655"⟩, ⟨121, "DU/2024/1221"⟩, ⟨122, "DU/2024/1221"⟩, ⟨123, "DU/2024/1221"⟩, ⟨127, "DU/1997/553"⟩, ⟨130, "DU/1993/211"⟩, ⟨131, "DU/2010/1228"⟩, ⟨225, "DU/2024/1221"⟩, ⟨226, "DU/2024/1221"⟩, ⟨227, "DU/2024/1221"⟩, ⟨230, "DU/1997/553"⟩, ⟨234, "DU/2018/649"⟩, ⟨234, "DU/2000/443"⟩, ⟨241, "DU/1998/1118"⟩, ⟨242, "DU/2018/1668"⟩, ⟨262, "DU/2003/1152"⟩, ⟨324, "DU/1964/93"⟩, ⟨325, "DU/1997/553"⟩, ⟨369, "DU/1966/151"⟩, ⟨374, "DU/2005/565"⟩, ⟨421, "DU/2007/590"⟩, ⟨486, "DU/1997/555"⟩, ⟨510, "DU/1960/168"⟩, ⟨513, "DU/2014/1533"⟩, ⟨528, "DU/2026/465"⟩, ⟨577, "DU/2014/1533"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2026_465
