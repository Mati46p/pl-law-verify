import PlLaw.Ext

/-! DU/2007/850: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_850
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | "DU/2016/177" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/55" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/2003/535"⟩, ⟨3, "DU/2015/978"⟩, ⟨4, "DU/1964/296"⟩, ⟨19, "DU/2019/55"⟩, ⟨42, "DU/1960/168"⟩, ⟨71, "DU/2019/55"⟩, ⟨95, "DU/2018/646"⟩, ⟨97, "DU/2003/535"⟩, ⟨101, "DU/2003/535"⟩, ⟨113, "DU/2020/2320"⟩, ⟨124, "DU/2003/535"⟩, ⟨127, "DU/2020/2320"⟩, ⟨146, "DU/1997/555"⟩, ⟨148, "DU/1997/555"⟩, ⟨159, "DU/2001/1070"⟩, ⟨159, "DU/2016/177"⟩, ⟨173, "DU/2003/535"⟩, ⟨177, "DU/2001/1148"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_850
