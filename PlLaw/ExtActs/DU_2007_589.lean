import PlLaw.Ext

/-! DU/2007/589: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_589
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1981/23" => .uchylony
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/42" => .obowiazujacy
  | "DU/2001/811" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2008/1656" => .obowiazujacy
  | "DU/2010/1700" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2015/1240" => .obowiazujacy
  | "DU/2016/542" => .obowiazujacy
  | "DU/2016/868" => .obowiazujacy
  | "DU/2018/2215" => .obowiazujacy
  | "DU/2018/305" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2023/1523" => .obowiazujacy
  | "DU/2023/412" => .obowiazujacy
  | "DU/2025/620" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨22, "DU/2015/1240"⟩, ⟨46, "DU/2001/42"⟩, ⟨50, "DU/1974/141"⟩, ⟨67, "DU/2025/620"⟩, ⟨68, "DU/2025/620"⟩, ⟨71, "DU/2016/542"⟩, ⟨84, "DU/2001/811"⟩, ⟨89, "DU/2008/1656"⟩, ⟨92, "DU/1974/141"⟩, ⟨94, "DU/2016/868"⟩, ⟨104, "DU/2023/1523"⟩, ⟨105, "DU/2018/2215"⟩, ⟨106, "DU/2025/620"⟩, ⟨106, "DU/1974/141"⟩, ⟨107, "DU/1997/348"⟩, ⟨108, "DU/2002/1679"⟩, ⟨109, "DU/2018/305"⟩, ⟨110, "DU/2018/2215"⟩, ⟨113, "DU/2023/412"⟩, ⟨132, "DU/1974/141"⟩, ⟨136, "DU/1974/141"⟩, ⟨138, "DU/2008/1656"⟩, ⟨139, "DU/2008/1656"⟩, ⟨140, "DU/2002/1679"⟩, ⟨141, "DU/1960/168"⟩, ⟨143, "DU/1974/141"⟩, ⟨144, "DU/2025/620"⟩, ⟨145, "DU/2025/620"⟩, ⟨146, "DU/2018/305"⟩, ⟨147, "DU/2016/868"⟩, ⟨148, "DU/2023/1523"⟩, ⟨149, "DU/2023/1523"⟩, ⟨152, "DU/2002/1679"⟩, ⟨153, "DU/2018/2215"⟩, ⟨155, "DU/2010/1700"⟩, ⟨181, "DU/1998/887"⟩, ⟨183, "DU/1974/141"⟩, ⟨196, "DU/1964/296"⟩, ⟨224, "DU/2001/1148"⟩, ⟨235, "DU/2025/620"⟩, ⟨282, "DU/2016/868"⟩, ⟨283, "DU/2023/1523"⟩, ⟨284, "DU/2023/1523"⟩, ⟨297, "DU/2002/1679"⟩, ⟨319, "DU/2012/1529"⟩, ⟨319, "DU/2002/1204"⟩, ⟨321, "DU/2002/1204"⟩, ⟨322, "DU/2005/565"⟩, ⟨376, "DU/1974/141"⟩, ⟨378, "DU/1960/168"⟩, ⟨411, "DU/2002/1679"⟩, ⟨414, "DU/1974/141"⟩, ⟨415, "DU/1974/141"⟩, ⟨422, "DU/1964/296"⟩, ⟨432, "DU/2025/620"⟩, ⟨444, "DU/2025/620"⟩, ⟨449, "DU/2018/646"⟩, ⟨503, "DU/1997/553"⟩, ⟨536, "DU/1974/141"⟩, ⟨543, "DU/2006/1592"⟩, ⟨553, "DU/2006/1592"⟩, ⟨564, "DU/2006/1592"⟩, ⟨609, "DU/1974/141"⟩, ⟨618, "DU/1974/141"⟩, ⟨764, "DU/1964/296"⟩, ⟨798, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨814, "DU/1981/23"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_589
