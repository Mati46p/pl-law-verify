import PlLaw.Ext

/-! DU/2001/508: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_508
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1972/272" => .uchylony
  | "DU/1974/141" => .obowiazujacy
  | "DU/1985/17" => .uchylony
  | "DU/1992/498" => .uchylony
  | "DU/1993/14" => .uchylony
  | "DU/1993/211" => .obowiazujacy
  | "DU/2001/509" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2003/1300" => .obowiazujacy
  | "DU/2003/598" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2011/1092" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨63, "DU/2005/565"⟩, ⟨65, "DU/2002/1204"⟩, ⟨297, "DU/1964/93"⟩, ⟨428, "DU/2003/1300"⟩, ⟨671, "DU/2005/565"⟩, ⟨732, "DU/1964/296"⟩, ⟨803, "DU/1964/93"⟩, ⟨1078, "DU/2003/598"⟩, ⟨1114, "DU/2001/509"⟩, ⟨1142, "DU/2005/565"⟩, ⟨1172, "DU/1960/168"⟩, ⟨1173, "DU/1960/168"⟩, ⟨1175, "DU/1960/168"⟩, ⟨1217, "DU/1960/168"⟩, ⟨1219, "DU/1960/168"⟩, ⟨1220, "DU/1960/168"⟩, ⟨1242, "DU/1960/168"⟩, ⟨1314, "DU/1960/168"⟩, ⟨1316, "DU/1960/168"⟩, ⟨1325, "DU/2011/1092"⟩, ⟨1389, "DU/1964/93"⟩, ⟨1481, "DU/2008/1505"⟩, ⟨1482, "DU/1974/141"⟩, ⟨1500, "DU/1974/141"⟩, ⟨1505, "DU/1974/141"⟩, ⟨1592, "DU/1964/296"⟩, ⟨1612, "DU/1993/211"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1686, "DU/1972/272"⟩, ⟨1687, "DU/1985/17"⟩, ⟨1688, "DU/1992/498"⟩, ⟨1690, "DU/1993/14"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_508
