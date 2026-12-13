import PlLaw.Ext

/-! DU/2004/1206: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_1206
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1982/80" => .obowiazujacy
  | "DU/1990/385" => .uchylony
  | "DU/1991/28" => .uchylony
  | "DU/1994/627" => .obowiazujacy
  | "DU/1996/492" => .obowiazujacy
  | "DU/1997/590" => .uchylony
  | "DU/1997/780" => .uchylony
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1014" => .uchylony
  | "DU/1998/576" => .obowiazujacy
  | "DU/2000/1041" => .obowiazujacy
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2000/550" => .uchylony
  | "DU/2001/1067" => .uchylony
  | "DU/2001/1080" => .uchylony
  | "DU/2001/1085" => .obowiazujacy
  | "DU/2001/1192" => .uchylony
  | "DU/2001/1197" => .obowiazujacy
  | "DU/2001/1229" => .uchylony
  | "DU/2001/1590" => .uchylony
  | "DU/2001/1800" => .obowiazujacy
  | "DU/2001/389" => .uchylony
  | "DU/2001/497" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1824" => .obowiazujacy
  | "DU/2002/1827" => .uchylony
  | "DU/2002/1921" => .uchylony
  | "DU/2002/253" => .obowiazujacy
  | "DU/2002/596" => .obowiazujacy
  | "DU/2003/148" => .uchylony
  | "DU/2003/1548" => .uchylony
  | "DU/2003/1749" => .uchylony
  | "DU/2003/199" => .uchylony
  | "DU/2003/335" => .uchylony
  | "DU/2003/717" => .obowiazujacy
  | "DU/2003/774" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2004/386" => .obowiazujacy
  | "DU/2004/959" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨164, "DU/2004/959"⟩, ⟨176, "DU/2003/717"⟩, ⟨176, "DU/1996/492"⟩, ⟨230, "DU/2003/789"⟩, ⟨230, "DU/2001/1800"⟩, ⟨230, "DU/1994/627"⟩, ⟨239, "DU/1964/93"⟩, ⟨265, "DU/1998/576"⟩, ⟨533, "DU/1982/80"⟩, ⟨538, "DU/1997/943"⟩, ⟨542, "DU/1998/576"⟩, ⟨569, "DU/2000/1158"⟩, ⟨569, "DU/2002/253"⟩, ⟨569, "DU/2002/596"⟩, ⟨569, "DU/2002/1824"⟩, ⟨574, "DU/2001/627"⟩, ⟨580, "DU/2000/1041"⟩, ⟨580, "DU/2000/1158"⟩, ⟨580, "DU/2001/497"⟩, ⟨580, "DU/2001/1085"⟩, ⟨580, "DU/2001/1197"⟩, ⟨580, "DU/2001/1800"⟩, ⟨580, "DU/2002/253"⟩, ⟨580, "DU/2002/596"⟩, ⟨580, "DU/2003/774"⟩, ⟨580, "DU/2004/386"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨15, "DU/2001/389"⟩, ⟨15, "DU/2003/335"⟩, ⟨15, "DU/1991/28"⟩, ⟨44, "DU/2003/148"⟩, ⟨44, "DU/1998/1014"⟩, ⟨163, "DU/1998/1014"⟩, ⟨164, "DU/2004/177"⟩, ⟨176, "DU/2003/199"⟩, ⟨230, "DU/1997/780"⟩, ⟨230, "DU/2001/1192"⟩, ⟨230, "DU/2001/1229"⟩, ⟨230, "DU/2001/1067"⟩, ⟨230, "DU/2002/1827"⟩, ⟨231, "DU/1998/1014"⟩, ⟨264, "DU/1998/1014"⟩, ⟨265, "DU/2001/1590"⟩, ⟨316, "DU/2001/1080"⟩, ⟨366, "DU/2001/1080"⟩, ⟨533, "DU/2003/1749"⟩, ⟨536, "DU/1990/385"⟩, ⟨537, "DU/1997/590"⟩, ⟨538, "DU/2003/1548"⟩, ⟨542, "DU/2001/1590"⟩, ⟨543, "DU/2001/1229"⟩, ⟨580, "DU/2000/550"⟩, ⟨580, "DU/2002/1921"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_1206
