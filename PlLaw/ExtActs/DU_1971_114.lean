import PlLaw.Ext

/-! DU/1971/114: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1971_114
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1971/114" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/724" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2005/1493" => .obowiazujacy
  | "DU/2011/151" => .obowiazujacy
  | "DU/2014/827" => .obowiazujacy
  | "DU/2015/1485" => .obowiazujacy
  | "DU/2015/1634" => .obowiazujacy
  | "DU/2024/1907" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨191, "DU/1971/114"⟩, ⟨218, "DU/2015/1485"⟩, ⟨287, "DU/1985/60"⟩, ⟨306, "DU/1990/179"⟩, ⟨306, "DU/2001/1353"⟩, ⟨307, "DU/1990/179"⟩, ⟨310, "DU/2005/1493"⟩, ⟨311, "DU/2005/1493"⟩, ⟨314, "DU/1990/179"⟩, ⟨317, "DU/2005/1493"⟩, ⟨318, "DU/2005/1493"⟩, ⟨319, "DU/2005/1493"⟩, ⟨397, "DU/2024/1907"⟩, ⟨398, "DU/2024/1907"⟩, ⟨455, "DU/2011/151"⟩, ⟨456, "DU/2004/535"⟩, ⟨471, "DU/1997/602"⟩, ⟨473, "DU/1997/602"⟩, ⟨474, "DU/1997/602"⟩, ⟨646, "DU/2014/827"⟩, ⟨648, "DU/2014/827"⟩, ⟨736, "DU/1997/724"⟩, ⟨737, "DU/2024/1907"⟩, ⟨738, "DU/2015/1634"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1971_114
