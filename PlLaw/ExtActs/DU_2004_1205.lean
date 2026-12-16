import PlLaw.Ext

/-! DU/2004/1205: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_1205
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2003/1152" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2004/1207" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2013/1289" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2018/2215" => .obowiazujacy
  | "DU/2023/1843" => .obowiazujacy
  | "DU/2025/1216" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨7, "DU/2005/1538"⟩, ⟨8, "DU/2004/1546"⟩, ⟨9, "DU/2005/1538"⟩, ⟨10, "DU/2015/1844"⟩, ⟨11, "DU/1997/939"⟩, ⟨12, "DU/1997/934"⟩, ⟨14, "DU/2004/1207"⟩, ⟨15, "DU/1964/93"⟩, ⟨25, "DU/2004/1207"⟩, ⟨26, "DU/2018/2215"⟩, ⟨31, "DU/2006/1119"⟩, ⟨35, "DU/2003/535"⟩, ⟨35, "DU/2015/978"⟩, ⟨36, "DU/2004/1546"⟩, ⟨37, "DU/2018/2215"⟩, ⟨40, "DU/2023/1843"⟩, ⟨55, "DU/1997/553"⟩, ⟨62, "DU/1997/553"⟩, ⟨73, "DU/1966/151"⟩, ⟨73, "DU/2013/1289"⟩, ⟨103, "DU/1964/93"⟩, ⟨121, "DU/1998/887"⟩, ⟨139, "DU/2016/996"⟩, ⟨140, "DU/2003/1152"⟩, ⟨140, "DU/2016/996"⟩, ⟨155, "DU/1998/887"⟩, ⟨200, "DU/2005/1538"⟩, ⟨216, "DU/1997/939"⟩, ⟨218, "DU/1997/934"⟩, ⟨281, "DU/1998/887"⟩, ⟨299, "DU/2005/1538"⟩, ⟨311, "DU/2004/1207"⟩, ⟨316, "DU/2025/1216"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_1205
