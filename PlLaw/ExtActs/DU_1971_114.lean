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
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2011/151" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2014/827" => .obowiazujacy
  | "DU/2015/1485" => .obowiazujacy
  | "DU/2024/1907" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨190, "DU/1971/114"⟩, ⟨205, "DU/2011/654"⟩, ⟨205, "DU/2006/1410"⟩, ⟨216, "DU/2015/1485"⟩, ⟨224, "DU/1997/602"⟩, ⟨225, "DU/1997/602"⟩, ⟨227, "DU/1997/602"⟩, ⟨286, "DU/1985/60"⟩, ⟨304, "DU/1990/179"⟩, ⟨304, "DU/2001/1353"⟩, ⟨305, "DU/1990/179"⟩, ⟨308, "DU/2005/1493"⟩, ⟨309, "DU/2005/1493"⟩, ⟨311, "DU/1990/179"⟩, ⟨314, "DU/2005/1493"⟩, ⟨315, "DU/2005/1493"⟩, ⟨316, "DU/2005/1493"⟩, ⟨394, "DU/2024/1907"⟩, ⟨395, "DU/2024/1907"⟩, ⟨439, "DU/1997/602"⟩, ⟨440, "DU/1997/602"⟩, ⟨443, "DU/1997/602"⟩, ⟨444, "DU/1997/602"⟩, ⟨448, "DU/1997/602"⟩, ⟨469, "DU/2011/151"⟩, ⟨470, "DU/2004/535"⟩, ⟨485, "DU/1997/602"⟩, ⟨487, "DU/1997/602"⟩, ⟨488, "DU/1997/602"⟩, ⟨651, "DU/2014/827"⟩, ⟨653, "DU/2014/827"⟩, ⟨741, "DU/1997/724"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1971_114
