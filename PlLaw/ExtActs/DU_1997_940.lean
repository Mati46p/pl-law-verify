import PlLaw.Ext

/-! DU/1997/940: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_940
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2004/871" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2015/238" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨10, "DU/2005/1538"⟩, ⟨12, "DU/2016/996"⟩, ⟨15, "DU/2003/535"⟩, ⟨30, "DU/2009/1240"⟩, ⟨36, "DU/2005/1538"⟩, ⟨37, "DU/2005/1538"⟩, ⟨50, "DU/2003/535"⟩, ⟨52, "DU/2003/535"⟩, ⟨53, "DU/2003/535"⟩, ⟨56, "DU/2003/535"⟩, ⟨62, "DU/2005/1539"⟩, ⟨64, "DU/2005/1538"⟩, ⟨65, "DU/2015/238"⟩, ⟨87, "DU/1997/939"⟩, ⟨88, "DU/1997/939"⟩, ⟨90, "DU/1997/939"⟩, ⟨91, "DU/1997/939"⟩, ⟨140, "DU/1997/939"⟩, ⟨152, "DU/1997/939"⟩, ⟨162, "DU/1997/939"⟩, ⟨162, "DU/2005/1538"⟩, ⟨166, "DU/2003/535"⟩, ⟨167, "DU/2016/996"⟩, ⟨168, "DU/2003/535"⟩, ⟨198, "DU/1997/741"⟩, ⟨209, "DU/2004/871"⟩, ⟨218, "DU/2003/535"⟩, ⟨247, "DU/2017/1089"⟩, ⟨274, "DU/1974/141"⟩, ⟨277, "DU/1997/939"⟩, ⟨298, "DU/2003/535"⟩, ⟨299, "DU/2002/1204"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_940
