import PlLaw.Ext

/-! DU/2016/1337: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_1337
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/425" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2015/2156" => .uchylony
  | "DU/2015/618" => .uchylony
  | "DU/2016/1010" => .obowiazujacy
  | "DU/2016/1052" => .obowiazujacy
  | "DU/2016/1206" => .obowiazujacy
  | "DU/2016/1228" => .obowiazujacy
  | "DU/2016/1311" => .obowiazujacy
  | "DU/2016/195" => .obowiazujacy
  | "DU/2016/35" => .obowiazujacy
  | "DU/2016/371" => .uchylony
  | "DU/2016/64" => .obowiazujacy
  | "DU/2016/668" => .obowiazujacy
  | "DU/2016/710" => .uchylony
  | "DU/2016/846" => .obowiazujacy
  | "DU/2016/960" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/926"⟩, ⟨1, "DU/2016/846"⟩, ⟨1, "DU/2016/960"⟩, ⟨1, "DU/2016/1052"⟩, ⟨1, "DU/2016/1206"⟩, ⟨1, "DU/2016/1228"⟩, ⟨1, "DU/2004/535"⟩, ⟨10, "DU/2011/654"⟩, ⟨11, "DU/2016/35"⟩, ⟨11, "DU/2016/64"⟩, ⟨11, "DU/2016/195"⟩, ⟨11, "DU/2016/668"⟩, ⟨11, "DU/2016/1010"⟩, ⟨11, "DU/1991/425"⟩, ⟨13, "DU/2016/1079"⟩, ⟨13, "DU/2016/1311"⟩, ⟨13, "DU/2010/618"⟩, ⟨20, "DU/1997/926"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1, "DU/2016/710"⟩, ⟨10, "DU/2015/618"⟩, ⟨11, "DU/2015/2156"⟩, ⟨13, "DU/2016/371"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1337
