import PlLaw.Ext

/-! DU/2021/1162: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_1162
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2007/1378" => .obowiazujacy
  | "DU/2008/1459" => .obowiazujacy
  | "DU/2010/530" => .obowiazujacy
  | "DU/2020/111" => .uchylony
  | "DU/2020/1219" => .uchylony
  | "DU/2020/1320" => .uchylony
  | "DU/2020/2207" => .uchylony
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2020/389" => .uchylony
  | "DU/2021/1100" => .uchylony
  | "DU/2021/735" => .uchylony
  | "DU/2021/877" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1974/141"⟩, ⟨3, "DU/2001/627"⟩, ⟨8, "DU/2003/2255"⟩, ⟨39, "DU/2007/1378"⟩, ⟨57, "DU/2008/1459"⟩, ⟨62, "DU/2020/2320"⟩, ⟨62, "DU/2010/530"⟩, ⟨117, "DU/2002/1679"⟩, ⟨122, "DU/1960/168"⟩, ⟨123, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/1320"⟩, ⟨3, "DU/2020/1219"⟩, ⟨8, "DU/2020/111"⟩, ⟨38, "DU/2021/1100"⟩, ⟨38, "DU/2004/1001"⟩, ⟨39, "DU/2021/877"⟩, ⟨62, "DU/2020/389"⟩, ⟨117, "DU/2020/2207"⟩, ⟨122, "DU/2021/735"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_1162
