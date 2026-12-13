import PlLaw.Ext

/-! DU/2021/1080: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_1080
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2003/535" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2007/850" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | "DU/2018/398" => .obowiazujacy
  | "DU/2019/1214" => .obowiazujacy
  | "DU/2019/1802" => .obowiazujacy
  | "DU/2019/55" => .obowiazujacy
  | "DU/2019/912" => .obowiazujacy
  | "DU/2020/1086" => .obowiazujacy
  | "DU/2020/1228" => .uchylony
  | "DU/2020/1298" => .obowiazujacy
  | "DU/2020/1747" => .obowiazujacy
  | "DU/2020/2186" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2020/242" => .uchylony
  | "DU/2020/755" => .uchylony
  | "DU/2020/807" => .obowiazujacy
  | "DU/2020/814" => .uchylony
  | "DU/2020/956" => .obowiazujacy
  | "DU/2021/1072" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/55"⟩, ⟨0, "DU/2019/912"⟩, ⟨0, "DU/2019/1214"⟩, ⟨0, "DU/2019/1802"⟩, ⟨0, "DU/2020/1747"⟩, ⟨40, "DU/2020/2320"⟩, ⟨40, "DU/2003/535"⟩, ⟨119, "DU/2020/807"⟩, ⟨119, "DU/2020/956"⟩, ⟨119, "DU/2020/2186"⟩, ⟨119, "DU/2005/1398"⟩, ⟨120, "DU/2020/2320"⟩, ⟨120, "DU/2007/850"⟩, ⟨123, "DU/2020/1298"⟩, ⟨123, "DU/2015/978"⟩, ⟨180, "DU/2018/398"⟩, ⟨186, "DU/2020/1086"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨40, "DU/2020/1228"⟩, ⟨119, "DU/2020/755"⟩, ⟨120, "DU/2020/242"⟩, ⟨123, "DU/2020/814"⟩, ⟨186, "DU/2021/1072"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_1080
