import PlLaw.Ext

/-! DU/2019/2197: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_2197
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1545" => .obowiazujacy
  | "DU/2002/1673" => .obowiazujacy
  | "DU/2003/844" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2007/589" => .obowiazujacy
  | "DU/2008/1656" => .obowiazujacy
  | "DU/2011/1368" => .obowiazujacy
  | "DU/2015/1569" => .obowiazujacy
  | "DU/2015/222" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/2245" => .obowiazujacy
  | "DU/2025/620" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨7, "DU/2015/222"⟩, ⟨9, "DU/1974/141"⟩, ⟨11, "DU/2008/1656"⟩, ⟨12, "DU/2025/620"⟩, ⟨13, "DU/2001/1545"⟩, ⟨18, "DU/2011/1368"⟩, ⟨37, "DU/1974/141"⟩, ⟨40, "DU/2017/59"⟩, ⟨70, "DU/2015/1569"⟩, ⟨113, "DU/1974/141"⟩, ⟨122, "DU/2003/844"⟩, ⟨168, "DU/1974/141"⟩, ⟨235, "DU/1974/141"⟩, ⟨269, "DU/1974/141"⟩, ⟨280, "DU/2004/2135"⟩, ⟨297, "DU/1974/141"⟩, ⟨303, "DU/1999/636"⟩, ⟨303, "DU/2002/1673"⟩, ⟨310, "DU/1974/141"⟩, ⟨315, "DU/1998/1118"⟩, ⟨332, "DU/1991/131"⟩, ⟨358, "DU/2007/589"⟩, ⟨399, "DU/1974/141"⟩, ⟨411, "DU/1998/1118"⟩, ⟨458, "DU/1974/141"⟩, ⟨462, "DU/2001/1148"⟩, ⟨479, "DU/2018/2245"⟩, ⟨480, "DU/2018/2245"⟩, ⟨482, "DU/2008/1656"⟩, ⟨500, "DU/2025/620"⟩, ⟨504, "DU/2015/1569"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_2197
