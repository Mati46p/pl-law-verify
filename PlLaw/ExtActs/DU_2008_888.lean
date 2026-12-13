import PlLaw.Ext

/-! DU/2008/888: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2008_888
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1971/114" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/1999/1178" => .uchylony
  | "DU/2000/176" => .uchylony
  | "DU/2000/654" => .uchylony
  | "DU/2004/1807" => .uchylony
  | "DU/2004/1808" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2005/60" => .uchylony
  | "DU/2006/1636" => .uchylony
  | "DU/2007/1095" => .uchylony
  | "DU/2007/1186" => .uchylony
  | "DU/2007/1280" => .obowiazujacy
  | "DU/2007/74" => .uchylony
  | "DU/2007/756" => .uchylony
  | "DU/2008/416" => .obowiazujacy
  | "DU/2008/732" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2007/1280"⟩, ⟨0, "DU/2008/416"⟩, ⟨0, "DU/2008/732"⟩, ⟨21, "DU/1971/114"⟩, ⟨24, "DU/1991/350"⟩, ⟨27, "DU/1992/86"⟩, ⟨30, "DU/1997/769"⟩, ⟨35, "DU/1997/926"⟩, ⟨36, "DU/1998/887"⟩, ⟨39, "DU/1998/930"⟩, ⟨47, "DU/2004/535"⟩, ⟨57, "DU/2004/2135"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2007/1095"⟩, ⟨0, "DU/2004/1807"⟩, ⟨21, "DU/2007/756"⟩, ⟨24, "DU/2000/176"⟩, ⟨27, "DU/2000/654"⟩, ⟨30, "DU/2007/1186"⟩, ⟨35, "DU/2005/60"⟩, ⟨36, "DU/2007/74"⟩, ⟨42, "DU/1999/1178"⟩, ⟨51, "DU/2004/1808"⟩, ⟨51, "DU/2006/1636"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2008_888
