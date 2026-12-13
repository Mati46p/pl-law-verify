import PlLaw.Ext

/-! DU/2003/2255: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_2255
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1974/157" => .uchylony
  | "DU/1982/19" => .obowiazujacy
  | "DU/1990/506" => .uchylony
  | "DU/1991/200" => .uchylony
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1995/1" => .uchylony
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/25" => .uchylony
  | "DU/1998/414" => .uchylony
  | "DU/1998/651" => .uchylony
  | "DU/1998/887" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/1998/94" => .uchylony
  | "DU/2000/1071" => .uchylony
  | "DU/2000/176" => .uchylony
  | "DU/2002/968" => .uchylony
  | "DU/2003/1112" => .uchylony
  | "DU/2003/1304" => .obowiazujacy
  | "DU/2003/1966" => .uchylony
  | "DU/2003/2081" => .obowiazujacy
  | "DU/2003/391" => .uchylony
  | "DU/2003/514" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨14, "DU/2003/1304"⟩, ⟨14, "DU/2003/2081"⟩, ⟨14, "DU/1974/141"⟩, ⟨14, "DU/1982/19"⟩, ⟨60, "DU/1998/930"⟩, ⟨256, "DU/1960/168"⟩, ⟨265, "DU/1964/296"⟩, ⟨273, "DU/1966/151"⟩, ⟨299, "DU/1991/24"⟩, ⟨302, "DU/1991/350"⟩, ⟨327, "DU/1997/553"⟩, ⟨328, "DU/1997/926"⟩, ⟨331, "DU/1998/887"⟩, ⟨349, "DU/1998/1118"⟩, ⟨432, "DU/1964/296"⟩, ⟨433, "DU/1960/168"⟩, ⟨436, "DU/1997/776"⟩, ⟨438, "DU/1997/776"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨14, "DU/1998/94"⟩, ⟨14, "DU/2003/1112"⟩, ⟨14, "DU/2003/1966"⟩, ⟨256, "DU/2000/1071"⟩, ⟨273, "DU/2002/968"⟩, ⟨276, "DU/1991/200"⟩, ⟨276, "DU/1974/157"⟩, ⟨281, "DU/1998/414"⟩, ⟨281, "DU/1990/506"⟩, ⟨299, "DU/1998/25"⟩, ⟨302, "DU/2000/176"⟩, ⟨303, "DU/1998/651"⟩, ⟨320, "DU/2003/514"⟩, ⟨320, "DU/1995/1"⟩, ⟨353, "DU/2003/391"⟩, ⟨480, "DU/1991/200"⟩, ⟨480, "DU/1974/157"⟩, ⟨481, "DU/1998/651"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_2255
