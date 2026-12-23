import PlLaw.Ext

/-! DU/2015/1569: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1569
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/258" => .uchylony
  | "DU/1991/350" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2002/1673" => .obowiazujacy
  | "DU/2003/1152" => .obowiazujacy
  | "DU/2003/844" => .obowiazujacy
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2007/589" => .obowiazujacy
  | "DU/2011/1368" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2015/1274" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2025/620" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨10, "DU/1974/141"⟩, ⟨11, "DU/2015/1274"⟩, ⟨20, "DU/2011/1368"⟩, ⟨36, "DU/1974/141"⟩, ⟨47, "DU/2017/59"⟩, ⟨48, "DU/2011/1368"⟩, ⟨49, "DU/2017/59"⟩, ⟨60, "DU/1998/1118"⟩, ⟨60, "DU/2002/1673"⟩, ⟨97, "DU/1983/173"⟩, ⟨102, "DU/1960/168"⟩, ⟨103, "DU/1960/168"⟩, ⟨108, "DU/2006/1043"⟩, ⟨147, "DU/2025/620"⟩, ⟨155, "DU/2011/1368"⟩, ⟨275, "DU/1974/141"⟩, ⟨295, "DU/2003/844"⟩, ⟨380, "DU/1974/141"⟩, ⟨412, "DU/1974/141"⟩, ⟨476, "DU/2003/1152"⟩, ⟨545, "DU/2004/2135"⟩, ⟨551, "DU/2005/1485"⟩, ⟨573, "DU/2011/657"⟩, ⟨609, "DU/1974/141"⟩, ⟨620, "DU/1999/636"⟩, ⟨620, "DU/2002/1673"⟩, ⟨630, "DU/2003/1152"⟩, ⟨637, "DU/1974/141"⟩, ⟨642, "DU/1974/141"⟩, ⟨647, "DU/1998/1118"⟩, ⟨673, "DU/1974/141"⟩, ⟨675, "DU/1991/350"⟩, ⟨681, "DU/2004/1291"⟩, ⟨688, "DU/1995/439"⟩, ⟨692, "DU/1991/350"⟩, ⟨703, "DU/1997/44"⟩, ⟨706, "DU/1974/141"⟩, ⟨786, "DU/2007/589"⟩, ⟨847, "DU/1982/214"⟩, ⟨857, "DU/1974/141"⟩, ⟨859, "DU/1974/141"⟩, ⟨941, "DU/1974/141"⟩, ⟨943, "DU/1991/131"⟩, ⟨944, "DU/2001/1148"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨989, "DU/1991/258"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1569
