import PlLaw.Ext

/-! DU/2008/1458: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2008_1458
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1967/220" => .uchylony
  | "DU/1974/141" => .obowiazujacy
  | "DU/1990/124" => .uchylony
  | "DU/1990/95" => .obowiazujacy
  | "DU/1997/43" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/779" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/1999/1255" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2001/1590" => .uchylony
  | "DU/2001/1591" => .uchylony
  | "DU/2001/1592" => .uchylony
  | "DU/2001/1593" => .uchylony
  | "DU/2002/984" => .uchylony
  | "DU/2003/1190" => .obowiazujacy
  | "DU/2004/2416" => .uchylony
  | "DU/2004/593" => .obowiazujacy
  | "DU/2006/1584" => .uchylony
  | "DU/2007/1206" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | "DU/2007/660" => .obowiazujacy
  | "DU/2008/1056" => .obowiazujacy
  | "DU/2008/1367" => .obowiazujacy
  | "DU/2008/1431" => .obowiazujacy
  | "DU/2008/728" => .uchylony
  | "DU/2008/976" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨66, "DU/2001/1198"⟩, ⟨79, "DU/1964/93"⟩, ⟨89, "DU/1964/93"⟩, ⟨158, "DU/1974/141"⟩, ⟨163, "DU/1974/141"⟩, ⟨168, "DU/1990/95"⟩, ⟨200, "DU/1999/1255"⟩, ⟨227, "DU/1974/141"⟩, ⟨228, "DU/1974/141"⟩, ⟨235, "DU/1974/141"⟩, ⟨239, "DU/1990/95"⟩, ⟨243, "DU/1997/43"⟩, ⟨244, "DU/1997/679"⟩, ⟨248, "DU/1997/779"⟩, ⟨248, "DU/2003/1190"⟩, ⟨249, "DU/1998/576"⟩, ⟨262, "DU/1998/578"⟩, ⟨267, "DU/2008/1056"⟩, ⟨267, "DU/2008/1367"⟩, ⟨267, "DU/2008/1431"⟩, ⟨267, "DU/2004/593"⟩, ⟨268, "DU/2007/331"⟩, ⟨268, "DU/2007/660"⟩, ⟨268, "DU/2007/1206"⟩, ⟨268, "DU/2008/976"⟩, ⟨299, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨168, "DU/2001/1591"⟩, ⟨238, "DU/2004/2416"⟩, ⟨238, "DU/1967/220"⟩, ⟨239, "DU/2001/1591"⟩, ⟨244, "DU/2006/1584"⟩, ⟨248, "DU/2002/984"⟩, ⟨249, "DU/2001/1590"⟩, ⟨262, "DU/2001/1592"⟩, ⟨267, "DU/2008/728"⟩, ⟨316, "DU/2001/1593"⟩, ⟨316, "DU/1990/124"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2008_1458
