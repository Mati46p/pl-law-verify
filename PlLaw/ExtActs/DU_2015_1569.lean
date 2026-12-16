import PlLaw.Ext

/-! DU/2015/1569: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1569
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/258" => .uchylony
  | "DU/1991/350" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2002/1673" => .obowiazujacy
  | "DU/2003/1152" => .obowiazujacy
  | "DU/2003/844" => .obowiazujacy
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2006/1353" => .obowiazujacy
  | "DU/2007/589" => .obowiazujacy
  | "DU/2011/1368" => .obowiazujacy
  | "DU/2015/1274" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2025/1083" => .obowiazujacy
  | "DU/2025/1535" => .obowiazujacy
  | "DU/2025/620" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨10, "DU/1974/141"⟩, ⟨11, "DU/2015/1274"⟩, ⟨20, "DU/2011/1368"⟩, ⟨36, "DU/1974/141"⟩, ⟨47, "DU/2017/59"⟩, ⟨48, "DU/2011/1368"⟩, ⟨49, "DU/2017/59"⟩, ⟨60, "DU/1998/1118"⟩, ⟨60, "DU/2002/1673"⟩, ⟨90, "DU/1960/168"⟩, ⟨91, "DU/1960/168"⟩, ⟨95, "DU/2006/1043"⟩, ⟨131, "DU/2025/620"⟩, ⟨139, "DU/2011/1368"⟩, ⟨250, "DU/1974/141"⟩, ⟨270, "DU/2003/844"⟩, ⟨353, "DU/1974/141"⟩, ⟨385, "DU/1974/141"⟩, ⟨448, "DU/2003/1152"⟩, ⟨506, "DU/2004/2135"⟩, ⟨507, "DU/2001/1381"⟩, ⟨527, "DU/1974/141"⟩, ⟨533, "DU/1999/636"⟩, ⟨533, "DU/2002/1673"⟩, ⟨543, "DU/2003/1152"⟩, ⟨550, "DU/1974/141"⟩, ⟨555, "DU/1974/141"⟩, ⟨560, "DU/1998/1118"⟩, ⟨586, "DU/1974/141"⟩, ⟨588, "DU/2006/1353"⟩, ⟨590, "DU/1991/350"⟩, ⟨592, "DU/2004/1291"⟩, ⟨599, "DU/1995/439"⟩, ⟨600, "DU/1991/350"⟩, ⟨611, "DU/1997/44"⟩, ⟨614, "DU/1974/141"⟩, ⟨691, "DU/2007/589"⟩, ⟨752, "DU/1982/214"⟩, ⟨762, "DU/1974/141"⟩, ⟨764, "DU/1974/141"⟩, ⟨849, "DU/1974/141"⟩, ⟨852, "DU/1991/131"⟩, ⟨853, "DU/2001/1148"⟩, ⟨895, "DU/2025/620"⟩, ⟨895, "DU/2025/1083"⟩, ⟨897, "DU/2025/1535"⟩, ⟨898, "DU/1991/350"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨885, "DU/1991/258"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1569
