import PlLaw.Ext

/-! DU/2000/718: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_718
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1950/524" => .uchylony
  | "DU/1984/24" => .obowiazujacy
  | "DU/1991/420" => .uchylony
  | "DU/1993/34" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2017/1523" => .uchylony
  | "DU/2018/1330" => .uchylony
  | "DU/2018/1669" => .obowiazujacy
  | "DU/2018/1914" => .obowiazujacy
  | "DU/2018/2243" => .obowiazujacy
  | "DU/2019/700" => .uchylony
  | "DU/2019/730" => .obowiazujacy
  | "DU/2019/848" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2018/2243"⟩, ⟨0, "DU/2000/718"⟩, ⟨1, "DU/2018/2243"⟩, ⟨10, "DU/2019/730"⟩, ⟨10, "DU/2019/848"⟩, ⟨10, "DU/2005/565"⟩, ⟨193, "DU/2018/1914"⟩, ⟨193, "DU/1984/24"⟩, ⟨215, "DU/2018/1669"⟩, ⟨215, "DU/2005/565"⟩, ⟨218, "DU/2005/565"⟩, ⟨262, "DU/1993/34"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/1523"⟩, ⟨10, "DU/2019/700"⟩, ⟨215, "DU/2018/1330"⟩, ⟨262, "DU/1950/524"⟩, ⟨262, "DU/1991/420"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_718
