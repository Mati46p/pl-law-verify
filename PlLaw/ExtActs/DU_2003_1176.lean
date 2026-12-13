import PlLaw.Ext

/-! DU/2003/1176: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_1176
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/59" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1974/85" => .uchylony
  | "DU/1990/385" => .uchylony
  | "DU/1990/461" => .obowiazujacy
  | "DU/1990/506" => .uchylony
  | "DU/1991/425" => .obowiazujacy
  | "DU/1991/515" => .obowiazujacy
  | "DU/1991/517" => .obowiazujacy
  | "DU/1993/284" => .obowiazujacy
  | "DU/1995/1" => .uchylony
  | "DU/1995/175" => .obowiazujacy
  | "DU/1995/176" => .uchylony
  | "DU/1996/329" => .uchylony
  | "DU/1997/739" => .uchylony
  | "DU/1998/414" => .uchylony
  | "DU/1998/651" => .uchylony
  | "DU/1998/962" => .obowiazujacy
  | "DU/1999/1178" => .uchylony
  | "DU/2000/960" => .uchylony
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2001/1384" => .uchylony
  | "DU/2001/1400" => .uchylony
  | "DU/2001/960" => .uchylony
  | "DU/2002/1180" => .uchylony
  | "DU/2002/1271" => .obowiazujacy
  | "DU/2002/365" => .obowiazujacy
  | "DU/2002/675" => .uchylony
  | "DU/2002/676" => .obowiazujacy
  | "DU/2002/716" => .obowiazujacy
  | "DU/2002/731" => .obowiazujacy
  | "DU/2002/804" => .obowiazujacy
  | "DU/2003/1143" => .obowiazujacy
  | "DU/2003/1175" => .uchylony
  | "DU/2003/391" => .uchylony
  | "DU/2003/514" => .uchylony
  | "DU/2003/660" => .uchylony
  | "DU/2003/844" => .obowiazujacy
  | "DU/2003/874" => .obowiazujacy
  | "DU/2003/894" => .obowiazujacy
  | "DU/2003/942" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨14, "DU/1990/461"⟩, ⟨16, "DU/1991/515"⟩, ⟨19, "DU/1991/517"⟩, ⟨25, "DU/1960/168"⟩, ⟨135, "DU/1960/168"⟩, ⟨136, "DU/1960/168"⟩, ⟨381, "DU/2003/874"⟩, ⟨381, "DU/2003/1143"⟩, ⟨434, "DU/1960/168"⟩, ⟨483, "DU/1974/141"⟩, ⟨517, "DU/1993/284"⟩, ⟨517, "DU/1995/175"⟩, ⟨517, "DU/1998/962"⟩, ⟨517, "DU/2002/1084"⟩, ⟨551, "DU/1960/168"⟩, ⟨604, "DU/1964/59"⟩, ⟨676, "DU/2001/1189"⟩, ⟨676, "DU/2002/676"⟩, ⟨676, "DU/2002/716"⟩, ⟨686, "DU/1991/425"⟩, ⟨690, "DU/2003/844"⟩, ⟨690, "DU/2003/1143"⟩, ⟨705, "DU/2003/874"⟩, ⟨705, "DU/2003/1143"⟩, ⟨712, "DU/2002/365"⟩, ⟨712, "DU/2002/676"⟩, ⟨712, "DU/2002/731"⟩, ⟨712, "DU/2002/804"⟩, ⟨712, "DU/2002/1271"⟩, ⟨712, "DU/2003/894"⟩, ⟨712, "DU/2003/942"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨3, "DU/2003/1175"⟩, ⟨12, "DU/2003/1175"⟩, ⟨18, "DU/2003/1175"⟩, ⟨106, "DU/2003/1175"⟩, ⟨248, "DU/2003/1175"⟩, ⟨257, "DU/2003/1175"⟩, ⟨264, "DU/2003/1175"⟩, ⟨287, "DU/1998/414"⟩, ⟨287, "DU/1990/506"⟩, ⟨381, "DU/2003/391"⟩, ⟨381, "DU/2003/660"⟩, ⟨382, "DU/2003/391"⟩, ⟨384, "DU/2003/391"⟩, ⟨385, "DU/2001/1384"⟩, ⟨385, "DU/2003/391"⟩, ⟨396, "DU/1990/506"⟩, ⟨499, "DU/2003/1175"⟩, ⟨517, "DU/1995/176"⟩, ⟨525, "DU/2003/1175"⟩, ⟨535, "DU/2003/1175"⟩, ⟨596, "DU/2003/391"⟩, ⟨597, "DU/2003/391"⟩, ⟨599, "DU/2003/391"⟩, ⟨600, "DU/2001/1384"⟩, ⟨614, "DU/1999/1178"⟩, ⟨676, "DU/2001/960"⟩, ⟨676, "DU/1974/85"⟩, ⟨682, "DU/1990/385"⟩, ⟨685, "DU/1998/414"⟩, ⟨685, "DU/1990/506"⟩, ⟨686, "DU/1996/329"⟩, ⟨687, "DU/1998/651"⟩, ⟨690, "DU/2003/514"⟩, ⟨690, "DU/1995/1"⟩, ⟨696, "DU/1999/1178"⟩, ⟨697, "DU/2000/960"⟩, ⟨702, "DU/2002/675"⟩, ⟨705, "DU/2003/391"⟩, ⟨705, "DU/2003/660"⟩, ⟨712, "DU/2001/1400"⟩, ⟨712, "DU/2002/1180"⟩, ⟨712, "DU/1997/739"⟩, ⟨714, "DU/1997/739"⟩, ⟨715, "DU/1997/739"⟩, ⟨718, "DU/1997/739"⟩, ⟨719, "DU/1997/739"⟩, ⟨721, "DU/1997/739"⟩, ⟨727, "DU/1997/739"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_1176
