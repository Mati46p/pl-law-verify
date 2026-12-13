import PlLaw.Ext

/-! DU/2009/33: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_33
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1989/92" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1996/410" => .uchylony
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1998/94" => .uchylony
  | "DU/2000/1070" => .uchylony
  | "DU/2000/176" => .uchylony
  | "DU/2000/948" => .obowiazujacy
  | "DU/2001/602" => .uchylony
  | "DU/2002/1673" => .obowiazujacy
  | "DU/2002/979" => .uchylony
  | "DU/2003/1143" => .obowiazujacy
  | "DU/2003/1175" => .uchylony
  | "DU/2003/1304" => .obowiazujacy
  | "DU/2003/1608" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/1252" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/2572" => .uchylony
  | "DU/2004/593" => .obowiazujacy
  | "DU/2004/959" => .obowiazujacy
  | "DU/2006/1121" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2006/1694" => .uchylony
  | "DU/2007/1243" => .obowiazujacy
  | "DU/2007/1378" => .obowiazujacy
  | "DU/2007/589" => .obowiazujacy
  | "DU/2007/74" => .uchylony
  | "DU/2008/1027" => .uchylony
  | "DU/2008/1463" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2008/1654" => .obowiazujacy
  | "DU/2008/1656" => .obowiazujacy
  | "DU/2008/415" => .uchylony
  | "DU/2008/728" => .uchylony
  | "DU/2008/857" => .uchylony
  | "DU/2008/92" => .uchylony
  | "DU/2009/7" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨235, "DU/1974/141"⟩, ⟨239, "DU/2003/1304"⟩, ⟨239, "DU/1989/92"⟩, ⟨246, "DU/1991/350"⟩, ⟨249, "DU/1991/425"⟩, ⟨255, "DU/1997/152"⟩, ⟨258, "DU/2008/1463"⟩, ⟨258, "DU/2008/1505"⟩, ⟨258, "DU/2008/1652"⟩, ⟨258, "DU/1997/776"⟩, ⟨261, "DU/1998/887"⟩, ⟨274, "DU/2000/948"⟩, ⟨275, "DU/2002/1673"⟩, ⟨281, "DU/2003/1143"⟩, ⟨285, "DU/2003/1608"⟩, ⟨285, "DU/2004/959"⟩, ⟨285, "DU/2007/589"⟩, ⟨286, "DU/2004/593"⟩, ⟨289, "DU/2004/1252"⟩, ⟨292, "DU/2004/2135"⟩, ⟨302, "DU/2006/1121"⟩, ⟨302, "DU/2008/1654"⟩, ⟨303, "DU/2006/1635"⟩, ⟨306, "DU/2007/589"⟩, ⟨306, "DU/2008/1656"⟩, ⟨309, "DU/2007/1378"⟩, ⟨352, "DU/2007/1243"⟩, ⟨355, "DU/1995/654"⟩, ⟨377, "DU/1997/152"⟩, ⟨382, "DU/1991/425"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2008/415"⟩, ⟨0, "DU/2004/1001"⟩, ⟨235, "DU/1998/94"⟩, ⟨239, "DU/2002/979"⟩, ⟨246, "DU/2000/176"⟩, ⟨249, "DU/2004/2572"⟩, ⟨252, "DU/2001/602"⟩, ⟨252, "DU/1996/410"⟩, ⟨255, "DU/2008/857"⟩, ⟨258, "DU/2008/92"⟩, ⟨261, "DU/2007/74"⟩, ⟨278, "DU/2006/1694"⟩, ⟨278, "DU/2003/1175"⟩, ⟨286, "DU/2008/728"⟩, ⟨292, "DU/2008/1027"⟩, ⟨309, "DU/2009/7"⟩, ⟨355, "DU/2000/1070"⟩, ⟨378, "DU/1996/410"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_33
